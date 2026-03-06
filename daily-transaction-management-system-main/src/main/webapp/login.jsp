<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>BizJournal Login</title>
        <link rel="stylesheet" href="assets/css/style.css">
    </head>

    <body>
        <div class="login-form">
            <h1>BizJournal</h1>
            <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                <p class="error">
                    <%= error %>
                </p>
                <% } %>
                    <form action="login" method="post">
                        <label for="username">Username</label>
                        <input type="text" id="username" name="username" required>

                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" required>

                        <button type="submit">Login</button>

                        <p style="text-align: center; margin-top: 20px;">
                            Don't have an account?
                            <a href="register.jsp" style="color: #007bff; text-decoration: none;">Register here</a>
                        </p>
                    </form>
        </div>
    </body>

    </html>