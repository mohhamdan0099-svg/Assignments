
package com.axsos.BookClub.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsos.BookClub.models.Book;
import com.axsos.BookClub.models.User;
import com.axsos.BookClub.repositories.BookRepository;

@Service
public class BookService {

    private final BookRepository bookRepo;

    public BookService(BookRepository bookRepo) {
        this.bookRepo = bookRepo;
    }

    public List<Book> allBooks() {
        return bookRepo.findAll();
    }

    public Book createBook(Book book, User user) {
        book.setUser(user);
        return bookRepo.save(book);
    }

    public Optional<Book> findBook(Long id) {
        return bookRepo.findById(id);
    }
    
    public Book updateBook(Book book) {
        return bookRepo.save(book);
    }
    
    public void deleteBook(Long id) {
        bookRepo.deleteById(id);
    }
}

