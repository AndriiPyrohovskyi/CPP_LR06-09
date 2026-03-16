import { DataSource } from 'typeorm';
import { Student } from './entities/student.entity';
import { Teacher } from './entities/teacher.entity';
import { Subject } from './entities/subject.entity';
import { Schedule } from './entities/schedule.entity';
import { Grade } from './entities/grade.entity';

const dataSource = new DataSource({
  type: 'sqlite',
  database: 'school_management.db',
  entities: [Student, Teacher, Subject, Schedule, Grade],
  synchronize: true,
});

async function seed() {
  await dataSource.initialize();
  
  await dataSource.query('PRAGMA foreign_keys = ON');

  const studentRepo = dataSource.getRepository(Student);
  const teacherRepo = dataSource.getRepository(Teacher);
  const subjectRepo = dataSource.getRepository(Subject);
  const scheduleRepo = dataSource.getRepository(Schedule);
  const gradeRepo = dataSource.getRepository(Grade);

  const teacherNames = [
    'Іванова Марія Петрівна',
    'Коваленко Олег Васильович',
    'Шевченко Наталія Іванівна',
    'Мельник Андрій Сергійович',
    'Ткаченко Ольга Миколаївна',
  ];

  const teachers = [];
  for (const name of teacherNames) {
    const teacher = teacherRepo.create({ name });
    await teacherRepo.save(teacher);
    teachers.push(teacher);
  }

  const subjectData = [
    { name: 'Математика', hoursPerWeek: 5, teacherId: teachers[0].id },
    { name: 'Українська мова', hoursPerWeek: 4, teacherId: teachers[1].id },
    { name: 'Англійська мова', hoursPerWeek: 3, teacherId: teachers[2].id },
    { name: 'Фізика', hoursPerWeek: 3, teacherId: teachers[3].id },
    { name: 'Хімія', hoursPerWeek: 2, teacherId: teachers[4].id },
    { name: 'Біологія', hoursPerWeek: 2, teacherId: teachers[0].id },
    { name: 'Історія України', hoursPerWeek: 2, teacherId: teachers[1].id },
    { name: 'Фізична культура', hoursPerWeek: 3, teacherId: teachers[2].id },
  ];

  const subjects = [];
  for (const data of subjectData) {
    const subject = subjectRepo.create(data);
    await subjectRepo.save(subject);
    subjects.push(subject);
  }

  const studentNames = [
    'Петренко Олександр',
    'Сидоренко Марина',
    'Коваль Дмитро',
    'Бондаренко Анна',
    'Мороз Іван',
    'Кравченко Софія',
    'Павленко Максим',
    'Литвиненко Вікторія',
    'Гриценко Артем',
    'Савченко Катерина',
    'Романенко Михайло',
    'Кузьменко Дарина',
    'Поліщук Богдан',
    'Данильченко Олена',
    'Приходько Владислав',
    'Костенко Юлія',
    'Васильєв Тарас',
    'Макаренко Аліна',
    'Федоренко Назар',
    'Гончарова Марія',
  ];

  const classes = ['5А', '5Б', '6А', '6Б', '7А'];
  const students = [];
  
  for (let i = 0; i < studentNames.length; i++) {
    const classNumber = classes[i % classes.length];
    const birthYear = 2010 + Math.floor(i / 5);
    const birthDate = new Date(`${birthYear}-0${(i % 12) + 1}-${(i % 28) + 1}`);
    
    const student = studentRepo.create({
      name: studentNames[i],
      birthDate,
      classNumber,
    });
    await studentRepo.save(student);
    students.push(student);
  }

  const days = ['Понеділок', 'Вівторок', 'Середа', 'Четвер', 'П\'ятниця'];
  const times = ['08:30', '09:30', '10:30', '11:30', '12:30'];
  
  const schedules = [];
  let scheduleCount = 0;
  
  for (const classNum of classes) {
    for (let dayIdx = 0; dayIdx < days.length && scheduleCount < 12; dayIdx++) {
      const subjectIdx = (scheduleCount % subjects.length);
      const subject = subjects[subjectIdx];
      
      const schedule = scheduleRepo.create({
        dayOfWeek: days[dayIdx],
        time: times[dayIdx % times.length],
        classNumber: classNum,
        subjectId: subject.id,
        teacherId: subject.teacherId,
      });
      await scheduleRepo.save(schedule);
      schedules.push(schedule);
      scheduleCount++;
      
      if (scheduleCount >= 12) break;
    }
  }

  for (let i = 0; i < 100; i++) {
    const student = students[i % students.length];
    const subject = subjects[i % subjects.length];
    const score = Math.floor(Math.random() * 8) + 4;
    const daysAgo = Math.floor(Math.random() * 60);
    const date = new Date();
    date.setDate(date.getDate() - daysAgo);

    const grade = gradeRepo.create({
      score,
      date,
      studentId: student.id,
      subjectId: subject.id,
    });
    await gradeRepo.save(grade);
  }

  console.log('✅ База даних успішно заповнена!');
  console.log(`Створено:`);
  console.log(`- ${teachers.length} вчителів`);
  console.log(`- ${subjects.length} предметів`);
  console.log(`- ${students.length} учнів`);
  console.log(`- ${schedules.length} записів розкладу`);
  console.log(`- 100 оцінок`);

  await dataSource.destroy();
}

seed().catch(console.error);
