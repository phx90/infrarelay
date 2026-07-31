import { Test } from '@nestjs/testing';
import { getDataSourceToken } from '@nestjs/typeorm';
import request = require('supertest');
import { HealthController } from '../src/health/health.controller';

describe('Health endpoints', () => {
  it('reports liveness and readiness', async () => {
    const module = await Test.createTestingModule({
      controllers: [HealthController],
      providers: [
        {
          provide: getDataSourceToken(),
          useValue: { query: jest.fn().mockResolvedValue([{ '?column?': 1 }]) },
        },
      ],
    }).compile();
    const app = module.createNestApplication();
    await app.init();
    await request(app.getHttpServer())
      .get('/health')
      .expect(200)
      .expect(({ body }) => expect(body.status).toBe('ok'));
    await request(app.getHttpServer())
      .get('/ready')
      .expect(200)
      .expect({ status: 'ready', database: 'up' });
    await app.close();
  });
});
