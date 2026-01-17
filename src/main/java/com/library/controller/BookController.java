package com.library.controller;

import com.github.pagehelper.PageInfo;
import com.library.pojo.Book;
import com.library.pojo.User;
import com.library.service.BookService;
import com.library.service.BorrowRecordService;
import com.library.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/book")
public class BookController {

    @Autowired
    private BookService bookService;

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private BorrowRecordService borrowRecordService;

    // 图书列表
    @GetMapping("/list")
    public String bookList(@RequestParam(defaultValue = "1") int pageNum,
                          @RequestParam(defaultValue = "5") int pageSize,
                          Model model) {
        List<Book> books = bookService.getAllBooks(pageNum, pageSize);
        PageInfo<Book> pageInfo = new PageInfo<>(books);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("categories", categoryService.getAllCategories());
        return "book/list";
    }

    // 根据分类查询图书
    @GetMapping("/category/{categoryId}")
    public String bookListByCategory(@PathVariable("categoryId") Integer categoryId,
                                    @RequestParam(defaultValue = "1") int pageNum,
                                    @RequestParam(defaultValue = "5") int pageSize,
                                    Model model) {
        List<Book> books = bookService.getBooksByCategoryId(categoryId, pageNum, pageSize);
        PageInfo<Book> pageInfo = new PageInfo<>(books);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("categories", categoryService.getAllCategories());
        model.addAttribute("currentCategoryId", categoryId);
        return "book/list";
    }

    // 搜索图书
    @GetMapping("/search")
    public String searchBooks(@RequestParam("keyword") String keyword,
                             @RequestParam(defaultValue = "1") int pageNum,
                             @RequestParam(defaultValue = "5") int pageSize,
                             Model model) {
        List<Book> books = bookService.searchBooksByKeyword(keyword, pageNum, pageSize);
        PageInfo<Book> pageInfo = new PageInfo<>(books);
        model.addAttribute("pageInfo", pageInfo);
        model.addAttribute("categories", categoryService.getAllCategories());
        model.addAttribute("keyword", keyword);
        return "book/list";
    }

    // 图书详情
    @GetMapping("/detail/{id}")
    public String bookDetail(@PathVariable("id") Integer id, Model model) {
        Book book = bookService.getBookById(id);
        model.addAttribute("book", book);
        return "book/detail";
    }

    // 借阅图书
    @PostMapping("/borrow/{id}")
    public String borrowBook(@PathVariable("id") Integer id,
                            HttpSession session,
                            Model model) {
        User user = (User) session.getAttribute("user");
        if (user != null) {
            boolean result = borrowRecordService.borrowBook(user.getId(), id);
            if (result) {
                model.addAttribute("success", "借阅成功");
            } else {
                model.addAttribute("error", "借阅失败，可能是库存不足或已借阅");
            }
            Book book = bookService.getBookById(id);
            model.addAttribute("book", book);
            return "book/detail";
        } else {
            return "redirect:/user/login";
        }
    }

    // 图书管理页面（管理员)
    @GetMapping("/manage")
    public String bookManage(@RequestParam(defaultValue = "1") int pageNum,
                            @RequestParam(defaultValue = "5") int pageSize,
                            Model model,
                            HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user != null && "admin".equals(user.getRole())) {
            List<Book> books = bookService.getAllBooks(pageNum, pageSize);
            PageInfo<Book> pageInfo = new PageInfo<>(books);
            model.addAttribute("pageInfo", pageInfo);
            model.addAttribute("categories", categoryService.getAllCategories());
            return "book/manage";
        } else {
            return "redirect:/book/list";
        }
    }

    // 关键：添加类级别路径映射，统一前缀 /admin/book
    @Controller
    @RequestMapping("/admin/book") // 类级别路径前缀，确保请求路径完整
    public class AdminBookController {

        private CategoryService categoryService;
        private BookService bookService;

        // 关键：添加 @Autowired 注解，Spring 自动注入 Service 实现类
        @Autowired
        public AdminBookController(CategoryService categoryService, BookService bookService) {
            this.categoryService = categoryService;
            this.bookService = bookService;
        }

        // 保留原有 GET /add 方法（权限校验 + 页面跳转）
        @GetMapping("/add")
        public String addBookPage(Model model, HttpSession session) {
            User user = (User) session.getAttribute("user");
            if (user != null && "admin".equals(user.getRole())) {
                model.addAttribute("categories", categoryService.getAllCategories());
                return "book/add";
            } else {
                return "redirect:/admin/login";
            }
        }

        // 保留原有 POST /add 方法（表单提交 + 入库处理）
        @PostMapping("/add")
        public String addBook(Book book, HttpSession session, Model model) {
            User user = (User) session.getAttribute("user");
            if (user != null && "admin".equals(user.getRole())) {
                if (book == null) {
                    model.addAttribute("error", "提交的图书数据无效");
                    model.addAttribute("categories", categoryService.getAllCategories());
                    return "book/add";
                }
                int result = bookService.addBook(book);
                if (result > 0) {
                    return "redirect:/book/manage";
                } else {
                    model.addAttribute("error", "添加图书失败");
                    model.addAttribute("categories", categoryService.getAllCategories());
                    return "book/add";
                }
            } else {
                return "redirect:/admin/login";
            }
        }

        // 新增：添加 /admin/book/manage 映射（解决重定向 404）
        @GetMapping("/manage")
        public String bookManage(Model model, HttpSession session) {
            User user = (User) session.getAttribute("user");
            if (user != null && "admin".equals(user.getRole())) {
                model.addAttribute("bookList", bookService.getAllBooks(1, 5)); // 需在 BookService 中新增 getAllBooks 方法
                return "book/manage"; // 对应 /WEB-INF/jsp/book/manage.jsp
            } else {
                return "redirect:/admin/login";
            }
        }
    }
    // 更新图书页面（管理员)
    @GetMapping("/update/{id}")
    public String updateBookPage(@PathVariable("id") Integer id,
                                 Model model,
                                 HttpSession session) {
        // 参数校验
        if (id == null || id <= 0) {
            return "redirect:/book/list";
        }

        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            return "redirect:/book/list";
        }

        try {
            Book book = bookService.getBookById(id);
            if (book == null) {
                // 处理图书不存在的情况
                model.addAttribute("error", "图书不存在");
                return "redirect:/book/list";
            }

            model.addAttribute("book", book);
            model.addAttribute("categories", categoryService.getAllCategories());
            return "book/update";
        } catch (Exception e) {
            // 记录错误日志
            model.addAttribute("error", "获取图书信息失败");
            return "redirect:/book/list";
        }
    }


    // 更新图书处理（管理员)
    @PostMapping("/update")
    public String updateBook(Book book,
                             HttpSession session,
                             Model model) {
        // 验证用户权限
        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            return "redirect:/book/list";
        }

        // 验证图书对象
        if (book == null || book.getId() == null || book.getId() <= 0) {
            model.addAttribute("error", "无效的图书信息");
            model.addAttribute("categories", categoryService.getAllCategories());
            return "book/update";
        }

        try {
            int result = bookService.updateBook(book);
            if (result > 0) {
                return "redirect:/book/manage";
            } else {
                model.addAttribute("error", "更新图书失败");
                model.addAttribute("book", book);
                model.addAttribute("categories", categoryService.getAllCategories());
                return "book/update";
            }
        } catch (Exception e) {
            // 记录异常日志
            model.addAttribute("error", "更新图书时发生错误: " + e.getMessage());
            model.addAttribute("book", book);
            model.addAttribute("categories", categoryService.getAllCategories());
            return "book/update";
        }
    }

    // 更新图书库存（管理员）
    @PostMapping("/updateStock")
    public String updateBookStock(@RequestParam("id") Integer id,
                                  @RequestParam("stock") Integer stock,
                                  HttpSession session,
                                  Model model) {
        // 验证用户权限
        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            return "redirect:/book/list";
        }

        // 参数验证
        if (id == null || id <= 0 || stock == null || stock < 0) {
            model.addAttribute("error", "无效的图书信息");
            // 获取图书信息用于显示
            Book book = bookService.getBookById(id);
            model.addAttribute("book", book);
            model.addAttribute("categories", categoryService.getAllCategories());
            return "book/update";
        }

        try {
            // 调用服务层更新库存
            bookService.updateBookStock(id, stock);
            return "redirect:/book/manage";
        } catch (Exception e) {
            // 获取图书信息用于显示
            Book book = bookService.getBookById(id);
            // 记录异常日志
            model.addAttribute("error", "更新图书库存时发生错误: " + e.getMessage());
            model.addAttribute("book", book);
            model.addAttribute("categories", categoryService.getAllCategories());
            return "book/update";
        }
    }



    // 删除图书（管理员)
    @GetMapping("/delete/{id}")
    public String deleteBook(@PathVariable("id") Integer id,
                             HttpSession session,
                             RedirectAttributes redirectAttributes) { // 替换 Model 为 RedirectAttributes
        if (id == null || id <= 0) {
            redirectAttributes.addFlashAttribute("error", "无效的图书ID");
            return "redirect:/book/manage";
        }

        User user = (User) session.getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            redirectAttributes.addFlashAttribute("error", "无管理员权限，无法删除图书");
            return "redirect:/book/list";
        }

        try {
            bookService.deleteBook(id);
            redirectAttributes.addFlashAttribute("success", "图书删除成功");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "删除图书时发生错误: " + e.getMessage());
        }

        return "redirect:/book/manage";
    }
}
