package com.axsosacademy.productsAndCategories.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.axsosacademy.productsAndCategories.models.Category;

import com.axsosacademy.productsAndCategories.services.CategoryService;
import com.axsosacademy.productsAndCategories.services.ProductService;

@Controller
public class CategoryController {
private final CategoryService categoryService;
private final ProductService productService;


public CategoryController(CategoryService categoryService,ProductService productService) {
	this.categoryService= categoryService;
	this.productService=productService;
	
}


@GetMapping("/categories/new")
public String newCategory(@ModelAttribute("category") Category category) {
	return "newCategory.jsp";
}
	

@PostMapping("/categories/create")
public String createCategory(@ModelAttribute("category")Category category){
	categoryService.createCategory(category);
	return "redirect:/";

}



@GetMapping("/categories/{id}")
public String showCategory(@PathVariable("id") Long id, Model model) {
    Category category = categoryService.getCategoryById(id);

    model.addAttribute("category", category);
    model.addAttribute("products",
    		productService.productsNotContainingCategory(category));

    return "showCategory.jsp";
}

@PostMapping("/categories/{id}/addProduct")
public String addProduct(
        @PathVariable("id") Long categoryId,
        @RequestParam("productId") Long productId) {

    categoryService.addProductToCategory(categoryId, productId);

    return "redirect:/categories/" + categoryId;
}





}
