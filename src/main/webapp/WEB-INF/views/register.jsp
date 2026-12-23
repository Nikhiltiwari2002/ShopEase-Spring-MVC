<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Registration</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 40px;
        }

        .container {
            width: 400px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
        }

        label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        button:hover {
            background-color: #0056b3;
        }

        .error {
            color: red;
            font-size: 13px;
            display: block;
            margin-top: 5px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Customer Registration</h2>

    <form:form modelAttribute="customer"
               action="${pageContext.request.contextPath}/register"
               method="post">

        <label>First Name</label>
        <form:input path="firstName"/>
        <form:errors path="firstName" cssClass="error"/>

        <label>Last Name</label>
        <form:input path="lastName"/>
        <form:errors path="lastName" cssClass="error"/>

        <label>Email</label>
        <form:input path="email" type="email"/>
        <form:errors path="email" cssClass="error" id="emailError"/>

        <label>Password</label>
        <form:password path="password"/>
        <form:errors path="password" cssClass="error"/>

        <label>Phone</label>
        <form:input path="phone"/>
        <form:errors path="phone" cssClass="error"/>

        <label>Address</label>
        <form:textarea path="address" rows="3"/>
        <form:errors path="address" cssClass="error"/>

        <button type="submit">Register</button>

    </form:form>

</div>

    <script>
        const emailInput = document.getElementById("email");
        const emailError = document.getElementById("emailError");

        if (emailInput && emailError) {
            emailInput.addEventListener("input", function () {
                emailError.style.display = "none";
            });
        }
    </script>

</body>
</html>
