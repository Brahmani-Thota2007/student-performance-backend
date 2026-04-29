package com.example.studentperformance.model;
import jakarta.persistence.*;

@Entity
public class Performance {
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
private Long id;
private String subject;
private int marks;
private int attendance;

@ManyToOne
private Student student;

public Long getId(){return id;}
public void setId(Long id){this.id=id;}
public String getSubject(){return subject;}
public void setSubject(String subject){this.subject=subject;}
public int getMarks(){return marks;}
public void setMarks(int marks){this.marks=marks;}
public int getAttendance(){return attendance;}
public void setAttendance(int attendance){this.attendance=attendance;}
public Student getStudent(){return student;}
public void setStudent(Student student){this.student=student;}
}