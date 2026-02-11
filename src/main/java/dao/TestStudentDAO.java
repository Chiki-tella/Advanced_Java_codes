package dao;


import models.Student;

public class TestStudentDAO {

    public static void main(String[] args) {

        StudentDAO dao = new StudentDAO();

        Student s = new Student("Christella", "Munezero", 18);

        if (dao.addStudent(s)) {
            System.out.println("Student added successfully!");
        } else {
            System.out.println("Failed to add student.");
        }
    }
}
