package com.tcet;

public class StudentMarks {
    private String rollNo;
    private String name;
    private int dsa;
    private int dbms;
    private int java;
    private int maths;

    public StudentMarks() { }

    public StudentMarks(String rollNo, String name, int dsa, int dbms, int java, int maths) {
        this.rollNo = rollNo;
        this.name = name;
        this.dsa = dsa;
        this.dbms = dbms;
        this.java = java;
        this.maths = maths;
    }

    public String getRollNo() { return rollNo; }
    public String getName() { return name; }
    public int getDsa() { return dsa; }
    public int getDbms() { return dbms; }
    public int getJava() { return java; }
    public int getMaths() { return maths; }

    public int getTotal() {
        return dsa + dbms + java + maths;
    }

    public double getPercentage() {
        return Math.round((getTotal() / 4.0) * 100.0) / 100.0;
    }

    public String getStatus() {
        if (dsa < 40 || dbms < 40 || java < 40 || maths < 40) {
            return "FAIL";
        }
        return "PASS";
    }

    public String getGrade() {
        if ("FAIL".equals(getStatus())) return "F";
        double p = getPercentage();
        if (p >= 85) return "O";
        if (p >= 75) return "A";
        if (p >= 60) return "B";
        if (p >= 50) return "C";
        return "D";
    }
}