import { Controller, Get, Post, Body, Param, Delete, Put } from '@nestjs/common';
import { SubjectService } from '../services/subject.service';
import { CreateSubjectDto, UpdateSubjectDto, AssignTeacherDto } from '../dto/subject.dto';

@Controller('subjects')
export class SubjectController {
  constructor(private readonly subjectService: SubjectService) {}

  @Post()
  create(@Body() createSubjectDto: CreateSubjectDto) {
    return this.subjectService.create(createSubjectDto);
  }

  @Get()
  findAll() {
    return this.subjectService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.subjectService.findOne(id);
  }

  @Put(':id')
  update(@Param('id') id: string, @Body() updateSubjectDto: UpdateSubjectDto) {
    return this.subjectService.update(id, updateSubjectDto);
  }

  @Put(':id/assign-teacher')
  assignTeacher(@Param('id') id: string, @Body() assignTeacherDto: AssignTeacherDto) {
    return this.subjectService.assignTeacher(id, assignTeacherDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.subjectService.remove(id);
  }
}
