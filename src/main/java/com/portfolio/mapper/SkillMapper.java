package com.portfolio.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.portfolio.model.Skill;

@Mapper
public interface SkillMapper {
    List<Skill> findAll();
    List<Skill> findByCategory(String category);
}
