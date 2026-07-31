import { Column, CreateDateColumn, Entity, PrimaryGeneratedColumn } from 'typeorm';

@Entity({ name: 'tasks' })
export class Task {
  @PrimaryGeneratedColumn('uuid') id!: string;
  @Column({ length: 120 }) title!: string;
  @Column({ default: false }) completed!: boolean;
  @CreateDateColumn({ name: 'created_at' }) createdAt!: Date;
}
