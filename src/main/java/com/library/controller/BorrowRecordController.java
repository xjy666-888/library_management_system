package com.library.controller;

import com.github.pagehelper.PageInfo;
import com.library.pojo.BorrowRecord;
import com.library.pojo.User;
import com.library.service.BorrowRecordService;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.List;

@Controller
@RequestMapping("/borrow")
public class BorrowRecordController {

    @Autowired
    private BorrowRecordService borrowRecordService;

    // 我的借阅记录
    @GetMapping("/my")
    public String myBorrowRecords(@RequestParam(defaultValue = "1") int pageNum,
                                  @RequestParam(defaultValue = "5") int pageSize,
                                  HttpSession session,
                                  Model model) {
        User user = (User) session.getAttribute("user");
        if (user != null) {
            List<BorrowRecord> records = borrowRecordService.getBorrowRecordsByUserId(user.getId(), pageNum, pageSize);
            PageInfo<BorrowRecord> pageInfo = new PageInfo<>(records);
            model.addAttribute("pageInfo", pageInfo);
            return "borrow/my";
        } else {
            return "redirect:/user/login";
        }
    }

    // 所有借阅记录（管理员)
    @GetMapping("/all")
    public String allBorrowRecords(@RequestParam(defaultValue = "1") int pageNum,
                                   @RequestParam(defaultValue = "5") int pageSize,
                                   HttpSession session,
                                   Model model) {
        User user = (User) session.getAttribute("user");
        if (user != null && "admin".equals(user.getRole())) {
            List<BorrowRecord> records = borrowRecordService.getAllBorrowRecords(pageNum, pageSize);
            PageInfo<BorrowRecord> pageInfo = new PageInfo<>(records);
            model.addAttribute("pageInfo", pageInfo);
            return "borrow/all";
        } else {
            return "redirect:/user/login";
        }
    }

    // 归还图书
    @GetMapping("/return/{id}")
    public String returnBook(@PathVariable("id") Integer id,
                             HttpSession session,
                             Model model) {
        User user = (User) session.getAttribute("user");
        if (user != null) {
            boolean result = borrowRecordService.returnBook(id);
            if (result) {
                model.addAttribute("success", "归还成功");
            } else {
                model.addAttribute("error", "归还失败");
            }
            return "redirect:/borrow/my";
        } else {
            return "redirect:/user/login";
        }
    }

    // 导出借阅记录为Excel
    @GetMapping("/export")
    public void exportBorrowRecords(HttpServletResponse response,
                                    HttpSession session) throws IOException {
        User user = (User) session.getAttribute("user");
        if (user != null && "admin".equals(user.getRole())) {
            // 获取所有借阅记录
            List<BorrowRecord> records = borrowRecordService.getAllBorrowRecords(1, Integer.MAX_VALUE);
            
            // 创建Excel工作簿
            Workbook workbook = new XSSFWorkbook();
            Sheet sheet = workbook.createSheet("借阅记录");
            
            // 创建表头
            Row headerRow = sheet.createRow(0);
            String[] headers = {"ID", "用户名", "图书名称", "作者", "借阅日期", "归还日期", "状态"};
            for (int i = 0; i < headers.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(headers[i]);
                // 设置表头样式
                CellStyle style = workbook.createCellStyle();
                Font font = workbook.createFont();
                font.setBold(true);
                style.setFont(font);
                style.setAlignment(HorizontalAlignment.CENTER);
                style.setVerticalAlignment(VerticalAlignment.CENTER);
                style.setBorderTop(BorderStyle.THIN);
                style.setBorderBottom(BorderStyle.THIN);
                style.setBorderLeft(BorderStyle.THIN);
                style.setBorderRight(BorderStyle.THIN);
                cell.setCellStyle(style);
            }
            
            // 填充数据
            for (int i = 0; i < records.size(); i++) {
                BorrowRecord record = records.get(i);
                Row dataRow = sheet.createRow(i + 1);
                
                dataRow.createCell(0).setCellValue(record.getId());
                dataRow.createCell(1).setCellValue(record.getUser().getRealName());
                dataRow.createCell(2).setCellValue(record.getBook().getName());
                dataRow.createCell(3).setCellValue(record.getBook().getAuthor());
                dataRow.createCell(4).setCellValue(record.getBorrowDate().toString());
                dataRow.createCell(5).setCellValue(record.getReturnDate() != null ? record.getReturnDate().toString() : "未归还");
                
                String statusStr = "";
                switch (record.getStatus()) {
                    case 0:
                        statusStr = "已借阅";
                        break;
                    case 1:
                        statusStr = "已归还";
                        break;
                    case 2:
                        statusStr = "逾期";
                        break;
                }
                dataRow.createCell(6).setCellValue(statusStr);
                
                // 设置数据单元格样式
                for (int j = 0; j < headers.length; j++) {
                    Cell cell = dataRow.getCell(j);
                    CellStyle style = workbook.createCellStyle();
                    style.setAlignment(HorizontalAlignment.CENTER);
                    style.setVerticalAlignment(VerticalAlignment.CENTER);
                    style.setBorderTop(BorderStyle.THIN);
                    style.setBorderBottom(BorderStyle.THIN);
                    style.setBorderLeft(BorderStyle.THIN);
                    style.setBorderRight(BorderStyle.THIN);
                    cell.setCellStyle(style);
                }
            }
            
            // 自动调整列宽
            for (int i = 0; i < headers.length; i++) {
                sheet.autoSizeColumn(i);
                // 适当调整列宽，避免内容被截断
                sheet.setColumnWidth(i, sheet.getColumnWidth(i) + 256);
            }
            
            // 设置响应头
            response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            response.setCharacterEncoding("UTF-8");
            String fileName = URLEncoder.encode("借阅记录" + System.currentTimeMillis() + ".xlsx", "UTF-8");
            response.setHeader("Content-Disposition", "attachment; filename=" + fileName);
            
            // 输出Excel文件
            OutputStream outputStream = response.getOutputStream();
            workbook.write(outputStream);
            outputStream.flush();
            outputStream.close();
            workbook.close();
        } else {
            response.sendRedirect("/user/login");
        }
    }
}
