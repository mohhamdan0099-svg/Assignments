package com.axsosacademy.productsAndCategories.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;


import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;


public interface CategoriesRepository extends CrudRepository<Category, Long> {
	
	 List<Category> findAllByProducts(Product product);

	 List<Category> findByProductsNotContains(Product product);
}
