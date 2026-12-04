package com.axsos.BookClub.repositories;

import org.springframework.data.repository.CrudRepository;

import com.axsos.BookClub.models.Book;
import java.util.List;

public interface BookRepository extends CrudRepository <Book,Long>{
	 List<Book> findAll();
}
