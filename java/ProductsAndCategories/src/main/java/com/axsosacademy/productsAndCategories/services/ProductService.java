package com.axsosacademy.productsAndCategories.services;

import java.util.List;


import org.springframework.stereotype.Service;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;
import com.axsosacademy.productsAndCategories.repositories.CategoriesRepository;
import com.axsosacademy.productsAndCategories.repositories.ProductRepository;


@Service
public class ProductService {
	private final ProductRepository productRepo;
	private final CategoriesRepository categoryRepo;
	
	public ProductService(ProductRepository productRepo, CategoriesRepository categoryRepo) {
		this.productRepo = productRepo;
	    this.categoryRepo = categoryRepo;

	}
	
	public Product createProduct(Product product) {
		return productRepo.save(product);
	}
	
	public List<Product> allProducts(){
		return (List<Product>) productRepo.findAll();
	}
	
	 public Product getProductById(Long id) {
		 return productRepo.findById(id).orElse(null);
	    }
	 
	 public List<Product> productsNotContainingCategory(Category category) {
		    return productRepo.findByCategoriesNotContains(category);
		}
	 
	 public void addCategoryToProduct(Long productId, Long categoryId) {

		    Product product = productRepo.findById(productId).orElse(null);

		    Category category = categoryRepo.findById(categoryId).orElse(null);

		    if (product != null && category != null) {
		        if (!product.getCategories().contains(category)) {
		            product.getCategories().add(category);
		            productRepo.save(product);
		        }
		    }
		}
	
}
