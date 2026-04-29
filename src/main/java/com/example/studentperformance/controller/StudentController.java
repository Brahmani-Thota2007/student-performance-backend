package com.example.studentperformance.controller;
import com.example.studentperformance.model.Student;
import com.example.studentperformance.service.StudentService;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/student")
@CrossOrigin
public class StudentController {
private final StudentService service;
public StudentController(StudentService service){this.service=service;}

@PostMapping("/add")
public Student add(@RequestBody Student s){return service.save(s);}

@GetMapping("/all")
public List<Student> all(){return service.getAll();}
}