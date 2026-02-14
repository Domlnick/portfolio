package com.portfolio.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.portfolio.service.PortfolioService;

import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
public class MainController {

    private final PortfolioService portfolioService;

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("projects", portfolioService.getAllProjects());
        model.addAttribute("skills", portfolioService.getAllSkills());
        model.addAttribute("experiences", portfolioService.getAllExperiences());
        return "index";
    }
}
