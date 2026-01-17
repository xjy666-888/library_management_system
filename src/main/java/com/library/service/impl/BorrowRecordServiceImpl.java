package com.library.service.impl;

import com.github.pagehelper.PageHelper;
import com.library.dao.BorrowRecordDao;
import com.library.pojo.BorrowRecord;
import com.library.service.BookService;
import com.library.service.BorrowRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
public class BorrowRecordServiceImpl implements BorrowRecordService {

    @Autowired
    private BorrowRecordDao borrowRecordDao;

    @Autowired
    private BookService bookService;

    @Override
    public List<BorrowRecord> getAllBorrowRecords(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return borrowRecordDao.selectAll();
    }

    @Override
    public List<BorrowRecord> getBorrowRecordsByUserId(Integer userId, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return borrowRecordDao.selectByUserId(userId);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean borrowBook(Integer userId, Integer bookId) {
        // 检查用户是否已经借阅了这本书
        BorrowRecord existingRecord = borrowRecordDao.selectByUserIdAndBookIdAndStatus(userId, bookId, 0);
        if (existingRecord != null) {
            return false; // 已经借阅了这本书
        }

        // 减少图书库存
        int result = bookService.decreaseBookStock(bookId);
        if (result <= 0) {
            return false; // 库存不足
        }

        // 添加借阅记录
        BorrowRecord borrowRecord = new BorrowRecord();
        borrowRecord.setUserId(userId);
        borrowRecord.setBookId(bookId);
        borrowRecord.setBorrowDate(new Date());
        borrowRecord.setStatus(0);
        result = borrowRecordDao.insert(borrowRecord);
        return result > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean returnBook(Integer recordId) {
        // 查询借阅记录
        BorrowRecord borrowRecord = borrowRecordDao.selectById(recordId);
        if (borrowRecord == null || borrowRecord.getStatus() != 0) {
            return false; // 记录不存在或已归还
        }

        // 更新借阅记录状态
        borrowRecord.setReturnDate(new Date());
        borrowRecord.setStatus(1);
        int result = borrowRecordDao.update(borrowRecord);
        if (result <= 0) {
            return false;
        }

        // 增加图书库存
        result = bookService.increaseBookStock(borrowRecord.getBookId());
        return result > 0;
    }

    @Override
    public BorrowRecord getBorrowRecordById(Integer id) {
        return borrowRecordDao.selectById(id);
    }
}
