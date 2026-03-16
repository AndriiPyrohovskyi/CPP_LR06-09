import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Teacher } from '../entities/teacher.entity';
import { CreateTeacherDto, UpdateTeacherDto } from '../dto/teacher.dto';

@Injectable()
export class TeacherService {
  constructor(
    @InjectRepository(Teacher)
    private teacherRepository: Repository<Teacher>,
  ) {}

  async create(createTeacherDto: CreateTeacherDto): Promise<Teacher> {
    const teacher = this.teacherRepository.create(createTeacherDto);
    return await this.teacherRepository.save(teacher);
  }

  async findAll(): Promise<Teacher[]> {
    return await this.teacherRepository.find({ relations: ['subjects'] });
  }

  async findOne(id: string): Promise<Teacher> {
    return await this.teacherRepository.findOne({ 
      where: { id },
      relations: ['subjects', 'schedules'] 
    });
  }

  async update(id: string, updateTeacherDto: UpdateTeacherDto): Promise<Teacher> {
    await this.teacherRepository.update(id, updateTeacherDto);
    return this.findOne(id);
  }

  async remove(id: string): Promise<void> {
    await this.teacherRepository.delete(id);
  }
}
