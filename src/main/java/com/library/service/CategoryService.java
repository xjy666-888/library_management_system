package com.library.service;

import com.library.pojo.Category;
import java.util.List;

public interface CategoryService {
    // 查询所有分类?
    List<Category> getAllCategories();
    
    // 根据ID查询分类
    Category getCategoryById(Integer id);
    
    // 添加分类
    int addCategory(Category category);
    
    // 更新分类
    int updateCategory(Category category);
    
    // 删除分类
    int  deleteCategory(Integer id);
}
