import { Entity, PrimaryGeneratedColumn, Column, OneToMany } from 'typeorm';
import { Subject } from './subject.entity';
import { Schedule } from './schedule.entity';

@Entity('teachers')
export class Teacher {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column()
  name: string;

  @OneToMany(() => Subject, subject => subject.teacher)
  subjects: Subject[];

  @OneToMany(() => Schedule, schedule => schedule.teacher)
  schedules: Schedule[];
}
