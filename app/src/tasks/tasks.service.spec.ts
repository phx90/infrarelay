import { NotFoundException } from '@nestjs/common';
import { Repository } from 'typeorm';
import { Task } from './task.entity';
import { TasksService } from './tasks.service';

describe('TasksService', () => {
  const repository = {
    findOneBy: jest.fn(),
    save: jest.fn(),
    create: jest.fn(),
    find: jest.fn(),
  } as unknown as Repository<Task>;
  const service = new TasksService(repository);
  beforeEach(() => jest.clearAllMocks());
  it('throws when completing a missing task', async () => {
    jest.spyOn(repository, 'findOneBy').mockResolvedValue(null);
    await expect(service.complete('missing')).rejects.toBeInstanceOf(NotFoundException);
  });
  it('trims a task title', async () => {
    jest.spyOn(repository, 'create').mockImplementation((value) => value as Task);
    jest.spyOn(repository, 'save').mockImplementation((value) => Promise.resolve(value as Task));
    await expect(service.create({ title: ' ship it ' })).resolves.toMatchObject({
      title: 'ship it',
    });
  });
});
