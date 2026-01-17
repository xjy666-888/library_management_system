package com.library.service;

import com.library.pojo.Book;
import java.util.List;

public interface BookService {
    // 查询所有图书（分页）
    List<Book> getAllBooks(int pageNum, int pageSize);
    
    // 根据ID查询图书
    Book getBookById(Integer id);
    
    // 根据关键词模糊查询图书（分页)
    List<Book> searchBooksByKeyword(String keyword, int pageNum, int pageSize);
    
    // 根据分类ID查询图书（分页)
    List<Book> getBooksByCategoryId(Integer categoryId, int pageNum, int pageSize);
    
    // 添加图书
    int addBook(Book book);
    
    // 更新图书
    int updateBook(Book book);
    
    // 删除图书
    int deleteBook(Integer id);
    
    // 更新图书库存
    int updateBookStock(Integer id, Integer stock);
    
    // 减少图书库存（用于借阅)
    int decreaseBookStock(Integer id);
    
    // 增加图书库存（用于归还）
    int increaseBookStock(Integer id);
}
