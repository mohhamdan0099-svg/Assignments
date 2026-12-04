package com.axsosacademy.productsAndCategories.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;
import com.axsosacademy.productsAndCategories.repositories.CategoriesRepository;
import com.axsosacademy.productsAndCategories.repositories.ProductRepository;

@Service
public class CategoryService {
	private final CategoriesRepository categoryRepo;
	private final ProductRepository productRepo;
	
	public CategoryService(CategoriesRepository categoryRepo, ProductRepository productRepo) {
		this.categoryRepo = categoryRepo;
		this.productRepo = productRepo;
	}
	
	public Category createCategory(Category category) {
		return categoryRepo.save(category);
	}
	
	public List<Category> allCategories(){
		return (List<Category>) categoryRepo.findAll();
	}
	 public Category getCategoryById(Long id) {
	        Optional<Category> optionalCategory = categoryRepo.findById(id);
	        return optionalCategory.orElse(null);
	    }
	 
	 
	 public List<Category> categoriesNotContainingProduct(Product product) {
		    return categoryRepo.findByProductsNotContains(product);
		}
	 
	 public void addProductToCategory(Long categoryId, Long productId) {

		    Category category = categoryRepo.findById(categoryId).orElse(null);
		    Product product = productRepo.findById(productId).orElse(null);

		    if (category != null && product != null) {
		    	if (!product.getCategories().contains(category)) {
		    		 product.getCategories().add(category);
		             productRepo.save(product);
		    }
		}
	 }
	
	
}
	

