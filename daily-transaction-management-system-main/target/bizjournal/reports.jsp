<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <% if (session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
                <!DOCTYPE html>
                <html>

                <head>
                    <title>Financial Report - BizJournal</title>
                    <link rel="stylesheet" href="assets/css/style.css">
                    <style>
                        .summary-box {
                            display: flex;
                            justify-content: space-around;
                            margin-bottom: 20px;
                        }

                        .stat {
                            text-align: center;
                            padding: 15px;
                            background: #f8f9fa;
                            border-radius: 5px;
                            width: 30%;
                        }

                        .positive {
                            color: green;
                        }

                        .negative {
                            color: red;
                        }
                    </style>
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
                        <h1>Financial Report</h1>

                        <div class="summary-box">
                            <div class="stat">
                                <h3>Total Sales</h3>
                                <p class="positive">₹
                                    <fmt:formatNumber value="${totalSales}" minFractionDigits="2" />
                                </p>
                            </div>
                            <div class="stat">
                                <h3>Total Expenses</h3>
                                <p class="negative">₹
                                    <fmt:formatNumber value="${totalExpenses}" minFractionDigits="2" />
                                </p>
                            </div>
                            <div class="stat">
                                <h3>Net Profit</h3>
                                <p class="${profit >= 0 ? 'positive' : 'negative'}">
                                    ₹
                                    <fmt:formatNumber value="${profit}" minFractionDigits="2" />
                                </p>
                            </div>
                        </div>

                        <h2>Transaction History</h2>
                        <table>
                            <thead>
                                <tr>
                                    <th>Date</th>
                                    <th>Type</th>
                                    <th>Item/Description</th>
                                    <th>Quantity</th>
                                    <th>Price (₹)</th>
                                    <th>Amount (₹)</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="t" items="${transactions}">
                                    <tr>
                                        <td>${t.transactionDate}</td>
                                        <td>
                                            <span
                                                style="color: ${t.type == 'SALE' ? 'green' : 'red'}; font-weight: bold;">
                                                ${t.type}
                                            </span>
                                        </td>
                                        <td>${t.itemName} <c:if test="${not empty t.description}">(${t.description})
                                            </c:if>
                                        </td>
                                        <td>${t.quantity}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${t.quantity > 0}">
                                                    <fmt:formatNumber value="${t.amount / t.quantity}"
                                                        minFractionDigits="2" maxFractionDigits="2" />
                                                </c:when>
                                                <c:otherwise>
                                                    0.00
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>₹
                                            <fmt:formatNumber value="${t.amount}" minFractionDigits="2" />
                                        </td>
                                        <td style="white-space: nowrap;">
                                            <a href="journal?action=edit&id=${t.id}"
                                                style="display: inline-block; padding: 6px 12px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; font-size: 14px; margin-right: 5px; min-width: 60px; text-align: center; vertical-align: middle;">Edit</a>
                                            <form action="journal" method="post"
                                                style="display: inline-block; margin: 0; vertical-align: middle;"
                                                onsubmit="return confirm('Are you sure you want to delete this transaction?');">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="${t.id}">
                                                <button type="submit"
                                                    style="padding: 6px 12px; background-color: #dc3545; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 14px; min-width: 60px;">Delete</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </body>

                </html>