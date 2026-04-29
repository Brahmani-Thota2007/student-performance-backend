package com.example.studentperformance.service;
import com.example.studentperformance.model.Student;
import com.example.studentperformance.repository.StudentRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class StudentService {
private final StudentRepository repo;
public StudentService(StudentRepository repo){this.repo=repo;}
public List<Student> getAll(){return repo.findAll();}
public Student save(Student s){return repo.save(s);}
}