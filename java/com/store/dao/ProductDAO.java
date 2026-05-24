package com.store.dao;

import com.store.model.Product;
import com.store.model.Sales;
import com.store.model.Purchase;
import com.store.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class ProductDAO {
    
    // Add new product
    public void addProduct(Product product) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.save(product);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
    
    // Get all products
    public List<Product> getAllProducts() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Product", Product.class).list();
        }
    }
    
    // Get product by ID
    public Product getProductById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Product.class, id);
        }
    }
    
    // Update product
    public void updateProduct(Product product) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.update(product);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
    
    // Delete product
    public void deleteProduct(int id) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            Product product = session.get(Product.class, id);
            if (product != null) {
                session.delete(product);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
    
    // Record sale
    public void recordSale(Sales sale) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            
            // Update product quantity
            Product product = sale.getProduct();
            int newQuantity = product.getQuantity() - sale.getQuantity();
            if (newQuantity < 0) {
                throw new Exception("Insufficient stock!");
            }
            product.setQuantity(newQuantity);
            session.update(product);
            
            // Save sale record
            session.save(sale);
            
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
    
    // Record purchase
    public void recordPurchase(Purchase purchase) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            
            // Update product quantity
            Product product = purchase.getProduct();
            int newQuantity = product.getQuantity() + purchase.getQuantity();
            product.setQuantity(newQuantity);
            session.update(product);
            
            // Save purchase record
            session.save(purchase);
            
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }
    
    // Get all sales
    public List<Sales> getAllSales() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Sales ORDER BY saleDate DESC", Sales.class).list();
        }
    }
    
    // Get all purchases
    public List<Purchase> getAllPurchases() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("FROM Purchase ORDER BY purchaseDate DESC", Purchase.class).list();
        }
    }
    
    // Get dashboard statistics
    public Object[] getDashboardStats() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Long totalProducts = (Long) session.createQuery("SELECT COUNT(*) FROM Product").uniqueResult();
            Long totalSales = (Long) session.createQuery("SELECT COUNT(*) FROM Sales").uniqueResult();
            Long totalPurchases = (Long) session.createQuery("SELECT COUNT(*) FROM Purchase").uniqueResult();
            
            Double totalRevenue = (Double) session.createQuery("SELECT COALESCE(SUM(totalAmount), 0) FROM Sales").uniqueResult();
            Double totalExpense = (Double) session.createQuery("SELECT COALESCE(SUM(totalAmount), 0) FROM Purchase").uniqueResult();
            
            return new Object[]{totalProducts, totalSales, totalPurchases, totalRevenue, totalExpense};
        }
    }
}