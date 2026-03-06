<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <% if (session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
                <!DOCTYPE html>
                <html>

                <head>
                    <title>Credit Sales - BizJournal</title>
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
                        <h1>New Credit Sale</h1>
                        <form action="credit" method="post">
                            <input type="hidden" name="action" value="add">

                            <label for="customerName">Customer Name</label>
                            <input type="text" name="customerName" id="customerName" required>

                            <label for="itemDetails">Item Details</label>
                            <input type="text" name="itemDetails" id="itemDetails" required>

                            <label for="amountDue">Amount Due (₹)</label>
                            <input type="number" name="amountDue" id="amountDue" step="0.01" min="0.01" required>

                            <label for="dueDate">Due Date</label>
                            <input type="date" name="dueDate" id="dueDate" required>

                            <button type="submit" style="margin-top: 20px;">Record Credit Sale</button>
                        </form>

                        <hr style="margin: 30px 0;">

                        <h2>Recent Credit Sales</h2>
                        <c:choose>
                            <c:when test="${not empty creditSales}">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Customer</th>
                                            <th>Item</th>
                                            <th>Amount (₹)</th>
                                            <th>Due Date</th>
                                            <th>Status</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="cs" items="${creditSales}">
                                            <tr>
                                                <td>${cs.customerName}</td>
                                                <td>${cs.itemDetails}</td>
                                                <td>₹
                                                    <fmt:formatNumber value="${cs.amountDue}" minFractionDigits="2" />
                                                </td>
                                                <td>${cs.dueDate}</td>
                                                <td>
                                                    <span
                                                        style="color: ${cs.status == 'PAID' ? 'green' : 'orange'}; font-weight: bold;">
                                                        ${cs.status}
                                                    </span>
                                                </td>
                                                <td style="white-space: nowrap;">
                                                    <a href="credit?action=edit&id=${cs.id}"
                                                        style="display: inline-block; padding: 6px 12px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; font-size: 14px; margin-right: 5px; min-width: 60px; text-align: center; vertical-align: middle;">Edit</a>
                                                    <c:if test="${cs.status != 'PAID'}">
                                                        <form action="credit" method="post"
                                                            style="display: inline-block; margin: 0; vertical-align: middle;"
                                                            onsubmit="return confirm('Mark this credit sale as PAID?');">
                                                            <input type="hidden" name="action" value="mark-paid">
                                                            <input type="hidden" name="id" value="${cs.id}">
                                                            <button type="submit"
                                                                style="padding: 6px 12px; background-color: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 14px; min-width: 90px;">Mark
                                                                Paid</button>
                                                        </form>
                                                    </c:if>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </c:when>
                            <c:otherwise>
                                <p>No credit sales recorded yet.</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </body>

                </html>