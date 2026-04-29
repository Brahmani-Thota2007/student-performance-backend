package com.example.studentperformance.controller;
import com.example.studentperformance.model.Performance;
import com.example.studentperformance.service.PerformanceService;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/teacher")
@CrossOrigin
public class TeacherController {
private final PerformanceService service;
public TeacherController(PerformanceService service){this.service=service;}

@PostMapping("/add")
public Performance add(@RequestBody Performance p){return service.save(p);}

@GetMapping("/all")
public List<Performance> all(){return service.getAll();}
}