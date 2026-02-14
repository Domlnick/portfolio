package com.portfolio.model;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class Skill {
    private Long id;
    private String name;
    private String category;
    private Integer proficiency;
    private String iconClass;
    private Integer sortOrder;
}
