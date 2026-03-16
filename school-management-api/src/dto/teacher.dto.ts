import { IsString } from 'class-validator';

export class CreateTeacherDto {
  @IsString()
  name: string;
}

export class UpdateTeacherDto {
  @IsString()
  name?: string;
}
