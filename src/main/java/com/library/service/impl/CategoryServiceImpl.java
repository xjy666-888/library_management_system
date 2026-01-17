package com.library.service.impl;

import com.library.dao.CategoryDao;
import com.library.pojo.Category;
import com.library.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CategoryServiceImpl implements CategoryService {

    @Autowired
    private CategoryDao categoryDao;

    @Override
    public List<Category> getAllCategories() {
        return categoryDao.getAllCategories();
    }

    @Override
    public Category getCategoryById(Integer id) {
        return categoryDao.selectById(id);
    }

    @Override
    public int addCategory(Category category) {
        return categoryDao.insert(category);
    }

    @Override
    public int updateCategory(Category category) {
        return categoryDao.update(category);
    }

    @Override
    public int deleteCategory(Integer id) {
        return categoryDao.delete(id);
    }
}
