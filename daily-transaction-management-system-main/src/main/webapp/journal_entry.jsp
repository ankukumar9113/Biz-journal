<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <% if (session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Add Transaction - BizJournal</title>
            <link rel="stylesheet" href="assets/css/style.css">
            <script>
                function calculateAmount() {
                    var quantity = parseFloat(document.getElementById('quantity').value) || 0;
                    var price = parseFloat(document.getElementById('price').value) || 0;
                    var amount = quantity * price;
                    document.getElementById('amount').value = amount.toFixed(2);
                }

                // Set minimum date to today
                window.onload = function () {
                    var today = new Date().toISOString().split('T')[0];
                    document.getElementById('date').setAttribute('min', today);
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
                <h1>New Journal Entry</h1>
                <form action="journal" method="post">
                    <label for="type">Transaction Type</label>
                    <select name="type" id="type" required>
                        <option value="SALE">Sale</option>
                        <option value="EXPENSE">Expense</option>
                    </select>

                    <label for="itemName">Item Name / Category</label>
                    <input type="text" name="itemName" id="itemName" required>

                    <label for="quantity">Quantity</label>
                    <input type="number" name="quantity" id="quantity" value="1" min="1" onchange="calculateAmount()"
                        oninput="calculateAmount()" required>

                    <label for="price">Price per Unit (₹)</label>
                    <input type="number" name="price" id="price" step="0.01" min="0.01" onchange="calculateAmount()"
                        oninput="calculateAmount()" required>

                    <label for="amount">Total Amount (₹)</label>
                    <input type="number" name="amount" id="amount" step="0.01" readonly
                        style="background-color: #f0f0f0;">

                    <label for="date">Date</label>
                    <input type="date" name="date" id="date" required>

                    <label for="description">Description</label>
                    <textarea name="description" id="description" rows="3"
                        style="width:100%; padding:10px; border:1px solid #ddd;" required></textarea>

                    <button type="submit" style="margin-top: 20px;">Save Entry</button>
                </form>
            </div>
        </body>

        </html>