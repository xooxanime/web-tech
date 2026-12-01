package com.aktu.model;

import java.io.Serializable;

/**
 * JavaBean: Employee
 * Meets all standard JavaBean conventions:
 * 1. Implements Serializable
 * 2. Public no-argument constructor
 * 3. Private properties
 * 4. Public getters and setters
 */
public class Employee implements Serializable {
    private static final long serialVersionUID = 1L;

    private int empId;
    private String name;
    private double salary;
    private String designation;
    private String department;

    // Public no-argument constructor
    public Employee() {
    }

    // Parameterized constructor for convenience
    public Employee(int empId, String name, double salary, String designation, String department) {
        this.empId = empId;
        this.name = name;
        this.salary = salary;
        this.designation = designation;
        this.department = department;
    }

    // Getters and Setters
    public int getEmpId() {
        return empId;
    }

    public void setEmpId(int empId) {
        this.empId = empId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getSalary() {
        return salary;
    }

    public void setSalary(double salary) {
        this.salary = salary;
    }

    public String getDesignation() {
        return designation;
    }

    public void setDesignation(String designation) {
        this.designation = designation;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    @Override
    public String toString() {
        return "Employee Details [ID=" + empId + ", Name=" + name + ", Designation=" + designation
                + ", Department=" + department + ", Salary=INR " + String.format("%.2f", salary) + "]";
    }
}
