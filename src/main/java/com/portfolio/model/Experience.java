package com.portfolio.model;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class Experience {
    private Long id;
    private String company;
    private String position;
    private String description;
    private String startDate;
    private String endDate;
    private String type;
    private Integer sortOrder;
}
