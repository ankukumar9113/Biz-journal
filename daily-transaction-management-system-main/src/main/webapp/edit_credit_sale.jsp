<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if (session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Edit Credit Sale - BizJournal</title>
                <link rel="stylesheet" href="assets/css/style.css">
                <script>
                    // Set minimum date to today
                    window.onload = function () {
                        var today = new Date().toISOString().split('T')[0];
                        document.getElementById('dueDate').setAttribute('min', today);
                    };
                </script>
            </head>

            <body>
                <div class="nav">
                    <a href="dashboard.jsp">Dashboard</a>
                    <a href="journal_entry.jsp">New Sale/Expense</a>
                    <a href="credit">Credit Sales</a>
                    <a href="report">Reports</a>
                    <a href="logout">Logout</a>
                </div>

                <div class="container">
                    <h1>Edit Credit Sale</h1>
                    <form action="credit" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="${creditSale.id}">

                        <label for="customerName">Customer Name</label>
                        <input type="text" name="customerName" id="customerName" value="${creditSale.customerName}"
                            required>

                        <label for="itemDetails">Item Details</label>
                        <input type="text" name="itemDetails" id="itemDetails" value="${creditSale.itemDetails}"
                            required>

                        <label for="amountDue">Amount Due (₹)</label>
                        <input type="number" name="amountDue" id="amountDue" step="0.01" min="0.01"
                            value="${creditSale.amountDue}" required>

                        <label for="dueDate">Due Date</label>
                        <input type="date" name="dueDate" id="dueDate" value="${creditSale.dueDate}" required>

                        <label for="status">Status</label>
                        <select name="status" id="status" style="background-color: #f0f0f0;" disabled>
                            <option value="${creditSale.status}" selected>${creditSale.status}</option>
                        </select>
                        <small style="color: #666;">Use "Mark as Paid" button to change status</small>

                        <div style="display: flex; gap: 10px; margin-top: 20px;">
                            <button type="submit" style="flex: 1;">Update Credit Sale</button>
                            <a href="credit" style="flex: 1;">
                                <button type="button" style="background-color: #6c757d; width: 100%;">Cancel</button>
                            </a>
                        </div>
                    </form>
                </div>
            </body>

            </html>