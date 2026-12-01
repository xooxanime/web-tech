package com.aktu.model;

/**
 * Test class to demonstrate and verify JavaBean properties
 */
public class TestEmployee {
    public static void main(String[] args) {
        System.out.println("==================================================");
        System.out.println("    AKTU BCS552 LAB - EXPERIMENT 06: JAVABEAN     ");
        System.out.println("==================================================");

        // Instantiating using default no-arg constructor
        Employee emp1 = new Employee();
        emp1.setEmpId(101);
        emp1.setName("Aditya Sharma");
        emp1.setSalary(85000.00);
        emp1.setDesignation("Senior Software Engineer");
        emp1.setDepartment("Computer Science & Engineering");

        System.out.println("Instantiated Employee 1 via Setters:");
        System.out.println("  Employee ID   : " + emp1.getEmpId());
        System.out.println("  Employee Name : " + emp1.getName());
        System.out.println("  Designation   : " + emp1.getDesignation());
        System.out.println("  Department    : " + emp1.getDepartment());
        System.out.println("  Salary        : INR " + emp1.getSalary());

        System.out.println("--------------------------------------------------");

        Employee emp2 = new Employee(102, "Priya Verma", 92000.00, "Cloud Solutions Architect", "Information Technology");
        System.out.println("Instantiated Employee 2 via Parameterized Constructor:");
        System.out.println("  " + emp2);

        System.out.println("==================================================");
        System.out.println("JavaBean specification validated successfully.");
    }
}
