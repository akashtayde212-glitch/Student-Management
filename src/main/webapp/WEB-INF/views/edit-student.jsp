<%@page import="com.tyss.entity.Course"%>
<%@page import="com.tyss.entity.Student"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#eef2f7;
}

.container{
    width:450px;
    margin:50px auto;
    background:white;
    padding:25px;
    border-radius:8px;
    box-shadow:0 2px 10px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:#2c4a7a;
}

input[type=text],input[type=email]{
    width:100%;
    padding:10px;
    margin:8px 0 15px 0;
    border:1px solid #ccc;
    border-radius:4px;
}

label{
    font-weight:bold;
}

.course-box{
    margin-bottom:20px;
}

button{
    width:100%;
    padding:12px;
    background:#2c4a7a;
    color:white;
    border:none;
    border-radius:4px;
    cursor:pointer;
}

button:hover{
    background:#1d3557;
}
</style>

</head>
<body>

<%
Student student = (Student) request.getAttribute("student");
List<Course> courses = (List<Course>) request.getAttribute("courses");
%>

<% if(student != null){ %>

<div class="container">

    <h2>Edit Student</h2>

    <form action="update-student" method="post">

        <input type="hidden" name="id"
               value="<%= student.getId() %>">

        <label>Name</label>
        <input type="text"
               name="name"
               value="<%= student.getName() %>"
               required>

        <label>Email</label>
        <input type="email"
               name="email"
               value="<%= student.getEmail() %>"
               required>

        <label>Select Courses</label>

        <div class="course-box">

        <%
        if(courses != null){
            for(Course c : courses){

                boolean checked = false;

                if(student.getCourses() != null){
                    for(Course sc : student.getCourses()){
                        if(c.getId().equals(sc.getId())){
                            checked = true;
                            break;
                        }
                    }
                }
        %>

            <input type="checkbox"
                   name="courseIds"
                   value="<%= c.getId() %>"
                   <%= checked ? "checked" : "" %> >

            <%= c.getName() %><br>

        <%
            }
        }
        %>

        </div>

        <button type="submit">Update Student</button>

    </form>

</div>

<% } else { %>

<h2 style="text-align:center;color:red;margin-top:100px;">
    Student Not Found
</h2>

<% } %>

</body>
</html>