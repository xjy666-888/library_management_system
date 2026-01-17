package com.library.dao;

import com.library.pojo.BorrowRecord;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface BorrowRecordDao {
    // 查询所有借阅记录
    List<BorrowRecord> selectAll();
    
    // 根据用户ID查询借阅记录
    List<BorrowRecord> selectByUserId(Integer userId);
    
    // 根据图书ID查询借阅记录
    List<BorrowRecord> selectByBookId(Integer bookId);
    
    // 根据ID查询借阅记录
    BorrowRecord selectById(Integer id);
    
    // 插入借阅记录
    int insert(BorrowRecord borrowRecord);
    
    // 更新借阅记录
    int update(BorrowRecord borrowRecord);
    
    // 删除借阅记录
    int delete(Integer id);
    
    // 根据用户ID和图书ID查询未归还的借阅记录
    BorrowRecord selectByUserIdAndBookIdAndStatus(@Param("userId") Integer userId, @Param("bookId") Integer bookId, @Param("status") Integer status);
}
