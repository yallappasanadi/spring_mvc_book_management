package springmvc_bookmanagementsystem.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import springmvc_bookmanagementsystem.dao.BookDao;
import springmvc_bookmanagementsystem.model.Book;

@Controller
public class BookController{
	
	@Autowired
	BookDao bookDao;
	
	
	@RequestMapping("/books/add")
	public ModelAndView addBook(@ModelAttribute Book book) {
		
		//BookDao bookDao = new BookDao();
		        bookDao.addBook(book);
		       
		       
		       List<Book> list =	bookDao.viewAll();
		   	
		   	ModelAndView modelAndView = new ModelAndView("/bookList.jsp");
		   	         return  modelAndView.addObject("data",list);
		
		       
		         
		
	}
	
	
	@RequestMapping("/books")
	public ModelAndView viewAll() {
		
		//BookDao bookDao = new BookDao();
	List<Book> list =	bookDao.viewAll();
	
	ModelAndView modelAndView = new ModelAndView("/bookList.jsp");
	         return  modelAndView.addObject("data",list);
	}
	
	
	
	@RequestMapping("/books/delete")
	//@ResponseBody
	public ModelAndView deleteById(@ModelAttribute Book book) {
		
		//BookDao bookDao = new BookDao();
		        bookDao.deleteById(book.getId());
	
		       List<Book> list = bookDao.viewAll();
               
               ModelAndView modelAndView = new ModelAndView("/bookList.jsp");
             		  return modelAndView.addObject("data",list);
	
		
	}
	
	
	@RequestMapping("/books/update")
	public ModelAndView edit(@ModelAttribute Book book) {
		
		//BookDao bookDao = new BookDao();
	        bookDao.edit(book);
	        
	                  List<Book> list = bookDao.viewAll();
	                  
	                  ModelAndView modelAndView = new ModelAndView("/bookList.jsp");
	                		  return modelAndView.addObject("data",list);
	                		  
	                		  
	                		  
		
		
		
	}

}
