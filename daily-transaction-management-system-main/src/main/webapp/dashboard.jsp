<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if (session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>BizJournal Dashboard</title>
                <link rel="stylesheet" href="assets/css/style.css">
            </head>

            <body>
                <div class="nav">
                    <a href="dashboard.jsp">Dashboard</a>
                    <a href="journal_entry.jsp">New Sale/Expense</a>
                    <a href="credit_entry.jsp">Credit Sales</a>
                    <a href="report">Reports</a>
                    <a href="logout">Logout</a>
                </div>

                <div class="container">
                    <h1>Welcome, ${user.username}</h1>

                    <div class="dashboard-cards">
                        <div class="card">
                            <h2>Record Transaction</h2>
                            <p>Log a new sale or business expense.</p>
                            <a href="journal_entry.jsp"><button>Go to Journal</button></a>
                        </div>
                        <div class="card">
                            <h2>Credit Sales</h2>
                            <p>Manage customer credits and payments.</p>
                            <a href="credit_entry.jsp"><button>Manage Credits</button></a>
                        </div>
                        <div class="card">
                            <h2>Financial Reports</h2>
                            <p>View profit and loss statements and transaction history.</p>
                            <a href="report"><button>View Reports</button></a>
                        </div>
                    </div>
                </div>
            </body>

            </html>