package com.axsosacademy.DojosAndNinjas.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import com.axsosacademy.DojosAndNinjas.models.Dojo;
import com.axsosacademy.DojosAndNinjas.services.DojoService;

import jakarta.validation.Valid;

@Controller
public class DojoController {

    @Autowired
    private DojoService dojoService;

    @GetMapping("/dojo")
    public String dojos(@ModelAttribute("dojo") Dojo dojo,
                        Model model) {

        model.addAttribute("dojos", dojoService.allDojos());

        return "dojo.jsp";
    }

    @PostMapping("/add/dojo")
    public String createDojo(
            @Valid @ModelAttribute("dojo") Dojo dojo,
            BindingResult result,
            Model model) {

        if (result.hasErrors()) {
            model.addAttribute("dojos", dojoService.allDojos());
            return "dojo.jsp";
        }

        dojoService.createDojo(dojo);

        return "redirect:/dojo";
    }

    @GetMapping("/dojo/{id}")
    public String showDojo(@PathVariable("id") Long id, Model model) {

        Dojo dojo = dojoService.findDojo(id);

        if (dojo == null) {
            return "redirect:/dojo";
        }

        model.addAttribute("dojo", dojo);
        model.addAttribute("ninjas", dojo.getNinjas());

        return "showDojo.jsp";
    }
}