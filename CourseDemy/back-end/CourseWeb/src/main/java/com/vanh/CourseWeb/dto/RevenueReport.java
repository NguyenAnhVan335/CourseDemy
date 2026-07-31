package com.vanh.CourseWeb.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

public class RevenueReport {
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class RevenueByCategoryDTO {
        private String categoryName;  // Tên danh mục
        private Double totalRevenue;  // Doanh thu
        private Double percentage;    // Tỷ trọng %

        // Constructor 2 tham số để dùng cho câu Query trong Repository
        // (Lúc query chưa có phần trăm, nên để tạm là 0)
        public RevenueByCategoryDTO(String categoryName, Double totalRevenue) {
            this.categoryName = categoryName;
            this.totalRevenue = totalRevenue;
            this.percentage = 0.0;
        }
    }
}
