package com.vanh.CourseWeb.repository;

import com.vanh.CourseWeb.entity.CategoryEntity;
import com.vanh.CourseWeb.dto.RevenueDTO;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CategoryRepository extends JpaRepository<CategoryEntity, Long> {

    // JPQL Query: Tính tổng doanh thu theo danh mục
    @Query("SELECT new com.vanh.CourseWeb.dto.RevenueDTO$RevenueByCategoryDTO(" +
            "   c.category.name, " +       // Lấy tên category
            "   SUM(od.price) " +          // Tính tổng tiền
            ") " +
            "FROM OrderDetailEntity od " +
            "JOIN od.courseEntity c " +    // Nối sang bảng Course
            "JOIN od.orderEntity o " +     // Nối sang bảng Order
            "WHERE o.status = 'PAID' " +   // Chỉ lấy đơn đã PAID
            "GROUP BY c.category.name")
    List<RevenueDTO.RevenueByCategoryDTO> getRevenueByCategory();
    Optional<CategoryEntity> findByName(String categoryName);
}
