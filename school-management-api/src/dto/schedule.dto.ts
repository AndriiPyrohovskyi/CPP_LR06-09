import { IsString } from 'class-validator';

export class CreateScheduleDto {
  @IsString()
  dayOfWeek: string;

  @IsString()
  time: string;

  @IsString()
  classNumber: string;

  @IsString()
  subjectId: string;

  @IsString()
  teacherId: string;
}

export class UpdateScheduleDto {
  @IsString()
  dayOfWeek?: string;

  @IsString()
  time?: string;

  @IsString()
  classNumber?: string;

  @IsString()
  subjectId?: string;

  @IsString()
  teacherId?: string;
}
