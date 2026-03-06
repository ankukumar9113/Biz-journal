<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if (session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Edit Transaction - BizJournal</title>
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
                    <h1>Edit Transaction</h1>
                    <form action="journal" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="${transaction.id}">

                        <label for="type">Transaction Type</label>
                        <select name="type" id="type" disabled style="background-color: #f0f0f0;">
                            <option value="${transaction.type}" selected>${transaction.type}</option>
                        </select>
                        <small style="color: #666;">Type cannot be changed</small>

                        <label for="itemName">Item Name / Category</label>
                        <input type="text" name="itemName" id="itemName" value="${transaction.itemName}" required>

                        <label for="quantity">Quantity</label>
                        <input type="number" name="quantity" id="quantity" value="${transaction.quantity}" required>

                        <label for="amount">Amount (₹)</label>
                        <input type="number" name="amount" id="amount" step="0.01" value="${transaction.amount}"
                            required>

                        <label for="date">Date</label>
                        <input type="date" name="date" id="date" value="${transaction.transactionDate}" disabled
                            style="background-color: #f0f0f0;">
                        <small style="color: #666;">Date cannot be changed</small>

                        <label for="description">Description</label>
                        <textarea name="description" id="description" rows="3"
                            style="width:100%; padding:10px; border:1px solid #ddd;">${transaction.description}</textarea>

                        <div style="display: flex; gap: 10px; margin-top: 20px;">
                            <button type="submit" style="flex: 1;">Update Transaction</button>
                            <a href="report" style="flex: 1;">
                                <button type="button" style="background-color: #6c757d; width: 100%;">Cancel</button>
                            </a>
                        </div>
                    </form>
                </div>
            </body>

            </html>