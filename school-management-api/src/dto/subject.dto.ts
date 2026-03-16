import { IsString, IsInt, Min, Max } from 'class-validator';

export class CreateSubjectDto {
  @IsString()
  name: string;

  @IsInt()
  @Min(1)
  hoursPerWeek: number;
}

export class UpdateSubjectDto {
  @IsString()
  name?: string;

  @IsInt()
  @Min(1)
  hoursPerWeek?: number;
}

export class AssignTeacherDto {
  @IsString()
  teacherId: string;
}
