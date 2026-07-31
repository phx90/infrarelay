import { Body, Controller, Get, Param, ParseUUIDPipe, Patch, Post } from '@nestjs/common';
import { ApiCreatedResponse, ApiOkResponse, ApiTags } from '@nestjs/swagger';
import { CreateTaskDto } from './create-task.dto';
import { Task } from './task.entity';
import { TasksService } from './tasks.service';

@ApiTags('tasks')
@Controller('tasks')
export class TasksController {
  constructor(private readonly service: TasksService) {}

  @Get() @ApiOkResponse({ type: [Task] }) findAll(): Promise<Task[]> {
    return this.service.findAll();
  }
  @Post() @ApiCreatedResponse({ type: Task }) create(@Body() input: CreateTaskDto): Promise<Task> {
    return this.service.create(input);
  }
  @Patch(':id/complete') @ApiOkResponse({ type: Task }) complete(
    @Param('id', ParseUUIDPipe) id: string,
  ): Promise<Task> {
    return this.service.complete(id);
  }
}
