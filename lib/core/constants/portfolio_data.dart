import 'package:flutter/material.dart';

import '../../models/portfolio_models.dart';
import 'app_colors.dart';

class PortfolioData {
  PortfolioData._();

  // Animated Impact Counter Stats
  static const List<StatItem> stats = [
    StatItem(
      count: 3,
      suffix: " Mos",
      label: "Industry Experience",
      sublabel: "Flutter Developer Intern · DevEx",
      icon: Icons.work_outline_rounded,
      color: AppColors.secondary,
      showCount: false,
    ),
    StatItem(
      count: 1,
      suffix: "x",
      label: "Government Certified",
      sublabel: "Punjab Skill Development Initiative (PSDI)",
      icon: Icons.verified_rounded,
      color: AppColors.accent,
      showCount: false,
    ),
    StatItem(
      count: 338,
      prefix: "",
      suffix: "/4.0", // rendered as 3.38
      label: "Graduation CGPA",
      sublabel: "BS Software Engineering (UOG)",
      icon: Icons.school_rounded,
      color: AppColors.accentPurple,
    ),
  ];

  // Education Timeline
  static const List<EducationItem> education = [
    EducationItem(
      degree: "BS Software Engineering",
      institution: "University of Gujrat, Hafiz Hayat Campus",
      period: "2022 – 2026",
      gradeOrCgpa: "CGPA 3.38 / 4.00",
      description:
          "Specialized in Mobile Application Architecture, Object-Oriented Software Engineering, Database Systems, and Distributed Computing. Led the Hostel Mess Management System FYP.",
      icon: Icons.school_rounded,
      color: AppColors.primary,
    ),
    EducationItem(
      degree: "FSc Pre-Engineering",
      institution: "Gift College, Hafizabad",
      period: "2020 – 2022",
      gradeOrCgpa: "Pre-Engineering",
      description:
          "Built solid foundation in Mathematics, Physics, Analytical Reasoning, and Algorithmic Problem Solving.",
      icon: Icons.menu_book_rounded,
      color: AppColors.secondary,
    ),
    EducationItem(
      degree: "Matriculation (Science)",
      institution: "Govt High School #1, Hafizabad",
      period: "2018 – 2020",
      gradeOrCgpa: "Science",
      description:
          "Core coursework in Computer Science, Mathematics, and Physics with distinction.",
      icon: Icons.account_balance_rounded,
      color: AppColors.accent,
    ),
  ];

  // Work & Practical Experience
  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      role: "Flutter Developer Intern",
      company: "DevEx",
      period: "2025",
      duration: "3 Months",
      location: "Onsite / Hybrid",
      typeBadge: "Formal Internship",
      achievements: [
        "Built Flutter UI screens using custom widgets and responsive layouts; integrated Firebase Realtime Database for live data sync.",
        "Practiced Dart fundamentals and collaborated with the team on real-world Agile development tasks.",
        "Gained exposure to real-world sprint cycles, code reviews, and team-based Git workflows.",
      ],
      tags: ["Flutter", "Firebase", "Agile", "Team Collaboration"],
      accentColor: AppColors.primary,
      icon: Icons.work_rounded,
    ),
    ExperienceItem(
      role: "Final Year Project Developer",
      company: "Hostel Mess Management System (UOG)",
      period: "2025–2026",
      duration: "Academic Year",
      location: "University of Gujrat",
      typeBadge: "Project-Based",
      achievements: [
        "Acted as core Flutter developer on a 3-member team building a full-scale mobile system for a real institutional client (UOG Boys Hostel, 200+ end users).",
        "Owned end-to-end development: requirement gathering, UI design, Firebase backend integration, and testing.",
        "Coordinated with project supervisor (Dr. Mirza Ahsan Ullah) through regular review cycles — practiced professional reporting and documentation.",
      ],
      tags: [
        "Flutter",
        "Firebase Auth",
        "Realtime Database",
        "Requirement Analysis",
        "Team Coordination",
      ],
      accentColor: AppColors.secondary,
      icon: Icons.hotel_rounded,
    ),
    ExperienceItem(
      role: "Independent Flutter Developer",
      company: "Self-Directed App Builds",
      period: "2024–Present",
      duration: "Continuous",
      location: "Remote / Self-Directed",
      typeBadge: "Self-Driven",
      achievements: [
        "Designed, shipped and deployed live Flutter systems end-to-end — Phintech school LMS (web + Android, Supabase backend) and an Inventory Management System — alongside ChatFlow, Quiz App and this portfolio.",
        "Practiced state management (GetX), local persistence (Hive), and clean navigation architecture (go_router) outside of formal coursework.",
        "Demonstrates initiative, self-learning ability, and consistent hands-on practice beyond the classroom.",
      ],
      tags: ["Self-Learning", "GetX", "Hive", "go_router", "UI/UX"],
      accentColor: AppColors.accentPurple,
      icon: Icons.auto_awesome_rounded,
    ),
    ExperienceItem(
      role: "Flutter Development Certification Training",
      company: "Punjab Skill Development Initiative (PSDI)",
      period: "2024",
      duration: "Govt. Accredited",
      location: "Govt. of Punjab",
      typeBadge: "Govt. Training",
      achievements: [
        "Completed a structured, government-certified training program covering Flutter UI, state management, Firebase integration, and app deployment.",
        "Reinforces formal, verified skill-building alongside practical project work.",
      ],
      tags: ["Flutter UI", "State Management", "App Deployment", "Firebase"],
      accentColor: AppColors.accent,
      icon: Icons.verified_rounded,
    ),
  ];

  // Skills Categories
  static const List<SkillCategory> skillCategories = [
    SkillCategory(
      title: "Mobile Development",
      icon: Icons.phone_android_rounded,
      color: AppColors.primary,
      skills: [
        SkillItem(
          name: "Flutter",
          proficiency: 0.95,
          isCore: true,
          color: Color(0xFF02569B),
        ),
        SkillItem(
          name: "Dart",
          proficiency: 0.92,
          isCore: true,
          color: Color(0xFF0175C2),
        ),
        SkillItem(
          name: "GetX State Management",
          proficiency: 0.90,
          isCore: true,
          color: Color(0xFF8B5CF6),
        ),
        SkillItem(
          name: "Firebase Auth",
          proficiency: 0.88,
          isCore: true,
          color: Color(0xFFFFCA28),
        ),
        SkillItem(
          name: "Firebase Realtime DB",
          proficiency: 0.88,
          isCore: true,
          color: Color(0xFFFFA000),
        ),
        SkillItem(
          name: "Supabase (Postgres, Auth, RLS)",
          proficiency: 0.88,
          isCore: true,
          color: Color(0xFF3ECF8E),
        ),
        SkillItem(
          name: "REST APIs & JSON",
          proficiency: 0.85,
          isCore: false,
          color: AppColors.secondary,
        ),
        SkillItem(
          name: "Responsive UI/UX",
          proficiency: 0.90,
          isCore: true,
          color: AppColors.accent,
        ),
      ],
    ),
    SkillCategory(
      title: "Web & CS Fundamentals",
      icon: Icons.laptop_chromebook_rounded,
      color: AppColors.secondary,
      skills: [
        SkillItem(
          name: "OOP (Object-Oriented)",
          proficiency: 0.92,
          isCore: true,
          color: AppColors.primaryLight,
        ),
        SkillItem(
          name: "Data Structures & Algos",
          proficiency: 0.85,
          isCore: true,
          color: AppColors.secondary,
        ),
        SkillItem(
          name: "DBMS & SQL",
          proficiency: 0.82,
          color: AppColors.accent,
        ),
        SkillItem(
          name: "Operating Systems",
          proficiency: 0.80,
          color: AppColors.accentOrange,
        ),
        SkillItem(
          name: "HTML5 & CSS3",
          proficiency: 0.88,
          color: Color(0xFFE44D26),
        ),
        SkillItem(
          name: "JavaScript (ES6+)",
          proficiency: 0.80,
          color: Color(0xFFF7DF1E),
        ),
      ],
    ),
    SkillCategory(
      title: "Languages",
      icon: Icons.code_rounded,
      color: AppColors.accentPurple,
      skills: [
        SkillItem(
          name: "Dart",
          proficiency: 0.95,
          isCore: true,
          color: Color(0xFF0175C2),
        ),
        SkillItem(name: "C++", proficiency: 0.82, color: Color(0xFF00599C)),
        SkillItem(name: "Java", proficiency: 0.80, color: Color(0xFFED8B00)),
        SkillItem(name: "SQL", proficiency: 0.82, color: Color(0xFF336791)),
      ],
    ),
    SkillCategory(
      title: "Tools & Workflow",
      icon: Icons.construction_rounded,
      color: AppColors.accent,
      skills: [
        SkillItem(
          name: "Git & GitHub",
          proficiency: 0.90,
          color: Color(0xFFF05032),
        ),
        SkillItem(
          name: "VS Code & Android Studio",
          proficiency: 0.92,
          color: Color(0xFF007ACC),
        ),
        SkillItem(
          name: "Postman API Testing",
          proficiency: 0.85,
          color: Color(0xFFFF6C37),
        ),
        SkillItem(
          name: "MS Office Suite",
          proficiency: 0.90,
          color: Color(0xFFD83B01),
        ),
        SkillItem(
          name: "Chrome DevTools",
          proficiency: 0.85,
          color: AppColors.secondary,
        ),
      ],
    ),
  ];

  // Projects Showcase — live systems first
  static const List<ProjectItem> projects = [
    ProjectItem(
      id: "phintech",
      title: "Phintech — School Management System",
      subtitle:
          "Complete school LMS with Admin, Teacher & Student dashboards, live on web and Android.",
      category: "Full-Stack Flutter & Supabase",
      techStack: [
        "Flutter",
        "Dart",
        "GetX",
        "Supabase",
        "Postgres RLS",
        "Firebase Hosting",
      ],
      highlights: [
        "Built a complete school management system with three role-based dashboards — Admin, Teacher and Student — with secure accounts created only by the school admin.",
        "Admin manages classes, teacher assignment, student admissions, events & exams, a reports centre and an analytics overview.",
        "Fees module with class-wise fee structure, monthly bill generation, downloadable PDF bills, collection analytics and a defaulters report.",
        "Teachers mark attendance, assign homework and publish results; students track homework, timetable, attendance, results and fee bills.",
        "Animated, responsive UI — full multi-column web layout, compact mobile UI, dark mode, in-app notifications and a daily Hadith card. Auto-deploys on every push.",
      ],
      metrics: {
        "Dashboards": "3 Roles",
        "Status": "Live",
        "Platforms": "Web & Android",
        "Backend": "Supabase",
      },
      icon: Icons.school_rounded,
      accentColor: AppColors.secondary,
      liveUrl: "https://phintech-school-lms.web.app",
      githubUrl: "https://github.com/fahadRiaz008/phintech",
    ),
    ProjectItem(
      id: "inventory-management",
      title: "Inventory Management System",
      subtitle:
          "Aurora Glass stock & purchase-order system for small businesses, live on the web.",
      category: "Flutter Web Management System",
      techStack: ["Flutter", "Dart", "GetX", "Supabase-ready", "GitHub Pages"],
      highlights: [
        "Designed a detailed inventory system with its own signature \u201cAurora Glass\u201d animated identity — glass panels, aurora gradients and smooth micro-animations throughout.",
        "Product and stock management with an analytics dashboard showing stock value, low-stock alerts and movement insights.",
        "Purchase Orders pipeline (Ordered \u2192 On the way \u2192 Received) where stock increases automatically when an order is received.",
        "Runs in demo mode with seed data, with ready-to-run Supabase SQL and row-level security policies included in the repo.",
      ],
      metrics: {
        "Status": "Live",
        "Pipeline": "Purchase Orders",
        "Design": "Aurora Glass",
        "Platform": "Flutter Web",
      },
      icon: Icons.inventory_2_rounded,
      accentColor: AppColors.accent,
      liveUrl: "https://fahadriaz008.github.io/inventory-management-system/",
      githubUrl: "https://github.com/fahadRiaz008/inventory-management-system",
    ),
    ProjectItem(
      id: "hostel-mess",
      title: "Hostel Mess Management System",
      subtitle: "Final Year Project (FYP) — University of Gujrat",
      category: "Full-Stack Flutter & Firebase",
      techStack: [
        "Flutter",
        "Dart",
        "Firebase Auth",
        "Firebase Realtime DB",
        "GetX",
      ],
      highlights: [
        "Engineered cross-platform mobile system for a university hostel catering to 200+ students.",
        "Replaced manual paper roll-calls with QR/One-tap digital attendance, slashing roll-call time by 89% (from 45 mins to < 5 mins).",
        "Integrated real-time meal scheduling & booking, cutting daily food wastage by ~35%.",
        "Built automated billing calculations and role-based student/admin dashboards with sub-second data synchronization.",
      ],
      metrics: {
        "Time Saved": "89%",
        "Wastage Cut": "35%",
        "Active Users": "200+",
        "Sync Latency": "< 1 sec",
      },
      icon: Icons.hotel_rounded,
      accentColor: AppColors.primary,
      githubUrl: "https://github.com/fahadriaz008",
    ),
    ProjectItem(
      id: "chatflow",
      title: "ChatFlow — Real-Time Messenger",
      subtitle: "Instant 1-on-1 Messaging & Presence Application",
      category: "Mobile Application",
      techStack: [
        "Flutter",
        "Dart",
        "Firebase Auth",
        "Firebase Realtime DB",
        "GetX",
      ],
      highlights: [
        "Developed instant real-time chat application with millisecond delivery receipts and live online/last-seen presence indicators.",
        "Implemented robust Firebase Authentication with secure encrypted sessions and user profile synchronization.",
        "Built reactive, smooth chat UI with GetX state management, auto-scroll message stream, and media preview capabilities.",
      ],
      metrics: {
        "Delivery": "Instant",
        "State Mgmt": "GetX",
        "Architecture": "Clean MVVM",
        "Sync": "Live 60fps",
      },
      icon: Icons.forum_rounded,
      accentColor: AppColors.secondary,
      githubUrl: "https://github.com/fahadriaz008",
    ),
    ProjectItem(
      id: "quiz-app",
      title: "Flutter Quiz Challenge App",
      subtitle:
          "Interactive Multi-Category Quiz with Local Offline Persistence",
      category: "Mobile Application",
      techStack: [
        "Flutter",
        "Dart",
        "Hive DB",
        "State Management",
        "Animations",
      ],
      highlights: [
        "Created an engaging multi-category quiz app featuring dynamic countdown timers, score calculation, and progress bars.",
        "Integrated Hive fast NoSQL local storage to persist quiz history, user high scores, and offline stats.",
        "Engineered rich micro-animations with instant visual feedback on correct/incorrect choices and completion confetti.",
      ],
      metrics: {
        "Storage": "Offline Hive",
        "Categories": "10+",
        "Performance": "60 FPS",
        "Feedback": "Instant",
      },
      icon: Icons.quiz_rounded,
      accentColor: AppColors.accentOrange,
      githubUrl: "https://github.com/fahadriaz008",
    ),
    ProjectItem(
      id: "portfolio-app",
      title: "Personal Portfolio Application",
      subtitle: "Modern Cross-Platform Developer Portfolio Showcase",
      category: "Web & Mobile App",
      techStack: ["Flutter", "Dart", "go_router", "GetX", "Google Fonts"],
      highlights: [
        "Crafted high-fidelity Flutter web & mobile portfolio with custom dark/light theming and reusable component architecture.",
        "Configured declarative deep linking with go_router and smooth scroll-to-section controller mechanics.",
        "Achieved responsive fluid design across mobile, tablet, and ultra-wide desktop viewports.",
      ],
      metrics: {
        "Platforms": "Web & Mobile",
        "Theme": "Dark & Light",
        "Routing": "go_router",
        "Grade": "A+ UI/UX",
      },
      icon: Icons.devices_rounded,
      accentColor: AppColors.accentPurple,
      liveUrl: "https://fahadriaz008.github.io/fahad-portfolio/",
      githubUrl: "https://github.com/fahadRiaz008/fahad-portfolio",
    ),
    ProjectItem(
      id: "ecommerce-web",
      title: "Responsive E-Commerce Platform",
      subtitle: "5-Page Dynamic Web Storefront with Cart & Checkout",
      category: "Frontend Web Application",
      techStack: ["HTML5", "CSS3", "JavaScript (ES6)", "Responsive Design"],
      highlights: [
        "Constructed a 5-page responsive e-commerce web application featuring product catalog, detailed item view, cart, and checkout.",
        "Created dynamic client-side cart manipulation, promo discount calculations, and form validation using vanilla JavaScript.",
        "Verified pixel-perfect responsiveness across 4 standard screen breakpoints with CSS Grid & Flexbox.",
      ],
      metrics: {
        "Pages": "5 Pages",
        "Breakpoints": "4 Sizes",
        "Validation": "Client-side",
        "Dependencies": "0 (Vanilla)",
      },
      icon: Icons.shopping_cart_rounded,
      accentColor: AppColors.accentPink,
      githubUrl: "https://github.com/fahadriaz008",
    ),
  ];

  // Certification Details
  static const CertificationItem psdiCertification = CertificationItem(
    title: "Flutter Development Certificate",
    issuer: "Punjab Skill Development Initiative (PSDI)",
    year: "2024",
    description:
        "Government-accredited intensive certification program covering advanced Flutter architecture, state management patterns (GetX / Provider), Firebase cloud integration, REST API consumption, asynchronous programming, and mobile app store deployment best practices.",
    topics: [
      "Flutter UI Architecture & Custom Widgets",
      "GetX State Management & Dependency Injection",
      "Firebase Auth & Realtime Database Integration",
      "RESTful API Integration & JSON Serialization",
      "Cross-Platform Responsive Mobile & Web Layouts",
      "App Deployment & Performance Profiling",
    ],
    icon: Icons.verified_rounded,
    color: AppColors.accent,
  );
}
