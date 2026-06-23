<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.tyss.entity.Course" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Student</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2f7;
        }

        .modal {
            width: 450px;
            margin: 80px auto;
            background: white;
            border-radius: 6px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.2);
        }

        .modal-header {
            background: #2c4a7a;
            color: white;
            padding: 15px;
            font-size: 18px;
        }

        .modal-body {
            padding: 20px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
        }

        input[type="text"],
        input[type="email"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        .checkbox-group {
            margin: 15px 0;
        }

        .checkbox-group label {
            display: block;
            font-weight: normal;
            margin: 8px 0;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: #2b6cb0;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }

        .btn:hover {
            background: #1f4e87;
        }
    </style>
</head>

<body>

<div class="modal">

    <div class="modal-header">
        Add New Student
    </div>

    <div class="modal-body">

        <form action="add-student" method="post">

            <label>Name:</label>
            <input type="text" name="name" required>

            <label>Email:</label>
            <input type="email" name="email" required>

            <label>Select Courses:</label>

            <div class="checkbox-group">

                <%
                    List<Course> courses =
                            (List<Course>) request.getAttribute("courses");

                    if (courses != null) {
                        for (Course c : courses) {
                %>

                    <label>
                        <input type="checkbox"
                               name="courseIds"
                               value="<%= c.getId() %>">

                        <%= c.getName() %>
                    </label>

                <%
                        }
                    }
                %>

            </div>

            <button type="submit" class="btn">
                Save Student
            </button>

        </form>

    </div>

</div>

</body>
</html>