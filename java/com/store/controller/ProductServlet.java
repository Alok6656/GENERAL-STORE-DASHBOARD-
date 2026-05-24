package com.store.controller;

import com.store.dao.ProductDAO;
import com.store.model.Product;
import com.store.model.Sales;
import com.store.model.Purchase;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/product/*")
public class ProductServlet extends HttpServlet {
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
            listProducts(request, response);
        } else if (action.equals("/add")) {
            showAddForm(request, response);
        } else if (action.equals("/edit")) {
            showEditForm(request, response);
        } else if (action.equals("/delete")) {
            deleteProduct(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        if (action.equals("/add")) {
            addProduct(request, response);
        } else if (action.equals("/edit")) {
            updateProduct(request, response);
        } else if (action.equals("/sale")) {
            recordSale(request, response);
        } else if (action.equals("/purchase")) {
            recordPurchase(request, response);
        }
    }
    
    private void listProducts(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Product> products = productDAO.getAllProducts();
        request.setAttribute("products", products);
        request.getRequestDispatcher("/products.jsp").forward(request, response);
    }
    
    private void showAddForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/add-product.jsp").forward(request, response);
    }
    
    private void addProduct(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        Product product = new Product(name, category, price, quantity);
        productDAO.addProduct(product);
        
        response.sendRedirect(request.getContextPath() + "/product/");
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Product product = productDAO.getProductById(id);
        request.setAttribute("product", product);
        request.getRequestDispatcher("/edit-product.jsp").forward(request, response);
    }
    
    private void updateProduct(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        Product product = new Product(name, category, price, quantity);
        product.setId(id);
        productDAO.updateProduct(product);
        
        response.sendRedirect(request.getContextPath() + "/product/");
    }
    
    private void deleteProduct(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        productDAO.deleteProduct(id);
        response.sendRedirect(request.getContextPath() + "/product/");
    }
    
    private void recordSale(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        
        Product product = productDAO.getProductById(productId);
        Sales sale = new Sales(product, quantity, totalAmount);
        productDAO.recordSale(sale);
        
        response.sendRedirect(request.getContextPath() + "/product/");
    }
    
    private void recordPurchase(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        
        Product product = productDAO.getProductById(productId);
        Purchase purchase = new Purchase(product, quantity, totalAmount);
        productDAO.recordPurchase(purchase);
        
        response.sendRedirect(request.getContextPath() + "/product/");
    }
}