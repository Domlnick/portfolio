package com.portfolio.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.portfolio.model.Experience;

@Mapper
public interface ExperienceMapper {
    List<Experience> findAll();
    List<Experience> findByType(String type);
}
