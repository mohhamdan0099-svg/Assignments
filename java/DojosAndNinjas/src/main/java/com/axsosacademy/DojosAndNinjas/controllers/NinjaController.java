package com.axsosacademy.DojosAndNinjas.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import com.axsosacademy.DojosAndNinjas.models.Dojo;
import com.axsosacademy.DojosAndNinjas.models.Ninja;
import com.axsosacademy.DojosAndNinjas.services.DojoService;
import com.axsosacademy.DojosAndNinjas.services.NinjaService;

import jakarta.validation.Valid;

@Controller
public class NinjaController {

    @Autowired
    private NinjaService ninjaService;

    @Autowired
    private DojoService dojoService;

    @GetMapping("/ninja")
    public String ninjas(@ModelAttribute("ninja") Ninja ninja,
                         Model model) {

        model.addAttribute("dojos", dojoService.allDojos());

        return "ninja.jsp";
    }

    @PostMapping("/add/ninja")
    public String createNinja(
            @Valid @ModelAttribute("ninja") Ninja ninja,
            BindingResult result,
            @RequestParam("dojoId") Long dojoId,
            Model model) {

        if (result.hasErrors()) {
            model.addAttribute("dojos", dojoService.allDojos());
            return "ninja.jsp";
        }

        Dojo dojo = dojoService.findDojo(dojoId);

        if (dojo == null) {
            model.addAttribute("dojos", dojoService.allDojos());
            model.addAttribute("error", "Please select a valid dojo.");
            return "ninja.jsp";
        }

        ninja.setDojo(dojo);

        ninjaService.createNinja(ninja);

        return "redirect:/dojo";
    }
}
