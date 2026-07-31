package com.vanh.CourseWeb.controller;

import com.vanh.CourseWeb.dto.CategoryDTO;
import com.vanh.CourseWeb.dto.RevenueDTO;
import com.vanh.CourseWeb.service.CategoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequiredArgsConstructor
public class CategoryController {

    private final CategoryService categoryService;

    // GET: Lấy danh sách category
    @GetMapping("/categories")
    public ResponseEntity<List<CategoryDTO>> getAllCategories() {
        // Bọc trong ResponseEntity
        return ResponseEntity.ok(categoryService.getAllCategories());
    }

    // GET: Lấy doanh thu từ các danh mục
    @GetMapping("/revenue-categories")
    public ResponseEntity<List<RevenueDTO.RevenueByCategoryDTO>> getRevenueByCategory() {
        return ResponseEntity.ok(
                categoryService.getRevenueByCategory()
        );
    }
}