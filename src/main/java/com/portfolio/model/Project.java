package com.portfolio.model;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class Project {
    private Long id;
    private String title;
    private String description;
    private String techStack;
    private String imageUrl;
    private String githubUrl;
    private String demoUrl;
    private Integer sortOrder;
    private String period;
    private String role;
    private String tasks;
    private String achievements;
    private String improvements;
}
