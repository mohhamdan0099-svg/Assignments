package com.axsos.BookClub.controllers;
import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.validation.BindingResult;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

import com.axsos.BookClub.models.Book;
import com.axsos.BookClub.models.User;
import com.axsos.BookClub.services.BookService;
import com.axsos.BookClub.services.UserService;

@Controller
public class BookController {

    private final BookService bookService;
    private final UserService userService;

    public BookController(BookService bookService, UserService userService) {
        this.bookService = bookService;
        this.userService = userService;
    }
    
    @GetMapping("/books")
    public String allBooks(HttpSession session, Model model) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        Long userId = (Long) session.getAttribute("userId");

        User user = userService.getUser(userId).orElse(null);

        if (user == null) {
            session.invalidate();
            return "redirect:/";
        }

        model.addAttribute("user", user);
        model.addAttribute("books", bookService.allBooks());

        return "books.jsp";
    }
    
    @GetMapping("/books/new")
    public String newBook(
            @ModelAttribute("book") Book book,
            HttpSession session) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        return "newBook.jsp";
    }
    
    @PostMapping("/books")
    public String createBook(
            @Valid @ModelAttribute("book") Book book,
            BindingResult result,
            HttpSession session) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        Long userId = (Long) session.getAttribute("userId");

        User user = userService.getUser(userId).orElse(null);

        if (user == null) {
            session.invalidate();
            return "redirect:/";
        }

        if (result.hasErrors()) {
            return "newBook.jsp";
        }

        bookService.createBook(book, user);

        return "redirect:/books";
    }
    
    @GetMapping("/books/{id}")
    public String showBook(
            @PathVariable("id") Long id,
            Model model,
            HttpSession session) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        Optional<Book> book = bookService.findBook(id);

        if (book.isEmpty()) {
            return "redirect:/books";
        }

        model.addAttribute("book", book.get());

        return "showBook.jsp";
    }
    
    @GetMapping("/books/{id}/edit")
    public String editBook(
            @PathVariable("id") Long id,
            Model model,
            HttpSession session) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        Long userId = (Long) session.getAttribute("userId");

        User user = userService.getUser(userId).orElse(null);

        if (user == null) {
            session.invalidate();
            return "redirect:/";
        }

        Book book = bookService.findBook(id).orElse(null);

        if (book == null) {
            return "redirect:/books";
        }

        if (!book.getUser().getId().equals(userId)) {
            return "redirect:/books";
        }

        model.addAttribute("book", book);

        return "editBook.jsp";
    }
    
    @PostMapping("/books/{id}/edit")
    public String updateBook(
            @PathVariable("id") Long id,
            @Valid @ModelAttribute("book") Book book,
            BindingResult result,
            HttpSession session) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        Long userId = (Long) session.getAttribute("userId");

        User user = userService.getUser(userId).orElse(null);

        if (user == null) {
            session.invalidate();
            return "redirect:/";
        }

        Book existingBook = bookService.findBook(id).orElse(null);

        if (existingBook == null) {
            return "redirect:/books";
        }

        if (!existingBook.getUser().getId().equals(userId)) {
            return "redirect:/books";
        }

        if (result.hasErrors()) {
            return "editBook.jsp";
        }

        existingBook.setTitle(book.getTitle());
        existingBook.setAuthor(book.getAuthor());
        existingBook.setThoughts(book.getThoughts());

        bookService.updateBook(existingBook);

        return "redirect:/books/" + id;
    }
    
    @PostMapping("/books/{id}/delete")
    public String deleteBook(
            @PathVariable("id") Long id,
            HttpSession session) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        Long userId = (Long) session.getAttribute("userId");

        Book book = bookService.findBook(id).orElse(null);

        if (book == null) {
            return "redirect:/books";
        }

        if (!book.getUser().getId().equals(userId)) {
            return "redirect:/books";
        }

        bookService.deleteBook(id);

        return "redirect:/books";
    }
    
    
}