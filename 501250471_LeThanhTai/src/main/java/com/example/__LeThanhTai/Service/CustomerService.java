package com.example.__LeThanhTai.Service;

import org.springframework.stereotype.Service;

import com.example.__LeThanhTai.Entity.Customer;
import com.example.__LeThanhTai.Repository.CustomerRepository;

import lombok.RequiredArgsConstructor;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class CustomerService {
    private final CustomerRepository customerRepository;
    private final org.springframework.jdbc.core.JdbcTemplate jdbcTemplate;

    public Customer findById(Integer id) {
        return customerRepository.findById(id).orElse(null);
    }

    public Optional<Customer> findByEmail(String email) {
        return customerRepository.findByEmail(email);    
    }

    public Customer save(Customer customer) {
        return customerRepository.save(customer);
    }

    public java.util.List<java.util.Map<String, Object>> getCustomerRankings() {
        String sql = "SELECT c.id, c.full_name, c.email, c.phone, " +
                     "COALESCE(SUM(o.total_price), 0) as total_spent, " +
                     "COUNT(o.id) as total_orders " +
                     "FROM customers c " +
                     "LEFT JOIN orders o ON c.id = o.customer_id AND o.status <> 'CANCELLED' " +
                     "GROUP BY c.id, c.full_name, c.email, c.phone " +
                     "HAVING COUNT(o.id) > 0 " + // Chỉ hiện những ai có mua đồ
                     "ORDER BY total_spent DESC, total_orders DESC";
        java.util.List<java.util.Map<String, Object>> list = jdbcTemplate.queryForList(sql);
        java.text.NumberFormat nf = java.text.NumberFormat.getNumberInstance(new java.util.Locale("vi", "VN"));
        for (java.util.Map<String, Object> map : list) {
            Object totalSpent = map.get("total_spent");
            map.put("formatted_spent", totalSpent != null ? (nf.format(totalSpent) + " đ") : "0 đ");
            
            Object fullName = map.get("full_name");
            String letter = "U";
            if (fullName != null) {
                String nameStr = fullName.toString().trim();
                if (!nameStr.isEmpty()) {
                    letter = nameStr.substring(0, 1).toUpperCase();
                }
            }
            map.put("avatar_letter", letter);
        }
        return list;
    }

    public java.util.List<java.util.Map<String, Object>> getCustomerPurchases(Integer customerId) {
        String sql = "SELECT oi.name, oi.price, oi.quantity, oi.total, oi.image, " +
                     "DATE_FORMAT(o.created_at, '%d/%m/%Y %H:%i') as order_date " +
                     "FROM order_items oi " +
                     "JOIN orders o ON oi.order_id = o.id " +
                     "WHERE o.customer_id = ? AND o.status <> 'CANCELLED' " +
                     "ORDER BY o.created_at DESC";
        java.util.List<java.util.Map<String, Object>> list = jdbcTemplate.queryForList(sql, customerId);
        java.text.NumberFormat nf = java.text.NumberFormat.getNumberInstance(new java.util.Locale("vi", "VN"));
        for (java.util.Map<String, Object> map : list) {
            Object price = map.get("price");
            Object total = map.get("total");
            map.put("formatted_price", price != null ? (nf.format(price) + " đ") : "0 đ");
            map.put("formatted_total", total != null ? (nf.format(total) + " đ") : "0 đ");
        }
        return list;
    }
}
