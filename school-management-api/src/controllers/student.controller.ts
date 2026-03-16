import { Controller, Get, Post, Body, Param, Delete, Put, Query } from '@nestjs/common';
import { StudentService } from '../services/student.service';
import { CreateStudentDto, UpdateStudentDto } from '../dto/student.dto';

@Controller('students')
export class StudentController {
  constructor(private readonly studentService: StudentService) {}

  @Post()
  create(@Body() createStudentDto: CreateStudentDto) {
    return this.studentService.create(createStudentDto);
  }

  @Get()
  findAll(@Query('class') classNumber?: string, @Query('subject') subjectId?: string) {
    if (classNumber) {
      return this.studentService.findByClass(classNumber);
    }
    if (subjectId) {
      return this.studentService.findBySubject(subjectId);
    }
    return this.studentService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.studentService.findOne(id);
  }

  @Get(':id/report')
  getReport(@Param('id') id: string) {
    return this.studentService.getGradeReport(id);
  }

  @Get('class/:classNumber/report')
  getClassReport(@Param('classNumber') classNumber: string) {
    return this.studentService.getClassReport(classNumber);
  }

  @Put(':id')
  update(@Param('id') id: string, @Body() updateStudentDto: UpdateStudentDto) {
    return this.studentService.update(id, updateStudentDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.studentService.remove(id);
  }
}
