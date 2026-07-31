package com.vanh.CourseWeb.service.impl;

import com.vanh.CourseWeb.dto.CategoryDTO;
import com.vanh.CourseWeb.dto.RevenueDTO;
import com.vanh.CourseWeb.entity.CategoryEntity;
import com.vanh.CourseWeb.repository.CategoryRepository;
import com.vanh.CourseWeb.service.CategoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
public class CategoryServiceImpl implements CategoryService {

    private final CategoryRepository categoryRepository;

    @Override
    public List<CategoryDTO> getAllCategories() {
        List<CategoryEntity> categoryEntities = categoryRepository.findAll();
        List<CategoryDTO> result = new ArrayList<>();
        for (CategoryEntity item : categoryEntities) {
            CategoryDTO category = new CategoryDTO();
            category.setId(item.getId());
            category.setName(item.getName());
            result.add(category);
        }
        return result;
    }

    @Override
    public List<RevenueDTO.RevenueByCategoryDTO> getRevenueByCategory() {

        List<RevenueDTO.RevenueByCategoryDTO> data = categoryRepository.getRevenueByCategory();

        //  Tính tổng doanh thu toàn hệ thống để làm mẫu số
        double totalAll = data.stream()
                .mapToDouble(RevenueDTO.RevenueByCategoryDTO::getTotalRevenue)
                .sum();

        // Tính % cho từng danh mục
        for (RevenueDTO.RevenueByCategoryDTO item : data) {
            if (totalAll > 0) {
                double rawPercent = (item.getTotalRevenue() / totalAll) * 100;
                // Làm tròn 2 chữ số thập phân
                item.setPercentage(Math.round(rawPercent * 100.0) / 100.0);
            } else {
                item.setPercentage(0.0);
            }
        }

        return data;
    }
}