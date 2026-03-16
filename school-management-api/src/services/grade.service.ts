import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Grade } from '../entities/grade.entity';
import { CreateGradeDto } from '../dto/grade.dto';

@Injectable()
export class GradeService {
  constructor(
    @InjectRepository(Grade)
    private gradeRepository: Repository<Grade>,
  ) {}

  async create(createGradeDto: CreateGradeDto): Promise<Grade> {
    const grade = this.gradeRepository.create(createGradeDto);
    return await this.gradeRepository.save(grade);
  }

  async findAll(): Promise<Grade[]> {
    return await this.gradeRepository.find({ 
      relations: ['student', 'subject'] 
    });
  }

  async findOne(id: string): Promise<Grade> {
    return await this.gradeRepository.findOne({ 
      where: { id },
      relations: ['student', 'subject'] 
    });
  }

  async remove(id: string): Promise<void> {
    await this.gradeRepository.delete(id);
  }
}
