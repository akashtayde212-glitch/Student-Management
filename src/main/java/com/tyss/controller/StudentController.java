package com.tyss.controller;

import java.security.Principal;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tyss.dto.StudentDTO;
import com.tyss.entity.Course;
import com.tyss.entity.Student;
import com.tyss.entity.User;
import com.tyss.repo.CourseRepo;
import com.tyss.repo.StudentRepo;
import com.tyss.repo.UserRepo;
import com.tyss.service.UserService;

@Controller
public class StudentController {

    @Autowired
    private UserRepo userRepo;

    @Autowired
    private StudentRepo studentRepo;

    @Autowired
    private CourseRepo courseRepo;

    @Autowired
    private UserService userService;

    // ADD STUDENT PAGE
    @GetMapping("/add-student")
    public String addStudentPage(Model model, Principal principal) {

        Integer uid = userService.getUid(principal);

        List<Course> courses = courseRepo.findByUserUid(uid);

        model.addAttribute("student", new StudentDTO());
        model.addAttribute("courses", courses);

        return "add-student";
    }

    // SAVE STUDENT
    @PostMapping("/add-student")
    public String saveStudent(@ModelAttribute("student") StudentDTO dto,
                              Principal principal) {

        Optional<User> opt = userRepo.findByEmail(principal.getName());

        if (opt.isEmpty()) {
            return "redirect:/login?msg=Please Login Again!!";
        }

        Student student = new Student();
        student.setName(dto.getName());
        student.setEmail(dto.getEmail());
        student.setUser(opt.get());

        if (dto.getCourseIds() != null && !dto.getCourseIds().isEmpty()) {
            List<Course> selectedCourses =
                    courseRepo.findAllById(dto.getCourseIds());

            student.setCourses(selectedCourses);
        }

        studentRepo.save(student);

        return "redirect:/view-students";
    }

    // VIEW ALL STUDENTS
    @GetMapping("/view-students")
    public String viewStudentPage(Principal principal, Model model) {

        Integer uid = userService.getUid(principal);

        List<Student> students = studentRepo.findByUserUid(uid);

        model.addAttribute("students", students);

        return "view-students";
    }

    // EDIT STUDENT PAGE
    @GetMapping("/edit-student")
    public String editStudent(@RequestParam Integer id,
                              Model model,
                              Principal principal) {

        Optional<Student> optStudent = studentRepo.findById(id);

        if (optStudent.isEmpty()) {
            return "redirect:/view-students";
        }

        Integer uid = userService.getUid(principal);

        List<Course> courses = courseRepo.findByUserUid(uid);

        model.addAttribute("student", optStudent.get());
        model.addAttribute("courses", courses);

        return "edit-student";
    }

    // UPDATE STUDENT
    @PostMapping("/update-student")
    public String updateStudent(@RequestParam Integer id,
                                @RequestParam String name,
                                @RequestParam String email,
                                @RequestParam(required = false) List<Integer> courseIds) {

        Optional<Student> opt = studentRepo.findById(id);

        if (opt.isEmpty()) {
            return "redirect:/view-students";
        }

        Student student = opt.get();

        student.setName(name);
        student.setEmail(email);

        if (courseIds != null && !courseIds.isEmpty()) {

            List<Course> courses = courseRepo.findAllById(courseIds);

            student.setCourses(courses);
        } else {
            student.setCourses(null);
        }

        studentRepo.save(student);

        return "redirect:/view-students";
    }

    // DELETE STUDENT
    @GetMapping("/delete-student")
    public String deleteStudent(@RequestParam Integer id) {

        studentRepo.deleteById(id);

        return "redirect:/view-students";
    }
}