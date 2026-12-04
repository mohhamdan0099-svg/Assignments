
package com.axsos.BookClub.services;

import java.util.Optional;

import org.mindrot.jbcrypt.BCrypt;
import org.springframework.stereotype.Service;
import org.springframework.validation.BindingResult;

import com.axsos.BookClub.models.Login;
import com.axsos.BookClub.models.User;
import com.axsos.BookClub.repositories.UserRepository;

@Service
public class UserService {

    private final UserRepository userRepo;

    public UserService(UserRepository userRepo) {
        this.userRepo = userRepo;
    }

    public User login(Login newLogin, BindingResult result) {

        // Find user in the DB by email
        Optional<User> potentialUser =
                userRepo.findByEmail(newLogin.getEmail());

        if (potentialUser.isEmpty()) {
            result.rejectValue("email", "Not Found",
                    "Email does not exist!");
            return null;
        }

        // Get the user object
        User user = potentialUser.get();

        // Check the password
        if (!BCrypt.checkpw(newLogin.getPassword(), user.getPassword())) {
            result.rejectValue("password", "Invalid",
                    "Email or password is incorrect!");
        }

        // Return null if there are errors
        if (result.hasErrors()) {
            return null;
        }

        return user;
    }

    public User register(User user, BindingResult result) {

        // Check if email already exists
        Optional<User> potentialNewUser =
                userRepo.findByEmail(user.getEmail());

        if (potentialNewUser.isPresent()) {
            result.rejectValue("email", "Exists",
                    "This email already exists!");
        }

        // Check if passwords match
        if (!user.getPassword().equals(user.getConfirm())) {
            result.rejectValue("confirm", "Not.Match",
                    "Passwords do not match!");
        }

        // Return null if there are errors
        if (result.hasErrors()) {
            return null;
        }

        // Hash password and save user
        String hashedPassword =
                BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());

        user.setPassword(hashedPassword);

        return userRepo.save(user);
    }

    public Optional<User> getUser(Long id) {
        return userRepo.findById(id);
    }
}
