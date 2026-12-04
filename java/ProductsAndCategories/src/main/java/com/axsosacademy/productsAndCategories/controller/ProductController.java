package com.axsosacademy.productsAndCategories.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.axsosacademy.productsAndCategories.models.Product;
import com.axsosacademy.productsAndCategories.services.ProductService;
import com.axsosacademy.productsAndCategories.services.CategoryService;

@Controller
public class ProductController {
	private final ProductService productService;
	private final CategoryService categoryService;
	
	public ProductController(ProductService productService, CategoryService categoryService ) {
		this.productService = productService;
		this.categoryService = categoryService;
	}
	
	@GetMapping("/")
	public String home(Model model) {
	    model.addAttribute("products", productService.allProducts());
	    model.addAttribute("categories", categoryService.allCategories());
	    return "index.jsp";
	}
	
	@GetMapping("/products/new")
	public String newProduct(@ModelAttribute("product") Product product) {
	    return "newProduct.jsp";
	}
	
	@PostMapping("/products/create")
	public String createProduct(@ModelAttribute("product") Product product) {

	    productService.createProduct(product);

	    return "redirect:/";
	}
	
	
	
	@GetMapping("/products/{id}")
	public String showProduct(@PathVariable("id") Long id, Model model) {
	    Product product = productService.getProductById(id);

	    model.addAttribute("product", product);
	    model.addAttribute("categories",
	        categoryService.categoriesNotContainingProduct(product));

	    return "showProduct.jsp";
	}
	
	@PostMapping("/products/{id}/addCategory")
	public String addCategory(
	        @PathVariable("id") Long productId,
	        @RequestParam("categoryId") Long categoryId) {

	    productService.addCategoryToProduct(productId, categoryId);

	    return "redirect:/products/" + productId;
	}
	
	
	
}
