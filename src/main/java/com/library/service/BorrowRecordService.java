package com.library.service;

import com.library.pojo.BorrowRecord;
import java.util.List;

public interface BorrowRecordService {
    // 查询所有借阅记录（分页）
    List<BorrowRecord> getAllBorrowRecords(int pageNum, int pageSize);
    
    // 根据用户ID查询借阅记录（分页）
    List<BorrowRecord> getBorrowRecordsByUserId(Integer userId, int pageNum, int pageSize);
    
    // 借阅图书（需要事务管理）
    boolean borrowBook(Integer userId, Integer bookId);
    
    // 归还图书（需要事务管理）
    boolean returnBook(Integer recordId);
    
    // 根据ID查询借阅记录
    BorrowRecord getBorrowRecordById(Integer id);
}
