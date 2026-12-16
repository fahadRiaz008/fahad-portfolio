import 'package:flutter/material.dart';

class ProjectItem {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final List<String> techStack;
  final List<String> highlights;
  final Map<String, String>
  metrics; // e.g. {"Time Saved": "89%", "Students": "200+"}
  final String? liveUrl;
  final String? githubUrl;
  final bool isPlaceholder;
  final IconData icon;
  final Color accentColor;

  const ProjectItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.techStack,
    required this.highlights,
    required this.metrics,
    this.liveUrl,
    this.githubUrl,
    this.isPlaceholder = false,
    required this.icon,
    required this.accentColor,
  });
}

class SkillItem {
  final String name;
  final double proficiency; // 0.0 to 1.0
  final IconData? icon;
  final Color? color;
  final bool isCore;

  const SkillItem({
    required this.name,
    this.proficiency = 0.85,
    this.icon,
    this.color,
    this.isCore = false,
  });
}

class SkillCategory {
  final String title;
  final IconData icon;
  final List<SkillItem> skills;
  final Color color;

  const SkillCategory({
    required this.title,
    required this.icon,
    required this.skills,
    required this.color,
  });
}

class ExperienceItem {
  final String role;
  final String company;
  final String period;
  final String duration;
  final String location;
  final String
  typeBadge; // e.g. "Formal Internship", "Project-Based", "Self-Driven", "Govt. Training"
  final List<String> achievements;
  final List<String> tags;
  final Color accentColor;
  final IconData icon;

  const ExperienceItem({
    required this.role,
    required this.company,
    required this.period,
    required this.duration,
    required this.location,
    this.typeBadge = "Experience",
    required this.achievements,
    required this.tags,
    required this.accentColor,
    this.icon = Icons.work_outline_rounded,
  });
}

class EducationItem {
  final String degree;
  final String institution;
  final String period;
  final String gradeOrCgpa;
  final String description;
  final IconData icon;
  final Color color;

  const EducationItem({
    required this.degree,
    required this.institution,
    required this.period,
    required this.gradeOrCgpa,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class StatItem {
  final int count;
  final String prefix;
  final String suffix;
  final String label;
  final String sublabel;
  final IconData icon;
  final Color color;
  final bool showCount;

  const StatItem({
    required this.count,
    this.prefix = "",
    this.suffix = "+",
    required this.label,
    required this.sublabel,
    required this.icon,
    required this.color,
    this.showCount = true,
  });
}

class CertificationItem {
  final String title;
  final String issuer;
  final String year;
  final String description;
  final List<String> topics;
  final String? credentialUrl;
  final IconData icon;
  final Color color;

  const CertificationItem({
    required this.title,
    required this.issuer,
    required this.year,
    required this.description,
    required this.topics,
    this.credentialUrl,
    required this.icon,
    required this.color,
  });
}
