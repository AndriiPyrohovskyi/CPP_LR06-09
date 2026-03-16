import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Subject } from '../entities/subject.entity';
import { CreateSubjectDto, UpdateSubjectDto, AssignTeacherDto } from '../dto/subject.dto';

@Injectable()
export class SubjectService {
  constructor(
    @InjectRepository(Subject)
    private subjectRepository: Repository<Subject>,
  ) {}

  async create(createSubjectDto: CreateSubjectDto): Promise<Subject> {
    const subject = this.subjectRepository.create(createSubjectDto);
    return await this.subjectRepository.save(subject);
  }

  async findAll(): Promise<Subject[]> {
    return await this.subjectRepository.find({ relations: ['teacher'] });
  }

  async findOne(id: string): Promise<Subject> {
    return await this.subjectRepository.findOne({ 
      where: { id },
      relations: ['teacher', 'schedules'] 
    });
  }

  async update(id: string, updateSubjectDto: UpdateSubjectDto): Promise<Subject> {
    await this.subjectRepository.update(id, updateSubjectDto);
    return this.findOne(id);
  }

  async assignTeacher(id: string, assignTeacherDto: AssignTeacherDto): Promise<Subject> {
    await this.subjectRepository.update(id, { teacherId: assignTeacherDto.teacherId });
    return this.findOne(id);
  }

  async remove(id: string): Promise<void> {
    await this.subjectRepository.delete(id);
  }
}
