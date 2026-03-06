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
import java.sql.Date;
import java.time.LocalDate;

@WebServlet("/journal")
public class JournalServlet extends HttpServlet {
    private TransactionDAO transactionDAO = new TransactionDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");

        if ("edit".equals(action)) {
            User user = (User) session.getAttribute("user");
            int id = Integer.parseInt(req.getParameter("id"));
            Transaction transaction = transactionDAO.getTransactionById(id, user.getId());

            if (transaction != null) {
                req.setAttribute("transaction", transaction);
                req.getRequestDispatcher("edit_transaction.jsp").forward(req, resp);
            } else {
                resp.sendRedirect("report");
            }
        } else {
            resp.sendRedirect("journal_entry.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            transactionDAO.deleteTransaction(id, user.getId());
            resp.sendRedirect("report");
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            String itemName = req.getParameter("itemName");
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            BigDecimal amount = new BigDecimal(req.getParameter("amount"));
            String description = req.getParameter("description");

            transactionDAO.updateTransaction(id, itemName, quantity, amount, description, user.getId());
            resp.sendRedirect("report");
        } else {
            // Add new transaction
            String type = req.getParameter("type");
            String itemName = req.getParameter("itemName");
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            BigDecimal amount = new BigDecimal(req.getParameter("amount"));
            String dateStr = req.getParameter("date");
            String description = req.getParameter("description");

            Date transactionDate = (dateStr != null && !dateStr.isEmpty()) ? Date.valueOf(dateStr)
                    : Date.valueOf(LocalDate.now());

            Transaction transaction = new Transaction();
            transaction.setType(type);
            transaction.setItemName(itemName);
            transaction.setQuantity(quantity);
            transaction.setAmount(amount);
            transaction.setTransactionDate(transactionDate);
            transaction.setDescription(description);

            transactionDAO.addTransaction(transaction, user.getId());
            resp.sendRedirect("dashboard.jsp");
        }
    }
}
