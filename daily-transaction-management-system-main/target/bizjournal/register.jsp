<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Register - BizJournal</title>
        <link rel="stylesheet" href="assets/css/style.css">
    </head>

    <body>
        <div class="login-form">
            <h1>Create Account</h1>
            <p style="text-align: center; color: #666;">Join BizJournal to manage your business finances</p>

            <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                <p class="error">
                    <%= error %>
                </p>
                <% } %>

                    <% String success=(String) request.getAttribute("success"); if (success !=null) { %>
                        <p class="success">
                            <%= success %>
                        </p>
                        <% } %>

                            <form action="register" method="post">
                                <label for="username">Username</label>
                                <input type="text" id="username" name="username" required minlength="3"
                                    placeholder="Choose a username">

                                <label for="password">Password</label>
                                <input type="password" id="password" name="password" required minlength="6"
                                    placeholder="Choose a password">

                                <label for="confirmPassword">Confirm Password</label>
                                <input type="password" id="confirmPassword" name="confirmPassword" required
                                    minlength="6" placeholder="Re-enter password">

                                <button type="submit" style="margin-top: 10px;">Create Account</button>

                                <p style="text-align: center; margin-top: 20px;">
                                    Already have an account?
                                    <a href="login.jsp" style="color: #007bff; text-decoration: none;">Login here</a>
                                </p>
                            </form>
        </div>
    </body>

    </html>