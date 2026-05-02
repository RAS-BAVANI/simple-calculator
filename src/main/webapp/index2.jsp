<%@ page import="java.lang.*" %>
<html>
<head>
    <title>Simple Calculator</title>
</head>
<body>

<h2>Calculator (JSP Only)</h2>

<form method="post">
    Number 1: <input type="text" name="num1" required><br><br>
    Number 2: <input type="text" name="num2" required><br><br>

    <select name="operation">
        <option value="add">Add</option>
        <option value="sub">Subtract</option>
        <option value="mul">Multiply</option>
        <option value="div">Divide</option>
    </select><br><br>

    <input type="submit" value="Calculate">
</form>

<hr>

<%
    String result = "";

    if (request.getParameter("num1") != null && request.getParameter("num2") != null) {
        try {
            int a = Integer.parseInt(request.getParameter("num1"));
            int b = Integer.parseInt(request.getParameter("num2"));
            String op = request.getParameter("operation");

            if (op.equals("add")) {
                result = String.valueOf(a + b);
            } else if (op.equals("sub")) {
                result = String.valueOf(a - b);
            } else if (op.equals("mul")) {
                result = String.valueOf(a * b);
            } else if (op.equals("div")) {
                if (b == 0) {
                    result = "Error: Cannot divide by zero";
                } else {
                    result = String.valueOf(a / b);
                }
            }

        } catch (Exception e) {
            result = "Invalid input!";
        }
    }
%>

<h3>Result: <%= result %></h3>

</body>
</html>