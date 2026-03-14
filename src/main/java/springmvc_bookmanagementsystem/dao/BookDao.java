package springmvc_bookmanagementsystem.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.persistence.Query;

import org.springframework.stereotype.Component;

import springmvc_bookmanagementsystem.model.Book;

@Component
public class BookDao {
	
	               EntityManagerFactory emf =  Persistence.createEntityManagerFactory("dev");
                          EntityManager em  = emf.createEntityManager();
                       EntityTransaction et = em.getTransaction();
                       
                       
					   public void addBook(Book book) {
						
						   et.begin();
						   em.persist(book);
						   et.commit();
						   
						   
						   
						   
						
					   }
					   
					   
					   
					   
					   public List<Book> viewAll() {
					
						 Query query = em.createQuery("select data from Book data");
						 
						          List<Book> list  = query.getResultList();
						          
						          if(list.isEmpty()) {
						        	  return null;
						          }
						          else {
						        	  return list;
						          }
						        }




					   public String deleteById(int id) {

                                Book book =  em.find(Book.class,id);
                                
                                if(book==null) {
                                	return "NO DATA FOUND";
                                }
                                else {
                                	et.begin();
                                	em.remove(book);
                                	et.commit();
                                	
                                	return "data is deleted";
                                }
                                
                                
						
					   }




					   public void edit(Book book) {
						et.begin();
						em.merge(book);
						et.commit();
						
					   }
                       
                       
                       
                       
                       
                                         
}
