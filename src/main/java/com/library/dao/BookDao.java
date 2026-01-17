package com.library.dao;

import com.library.pojo.Book;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface BookDao {
    // 查询所有图书（带分类信息）
    List<Book> selectAll(@Param("pageNum") Integer pageNum, @Param("pageSize") Integer pageSize);

    // 查询所有图书
    //List<Book> getAllBooks();

    // 根据ID查询图书
    Book selectById(Integer id);
    
    // 根据关键词模糊查询图书
    List<Book> selectByKeyword(@Param("keyword") String keyword);
    
    // 根据分类ID查询图书
    List<Book> selectByCategoryId(Integer categoryId);
    
    // 增加图书
    int addBook(Book book);
    
    // 更新图书
    int update(Book book);
    
    // 删除图书
    int delete(Integer id);
    
    // 更新图书库存
    int updateStock(@Param("id") Integer id, @Param("stock") Integer stock);
}
