import { IsString, IsDateString } from 'class-validator';

export class CreateStudentDto {
  @IsString()
  name: string;

  @IsDateString()
  birthDate: string;

  @IsString()
  classNumber: string;
}

export class UpdateStudentDto {
  @IsString()
  name?: string;

  @IsDateString()
  birthDate?: string;

  @IsString()
  classNumber?: string;
}
