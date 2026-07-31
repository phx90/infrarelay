import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { CreateTaskDto } from './create-task.dto';
import { Task } from './task.entity';

@Injectable()
export class TasksService {
  constructor(@InjectRepository(Task) private readonly tasks: Repository<Task>) {}

  findAll(): Promise<Task[]> {
    return this.tasks.find({ order: { createdAt: 'DESC' } });
  }

  create(input: CreateTaskDto): Promise<Task> {
    return this.tasks.save(this.tasks.create({ title: input.title.trim() }));
  }

  async complete(id: string): Promise<Task> {
    const task = await this.tasks.findOneBy({ id });
    if (!task) throw new NotFoundException('Task not found');
    task.completed = true;
    return this.tasks.save(task);
  }
}
