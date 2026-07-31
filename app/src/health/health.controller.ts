import { Controller, Get, ServiceUnavailableException } from '@nestjs/common';
import { InjectDataSource } from '@nestjs/typeorm';
import { DataSource } from 'typeorm';

@Controller()
export class HealthController {
  constructor(@InjectDataSource() private readonly database: DataSource) {}
  @Get() info(): Record<string, string> {
    return {
      name: 'InfraRelay',
      version: process.env.APP_VERSION ?? 'dev',
      environment: process.env.NODE_ENV ?? 'development',
    };
  }
  @Get('health') health(): Record<string, string> {
    return { status: 'ok', timestamp: new Date().toISOString() };
  }
  @Get('ready') async ready(): Promise<Record<string, string>> {
    try {
      await this.database.query('SELECT 1');
      return { status: 'ready', database: 'up' };
    } catch {
      throw new ServiceUnavailableException({ status: 'not_ready', database: 'down' });
    }
  }
}
