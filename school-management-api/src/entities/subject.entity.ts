import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, OneToMany, JoinColumn } from 'typeorm';
import { Teacher } from './teacher.entity';
import { Schedule } from './schedule.entity';
import { Grade } from './grade.entity';

@Entity('subjects')
export class Subject {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column()
  name: string;

  @Column({ type: 'int' })
  hoursPerWeek: number;

  @ManyToOne(() => Teacher, teacher => teacher.subjects, { nullable: true, onDelete: 'SET NULL' })
  @JoinColumn({ name: 'teacherId' })
  teacher: Teacher;

  @Column({ nullable: true })
  teacherId: string;

  @OneToMany(() => Schedule, schedule => schedule.subject)
  schedules: Schedule[];

  @OneToMany(() => Grade, grade => grade.subject)
  grades: Grade[];
}
