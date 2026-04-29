package com.example.studentperformance.service;
import com.example.studentperformance.model.Performance;
import com.example.studentperformance.repository.PerformanceRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class PerformanceService {
private final PerformanceRepository repo;
public PerformanceService(PerformanceRepository repo){this.repo=repo;}
public List<Performance> getAll(){return repo.findAll();}
public Performance save(Performance p){return repo.save(p);}
}