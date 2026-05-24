package com.store.controller;

import com.store.dao.ProductDAO;
import com.store.model.Product;
import com.store.model.Sales;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/sales/*")
public class SalesServlet extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() {
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        if (action == null || action.equals("/")) {
            listSales(request, response);
        } else if (action.equals("/view")) {
            viewSale(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        if (action.equals("/record")) {
            recordSale(request, response);
        }
    }
    
    private void listSales(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Sales> sales = productDAO.getAllSales();
        request.setAttribute("sales", sales);
        request.getRequestDispatcher("/sales.jsp").forward(request, response);
    }
    
    private void viewSale(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        // Implementation for viewing specific sale details
        response.sendRedirect(request.getContextPath() + "/sales/");
    }
    
    private void recordSale(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        try {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
            
            Product product = productDAO.getProductById(productId);
            
            if (product == null) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Product not found");
                return;
            }
            
            if (product.getQuantity() < quantity) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Insufficient stock");
                return;
            }
            
            Sales sale = new Sales(product, quantity, totalAmount);
            productDAO.recordSale(sale);
            
            // Set success message
            HttpSession session = request.getSession();
            session.setAttribute("message", "Sale recorded successfully!");
            session.setAttribute("messageType", "success");
            
            response.sendRedirect(request.getContextPath() + "/sales/");
            
        } catch (Exception e) {
            HttpSession session = request.getSession();
            session.setAttribute("message", "Error recording sale: " + e.getMessage());
            session.setAttribute("messageType", "error");
            response.sendRedirect(request.getContextPath() + "/sales/");
        }
    }
}