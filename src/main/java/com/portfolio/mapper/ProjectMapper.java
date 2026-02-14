package com.portfolio.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.portfolio.model.Project;

@Mapper
public interface ProjectMapper {
    List<Project> findAll();
    Project findById(Long id);
}
