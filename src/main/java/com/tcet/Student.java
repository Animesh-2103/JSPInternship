package com.tcet;

public class Student {
    private String name;
    private String rollNo;
    private String email;
    private String branch;
    private String semester;

    public Student() { }

    public Student(String name, String rollNo, String email, String branch, String semester) {
        this.name = name;
        this.rollNo = rollNo;
        this.email = email;
        this.branch = branch;
        this.semester = semester;
    }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getRollNo() { return rollNo; }
    public void setRollNo(String rollNo) { this.rollNo = rollNo; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getBranch() { return branch; }
    public void setBranch(String branch) { this.branch = branch; }

    public String getSemester() { return semester; }
    public void setSemester(String semester) { this.semester = semester; }
}