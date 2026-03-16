import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Student } from './entities/student.entity';
import { Teacher } from './entities/teacher.entity';
import { Subject } from './entities/subject.entity';
import { Schedule } from './entities/schedule.entity';
import { Grade } from './entities/grade.entity';
import { StudentController } from './controllers/student.controller';
import { TeacherController } from './controllers/teacher.controller';
import { SubjectController } from './controllers/subject.controller';
import { ScheduleController } from './controllers/schedule.controller';
import { GradeController } from './controllers/grade.controller';
import { StudentService } from './services/student.service';
import { TeacherService } from './services/teacher.service';
import { SubjectService } from './services/subject.service';
import { ScheduleService } from './services/schedule.service';
import { GradeService } from './services/grade.service';

@Module({
  imports: [
    TypeOrmModule.forRoot({
      type: 'sqlite',
      database: 'school_management.db',
      entities: [Student, Teacher, Subject, Schedule, Grade],
      synchronize: true,
      dropSchema: false,
    }),
    TypeOrmModule.forFeature([Student, Teacher, Subject, Schedule, Grade]),
  ],
  controllers: [
    StudentController,
    TeacherController,
    SubjectController,
    ScheduleController,
    GradeController,
  ],
  providers: [
    StudentService,
    TeacherService,
    SubjectService,
    ScheduleService,
    GradeService,
  ],
})
export class AppModule {}
