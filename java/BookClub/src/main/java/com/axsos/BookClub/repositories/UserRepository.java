package com.axsos.BookClub.repositories;

import java.util.Optional;

import org.springframework.data.repository.CrudRepository;

import com.axsos.BookClub.models.User;

public interface UserRepository extends CrudRepository<User, Long> {
	 Optional<User> findByEmail(String email);
}
