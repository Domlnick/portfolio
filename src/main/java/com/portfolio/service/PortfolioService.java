package com.portfolio.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.portfolio.mapper.ExperienceMapper;
import com.portfolio.mapper.ProjectMapper;
import com.portfolio.mapper.SkillMapper;
import com.portfolio.model.Experience;
import com.portfolio.model.Project;
import com.portfolio.model.Skill;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PortfolioService {

    private final ProjectMapper projectMapper;
    private final SkillMapper skillMapper;
    private final ExperienceMapper experienceMapper;

    public List<Project> getAllProjects() {
        return projectMapper.findAll();
    }

    public List<Skill> getAllSkills() {
        return skillMapper.findAll();
    }

    public List<Skill> getSkillsByCategory(String category) {
        return skillMapper.findByCategory(category);
    }

    public List<Experience> getAllExperiences() {
        return experienceMapper.findAll();
    }

    public List<Experience> getExperiencesByType(String type) {
        return experienceMapper.findByType(type);
    }
}
