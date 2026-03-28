package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import dao.ProductDAO;
import model.Product;

@WebServlet("/ProductServlet")
public class ProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        ProductDAO dao = new ProductDAO();
        String action = req.getParameter("action");

        try {

            // ✅ FIX: if action null → treat as add
            if (action == null || action.equals("add")) {

                int id = Integer.parseInt(req.getParameter("id"));
                String name = req.getParameter("name");
                int qty = Integer.parseInt(req.getParameter("quantity"));
                double price = Double.parseDouble(req.getParameter("price"));

                dao.addProduct(new Product(id, name, qty, price));
            }

            else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                dao.deleteProduct(id);
            }

            else if ("update".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                int qty = Integer.parseInt(req.getParameter("quantity"));
                dao.updateQuantity(id, qty);
            }

            res.sendRedirect("index.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}