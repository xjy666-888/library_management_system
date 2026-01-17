package com.library.service.impl;

import com.github.pagehelper.PageHelper;
import com.library.dao.BookDao;
import com.library.pojo.Book;
import com.library.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookServiceImpl implements BookService {

    @Autowired
    private BookDao bookDao;

    @Override
    public List<Book> getAllBooks(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return bookDao.selectAll(pageNum, pageSize);
    }

    @Override
    public Book getBookById(Integer id) {
        return bookDao.selectById(id);
    }

    @Override
    public List<Book> searchBooksByKeyword(String keyword, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return bookDao.selectByKeyword(keyword);
    }

    @Override
    public List<Book> getBooksByCategoryId(Integer categoryId, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return bookDao.selectByCategoryId(categoryId);
    }

    @Override
    public int addBook(Book book) {
        //补全基本属性
        book.setCreateTime(new java.util.Date());
        book.setUpdateTime(new java.util.Date());

        return bookDao.addBook(book);
    }

    @Override
    public int updateBook(Book book) {
        return bookDao.update(book);
    }

    @Override
    public int deleteBook(Integer id) {
        return bookDao.delete(id);
    }

    @Override
    public int updateBookStock(Integer id, Integer stock) {
        return bookDao.updateStock(id, stock);
    }

    @Override
    public int decreaseBookStock(Integer id) {
        Book book = bookDao.selectById(id);
        if (book != null && book.getStock() > 0) {
            return bookDao.updateStock(id, book.getStock() - 1);
        }
        return 0;
    }

    @Override
    public int increaseBookStock(Integer id) {
        Book book = bookDao.selectById(id);
        if (book != null) {
            return bookDao.updateStock(id, book.getStock() + 1);
        }
        return 0;
    }
}
