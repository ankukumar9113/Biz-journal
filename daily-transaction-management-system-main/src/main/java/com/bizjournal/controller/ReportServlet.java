package com.bizjournal.controller;

import com.bizjournal.dao.TransactionDAO;
import com.bizjournal.model.Transaction;
import com.bizjournal.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/report")
public class ReportServlet extends HttpServlet {
    private TransactionDAO transactionDAO = new TransactionDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Get current user from session
        User user = (User) session.getAttribute("user");

        // Get only transactions for this user
        List<Transaction> transactions = transactionDAO.getTransactionsByUser(user.getId());

        BigDecimal totalSales = BigDecimal.ZERO;
        BigDecimal totalExpenses = BigDecimal.ZERO;

        for (Transaction t : transactions) {
            if ("SALE".equals(t.getType())) {
                totalSales = totalSales.add(t.getAmount());
            } else if ("EXPENSE".equals(t.getType())) {
                totalExpenses = totalExpenses.add(t.getAmount());
            }
        }

        req.setAttribute("transactions", transactions);
        req.setAttribute("totalSales", totalSales);
        req.setAttribute("totalExpenses", totalExpenses);
        req.setAttribute("profit", totalSales.subtract(totalExpenses));

        req.getRequestDispatcher("reports.jsp").forward(req, resp);
    }
}
