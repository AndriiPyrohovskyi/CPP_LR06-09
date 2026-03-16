import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Schedule } from '../entities/schedule.entity';
import { CreateScheduleDto, UpdateScheduleDto } from '../dto/schedule.dto';

@Injectable()
export class ScheduleService {
  constructor(
    @InjectRepository(Schedule)
    private scheduleRepository: Repository<Schedule>,
  ) {}

  async create(createScheduleDto: CreateScheduleDto): Promise<Schedule> {
    const schedule = this.scheduleRepository.create(createScheduleDto);
    return await this.scheduleRepository.save(schedule);
  }

  async findAll(): Promise<Schedule[]> {
    return await this.scheduleRepository.find({ 
      relations: ['subject', 'teacher'] 
    });
  }

  async findOne(id: string): Promise<Schedule> {
    return await this.scheduleRepository.findOne({ 
      where: { id },
      relations: ['subject', 'teacher'] 
    });
  }

  async findByClass(classNumber: string): Promise<Schedule[]> {
    return await this.scheduleRepository.find({ 
      where: { classNumber },
      relations: ['subject', 'teacher'] 
    });
  }

  async findByDay(dayOfWeek: string): Promise<Schedule[]> {
    return await this.scheduleRepository.find({ 
      where: { dayOfWeek },
      relations: ['subject', 'teacher'] 
    });
  }

  async update(id: string, updateScheduleDto: UpdateScheduleDto): Promise<Schedule> {
    await this.scheduleRepository.update(id, updateScheduleDto);
    return this.findOne(id);
  }

  async remove(id: string): Promise<void> {
    await this.scheduleRepository.delete(id);
  }
}
