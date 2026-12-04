package com.axsos.BookClub.controllers;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

import org.springframework.stereotype.Controller;

import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.axsos.BookClub.models.Login;
import com.axsos.BookClub.models.User;
import com.axsos.BookClub.services.UserService;

@Controller
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }
    
    @GetMapping("/")
    public String index(
            @ModelAttribute("user") User user,
            @ModelAttribute("login") Login login) {

        return "index.jsp";
    }
    
    @PostMapping("/register")
    public String register(
            @Valid @ModelAttribute("user") User user,
            BindingResult result,
            @ModelAttribute("login") Login login,
            HttpSession session) {

        User newUser = userService.register(user, result);

        if (result.hasErrors()) {
            return "index.jsp";
        }

        session.setAttribute("userId", newUser.getId());

        return "redirect:/books";
    }
    
    
    @PostMapping("/login")
    public String login(
            @Valid @ModelAttribute("login") Login login,
            BindingResult result,
            @ModelAttribute("user") User uuser,
            HttpSession session) {

        User user = userService.login(login, result);

        if (result.hasErrors()) {
            return "index.jsp";
        }

        session.setAttribute("userId", user.getId());

        return "redirect:/books";
    }
    
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
    
    
}