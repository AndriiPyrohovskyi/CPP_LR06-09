import { IsInt, IsDateString, IsString, Min, Max } from 'class-validator';

export class CreateGradeDto {
  @IsInt()
  @Min(1)
  @Max(12)
  score: number;

  @IsDateString()
  date: string;

  @IsString()
  studentId: string;

  @IsString()
  subjectId: string;
}
