package com.example.studentperformance.repository;
import com.example.studentperformance.model.Performance;
import org.springframework.data.jpa.repository.JpaRepository;
public interface PerformanceRepository extends JpaRepository<Performance,Long>{}