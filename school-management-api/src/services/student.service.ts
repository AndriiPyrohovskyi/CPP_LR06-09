import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Student } from '../entities/student.entity';
import { Grade } from '../entities/grade.entity';
import { CreateStudentDto, UpdateStudentDto } from '../dto/student.dto';

@Injectable()
export class StudentService {
  constructor(
    @InjectRepository(Student)
    private studentRepository: Repository<Student>,
    @InjectRepository(Grade)
    private gradeRepository: Repository<Grade>,
  ) {}

  async create(createStudentDto: CreateStudentDto): Promise<Student> {
    const student = this.studentRepository.create(createStudentDto);
    return await this.studentRepository.save(student);
  }

  async findAll(): Promise<Student[]> {
    return await this.studentRepository.find({ relations: ['grades', 'grades.subject'] });
  }

  async findOne(id: string): Promise<Student> {
    return await this.studentRepository.findOne({ 
      where: { id },
      relations: ['grades', 'grades.subject'] 
    });
  }

  async findByClass(classNumber: string): Promise<Student[]> {
    return await this.studentRepository.find({ 
      where: { classNumber },
      relations: ['grades', 'grades.subject'] 
    });
  }

  async findBySubject(subjectId: string): Promise<Student[]> {
    const grades = await this.gradeRepository.find({ 
      where: { subjectId },
      relations: ['student'] 
    });
    
    const uniqueStudents = Array.from(
      new Map(grades.map(g => [g.student.id, g.student])).values()
    );
    
    return uniqueStudents;
  }

  async update(id: string, updateStudentDto: UpdateStudentDto): Promise<Student> {
    await this.studentRepository.update(id, updateStudentDto);
    return this.findOne(id);
  }

  async remove(id: string): Promise<void> {
    await this.studentRepository.delete(id);
  }

  async getGradeReport(studentId: string): Promise<any> {
    const student = await this.studentRepository.findOne({ 
      where: { id: studentId },
      relations: ['grades', 'grades.subject'] 
    });

    if (!student) {
      return null;
    }

    const gradesBySubject = {};
    student.grades.forEach(grade => {
      const subjectName = grade.subject.name;
      if (!gradesBySubject[subjectName]) {
        gradesBySubject[subjectName] = [];
      }
      gradesBySubject[subjectName].push(grade.score);
    });

    const report = {
      student: {
        id: student.id,
        name: student.name,
        class: student.classNumber
      },
      subjects: Object.keys(gradesBySubject).map(subjectName => {
        const scores = gradesBySubject[subjectName];
        const average = scores.reduce((a, b) => a + b, 0) / scores.length;
        return {
          subject: subjectName,
          grades: scores,
          average: Math.round(average * 100) / 100
        };
      })
    };

    return report;
  }

  async getClassReport(classNumber: string): Promise<any> {
    const students = await this.findByClass(classNumber);
    
    const reports = await Promise.all(
      students.map(student => this.getGradeReport(student.id))
    );

    return {
      class: classNumber,
      studentsCount: students.length,
      students: reports
    };
  }
}
