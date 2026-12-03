import 'package:material_ui/material_ui.dart';
import 'package:myportfolio/constants/portfolio_data.dart';
import 'package:myportfolio/models/project.dart';
import 'package:myportfolio/models/skill.dart';
import 'package:myportfolio/models/timeline_entry.dart';

/// English content of the portfolio.
class EnPortfolioData implements PortfolioData {
  const EnPortfolioData();

  /// Professional journey: internship and side projects.
  @override
  List<TimelineEntry> get professionalTimeline {
    return [
      const TimelineEntry(
        title: 'Full Stack Developer',
        organization: 'APEXNova Labs',
        location: 'Antananarivo, Madagascar',
        period: 'Since 2023',
        badge: 'Side project',
        status: TimelineStatus.ongoing,
        icon: Icons.rocket_launch_outlined,
        summary:
            'Side project run alongside my studies, outside any salaried role: building ERP and CRM platforms, and other platforms. '
            'Digitalising and centralising company management (invoicing, task planning) '
            'and improving customer relationship tracking through intuitive, high-performance interfaces. '
            '\n I also care a lot about building utility apps and contributing to open source.',
        highlights: [
          'Prospectius: full CRM platform for managing prospects and customers',
          'Planificator: custom software for organising intervention schedules and tracking invoicing in the hygiene and sanitation sector.',
          'Segma: image segmentation software using Meta\'s SAM model',
          'Active contributions to the team\'s open source projects',
          'Advanced configuration and tuning of Linux servers',
        ],
        technologies: ['Flutter', 'Linux', 'SAM', 'Python'],
        relatedProjects: ['Prospectius', 'Planificator', 'segma'],
      ),
      const TimelineEntry(
        title: 'Back-End Developer',
        organization: 'SFI Ankorondrano',
        location: 'Ankorondrano, Antananarivo',
        period: '2024',
        duration: '3 months',
        badge: 'Internship',
        status: TimelineStatus.completed,
        icon: Icons.business_center_outlined,
        summary:
            'Internship building a complete monitoring and data collection system for Fortinet logs. '
            'Setting up the Elasticsearch infrastructure, developing NodeJS/Express servers, '
            'and advanced configuration for processing Fortinet data with an asynchronous architecture.',
        highlights: [
          'elasticsearch-config: Elasticsearch configuration and tuning',
          'sfiDashMonitoring: React dashboard connected to Elasticsearch to visualise network traffic in real time',
          'elasticsearch-nodejs-server: server giving access to Fortinet log data with Elasticsearch',
          'Filebeat and Kibana integration for end-to-end monitoring',
          'Elasticsearch and Grafana setup to visualise the data received by Elasticsearch',
          'Robust REST API with JWT authentication',
          'socket.io architecture for real-time communication',
          'Performance tuning of data collection',
        ],
        technologies: [
          'Elasticsearch',
          'Kibana',
          'Filebeat',
          'Grafana',
          'Node.js',
          'Express',
          'React',
          'JWT',
          'Socket.IO',
          'Fortinet',
        ],
        relatedProjects: [
          'sfiDashMonitoring',
          'elasticsearch-nodejs-server',
          'elasticsearch-config'
        ],
      ),
      const TimelineEntry(
        title: 'Full Stack Developer',
        organization: 'University projects and side projects',
        location: 'Madagascar',
        period: '2021 - 2026',
        badge: 'Projects',
        status: TimelineStatus.completed,
        icon: Icons.storage_outlined,
        summary:
            'Building complete full stack solutions including mobile apps, '
            'desktop apps, APIs and databases. '
            'Designing and implementing robust architectures with modern technologies.',
        highlights: [
          'Levelmind: Flutter mobile e-learning app.',
          'myportfolio: portfolio built with Flutter and integrated with the GitHub API.',
          'magicmirror: smart mirror suggesting outfits from the user profile and the weather.'
              'mloutfitSuggestion: outfit recommendation engine based on a Random Forest model and a RAG pipeline.',
          'orientIA: virtual assistant platform for educational guidance.'
              'mAIntenanceAssistance: intelligent maintenance and assistance platform',
          'Contribution to several open source projects on GitHub',
          'Taking part in advanced algorithmics and machine learning labs',
          'All the projects I contributed to are available on my GitHub',
        ],
        technologies: ['Flutter', 'Python', 'RAG', 'ML', 'Ontology'],
        relatedProjects: [
          'Levelmind',
          'myportfolio',
          'MagicMirror',
          'mloutfitsuggestion'
        ],
      ),
    ];
  }

  /// Academic journey.
  @override
  List<TimelineEntry> get academicTimeline {
    return [
      const TimelineEntry(
        title: 'Master 2 in Computer Science and Telecommunications',
        organization: 'ISPM',
        location: 'Antananarivo, Madagascar',
        period: '2024 - Ongoing',
        badge: 'Master',
        status: TimelineStatus.ongoing,
        icon: Icons.school_outlined,
        summary:
            'Degree in Computer Science and Telecommunications in progress at the Higher Polytechnic Institute of Madagascar.',
        highlights: [
          'Master 2 degree in Computer Science and Telecommunications (in progress)',
          'Specialisation in software architecture, systems security, Machine Learning and Ontology',
          'ESIIA track (Electronics, Computer Systems and Artificial Intelligence)',
        ],
      ),
      const TimelineEntry(
          title: 'Master 1 in Computer Science and Telecommunications',
          organization: 'ISPM',
          location: 'Antananarivo, Madagascar',
          period: '2023 - 2024',
          badge: 'Master',
          status: TimelineStatus.completed,
          icon: Icons.school_outlined,
          summary:
              'Deeper study of software development, networks and cybersecurity. '
              'Relational database management, introduction to Machine Learning and systems tuning.',
          highlights: [
            'ESIIA track (Electronics, Computer Systems and Artificial Intelligence)',
          ]),
      const TimelineEntry(
        title: 'Bachelor\'s in Computer Science and Telecommunications',
        organization: 'ISPM',
        location: 'Antananarivo, Madagascar',
        period: '2020 - 2023',
        badge: 'Bachelor',
        status: TimelineStatus.obtained,
        icon: Icons.workspace_premium_outlined,
        summary:
            'Training in web development, OOP, algorithms and relational databases such as MySQL.',
        highlights: [
          'ESIIA track (Electronics, Computer Systems and Artificial Intelligence)',
        ],
        thesisTitle:
            'BANDWIDTH MONITORING PLATFORM AND FORTIGATE LOG PROCESSING SERVER',
        relatedProjects: ['sfiDashMonitoring', 'elasticsearch-config'],
      ),
      const TimelineEntry(
        title: 'Self-taught technical learning',
        organization: 'Autodidact · hands-on projects',
        location: 'Online',
        period: '2021 - Present',
        badge: 'Self-taught',
        status: TimelineStatus.continuous,
        icon: Icons.menu_book_outlined,
        summary:
            'Self-taught learning of app development (Flutter), Python, '
            'Elasticsearch, Kibana and Grafana, Linux administration and API '
            'development with Node.js and Express.js, with a small cybersecurity foundation.',
        technologies: [
          'Flutter',
          'Python',
          'Elasticsearch',
          'Kibana',
          'Grafana',
          'Linux',
          'Node.js',
          'Express.js',
          'Cybersecurity (basics)',
        ],
        relatedProjects: [
          'Levelmind',
          'elasticsearch-config',
          'elasticsearch-nodejs-server',
          'mlOutfitSuggestion',
        ],
      ),
    ];
  }

  @override
  List<Project> get projects {
    return [
      Project(
        name: 'MagicMirror',
        category: ProjectCategory.mobile,
        description:
            'Modular smart mirror: real-time camera, weather, calendar and AI outfit suggestions based on body shape and the context of the day',
        language: 'Dart',
        stars: 0,
        url: 'https://github.com/josoavj/magicmirror',
        tagline:
            'Smart mirror suggesting outfits from the weather, the calendar and body shape',
        status: 'In maintenance (v1.1.0)',
        problem:
            'Help people choose an outfit every morning while taking the weather, the day\'s schedule, body shape and wardrobe into account.',
        solution:
            'A connected, intelligent mirror: full-screen camera rendering, live weather and calendar, and outfit suggestions from a hybrid ranking (heuristics, ML and LLM).',
        architecture:
            'Feature-first layered architecture inspired by Clean Architecture: each feature is split into domain (entities, business services), data (models, technical services) and presentation (providers, widgets, screens). State managed with Riverpod (providers kept out of widgets, FutureProvider and AsyncNotifier) and a shared glassmorphism design system.',
        challenges: [
          const ProjectChallenge(
            challenge: 'Respecting user privacy',
            solution:
                'Body-shape detection processed locally with Google ML Kit, strict Supabase RLS policies and encrypted local storage.',
          ),
          const ProjectChallenge(
            challenge: 'Producing relevant suggestions',
            solution:
                'Hybrid ranking combining heuristics, an ML model (LightGBM) and an LLM, fed by weather, calendar and profile.',
          ),
          const ProjectChallenge(
            challenge: 'Keeping the codebase testable',
            solution:
                'Feature-first architecture with isolated Riverpod providers, covered by more than 20 unit and widget tests.',
          ),
        ],
        results: [
          const ProjectMetric(label: 'Tests', value: '20+'),
          const ProjectMetric(label: 'Platforms', value: 'Android, iOS'),
        ],
        roadmap: [
          'Adding a wardrobe for better outfit suggestions based on user data',
          'Integrating the mlOutfitSuggestion model into the app'
        ],
        stackByLayer: {
          'Application': ['Flutter', 'Dart', 'Riverpod'],
          'Data & cloud': ['Supabase'],
          'AI': ['Google ML Kit', 'LightGBM'],
          'Services': ['OpenWeatherMap', 'Flutter TTS'],
        },
        relatedProjects: ['mlOutfitSuggestion'],
        pageUrl: 'https://github.com/josoavj/magicmirror/releases',
        technologies: [
          'Flutter',
          'Dart',
          'Riverpod',
          'Supabase',
          'Google ML Kit',
          'OpenWeatherMap',
          'LightGBM',
          'Flutter TTS',
        ],
        features: [
          'Real-time camera mirror with zoom and exposure controls',
          'Supabase cloud calendar with full CRUD',
          'Real-time weather and geolocation (OpenWeatherMap)',
          'User profile synced to the cloud',
          'AI body-shape detection (Google ML Kit)',
          'Outfit suggestions: hybrid heuristic + ML + LLM ranking',
          'Security: strict Supabase RLS and encrypted local storage',
        ],
        detailedDescription:
            'Magic Mirror is a modular smart mirror built with Flutter. It combines full-screen camera rendering, weather and the day\'s schedule to suggest outfits suited to the user\'s body shape and wardrobe. The app follows a strict feature-first architecture with Riverpod, syncs profile and calendar through Supabase, and processes pose detection locally with Google ML Kit. It runs on Android, iOS and macOS (partial support on Linux and Windows) and ships with a suite of more than 20 unit and widget tests. The project is currently in maintenance.',
      ),
      Project(
        name: 'segma',
        category: ProjectCategory.desktop,
        description:
            'Image segmentation software using Meta SAM 3 and an intuitive interface',
        language: 'Dart',
        stars: 6,
        url: 'https://github.com/josoavj/segma',
        pageUrl: 'https://josoavj.github.io/segma/',
        technologies: [
          'Flutter 3.6+',
          'Riverpod',
          'FastAPI (Python)',
          'PyTorch (SAM 3)',
          'CUDA (NVIDIA GPU)',
          'Docker'
        ],
        features: [
          'Interactive click-based segmentation (include/exclude)',
          'Text-prompt segmentation',
          'Batch processing of whole folders',
          'NDJSON streaming for real progress tracking',
          'Smart file-system exploration',
          'History management with confidence filters',
        ],
        detailedDescription:
            'SEGMA is an industrial computer vision solution combining the power of Meta SAM 3 with the flexibility of Flutter. Built for speed, it natively supports GPU acceleration through CUDA. The software offers a complete workflow from smart folder exploration to automated batch processing, all driven by an asynchronous FastAPI backend.',
      ),
      Project(
        name: 'Planificator',
        category: ProjectCategory.desktop,
        description:
            'Desktop app for organising and managing intervention schedules, with invoicing follow-up.',
        language: 'Dart',
        stars: 4,
        url: 'https://github.com/josoavj/PlanificatorFinal',
        pageUrl: 'https://josoavj.github.io/PlanificatorFinal',
        technologies: ['Flutter', 'Dart', 'Provider', 'SQL', 'Material Design'],
        features: [
          'Cross-platform Flutter interface (Windows, Linux, macOS)',
          'Full contract and customer management with a complete lifecycle',
          'Full task and schedule management',
          'Invoice and payment tracking tied to each visit'
              'Built-in SQL database',
          'Optimised CRUD operations',
          'Notification system for upcoming tasks',
          'Modern, responsive Material design',
        ],
        detailedDescription:
            'Planificator is an ERP-oriented desktop app built with Flutter. Aimed mainly at companies in the hygiene and sanitation sector, it offers a complete, modern solution with an intuitive Material Design interface.',
      ),
      Project(
        name: 'sfiDashMonitoring',
        category: ProjectCategory.web,
        description:
            'Network traffic monitoring platform to visualise and track Fortigate data from Elasticsearch',
        language: 'JavaScript',
        stars: 6,
        url: 'https://github.com/josoavj/sfiDashMonitoring',
        tagline:
            'Fortigate data monitoring platform backed by Elasticsearch',
        status: 'Production ready',
        origin: 'SFI Ankorondrano internship · Bachelor thesis',
        problem:
            'Track in real time the bandwidth and logs of a Fortigate firewall from the data stored in Elasticsearch.',
        solution:
            'A React dashboard backed by a Node.js/Express server that queries Elasticsearch and pushes real-time updates through Socket.io, with hardened authentication.',
        architecture:
            'React 19 frontend (Vite, Material-UI), Node.js + Express 5 backend, data in Elasticsearch 8 and real time through Socket.io. Two launch modes: LOCAL (development, reachable on localhost) and DEPLOYED (headless Ubuntu server, reachable from the network).',
        challenges: [
          const ProjectChallenge(
            challenge: 'Securing authentication',
            solution:
                '15-minute JWT access token, refresh token in an HttpOnly cookie with rotation and hashed storage, strict CORS, Helmet headers, rate limiting (5 attempts per 15 minutes on authentication) and CSRF protection.',
          ),
          const ProjectChallenge(
            challenge: 'Keeping the service observable',
            solution:
                'Prometheus-format /metrics endpoint: request count, latency per endpoint, in-flight requests, heap memory and uptime.',
          ),
          const ProjectChallenge(
            challenge: 'Making the authentication code reliable',
            solution:
                'Vitest and React Testing Library tests covering JWT, password hashing, expiry and token rotation.',
          ),
        ],
        results: [
          const ProjectMetric(label: 'npm vulnerabilities', value: '0'),
        ],
        stackByLayer: {
          'Frontend': ['React 19', 'Vite', 'Material-UI'],
          'Backend': ['Node.js', 'Express 5', 'Socket.io', 'JWT'],
          'Data': ['Elasticsearch 8'],
          'Quality & operations': [
            'Vitest',
            'React Testing Library',
            'ESLint'
          ],
        },
        relatedProjects: [
          'elasticsearch-nodejs-server',
          'elasticsearch-config'
        ],
        technologies: [
          'React 19',
          'Vite',
          'Node.js',
          'Express',
          'Elasticsearch 8.x',
          'Socket.io',
          'JWT (HttpOnly)',
        ],
        features: [
          'Real-time dashboard over WebSockets',
          'Direct monitoring of Fortigate data',
          'High-bandwidth alerting',
          'Hardened security: refresh token rotation and HttpOnly cookies',
          'Observability with a range of metrics',
          'Docker and Nginx deployment support',
        ],
        detailedDescription:
            'sfiDashMonitoring is a complete network monitoring solution designed to turn raw Elasticsearch logs into actionable visualisations. Built with a strong focus on security (XSS/CSRF protection, token rotation) and observability, the platform gives real-time visibility into Fortigate network flows. It includes rigorous unit and security tests through Vitest.',
      ),
      Project(
        name: 'Levelmind',
        category: ProjectCategory.mobile,
        description:
            'Innovative mobile e-learning app built to centralise learning resources and make academic communication easier',
        language: 'Dart',
        stars: 19,
        url: 'https://github.com/josoavj/lvlmindapp',
        tagline:
            'Mobile e-learning app for schools and universities',
        status: 'Beta (v1.0.0-beta.1)',
        problem:
            'Centralise learning resources, timetables and communication between students and teachers in a single mobile app that stays smooth, secure and able to grow.',
        solution:
            'A Flutter app with local authentication, profile management, course sharing organised by subject, a timetable with notifications and built-in Hive storage.',
        architecture:
            'Three layers: presentation (pages and widgets), business (providers and services: UserNotifier, ThemeNotifier, EnhancedAuthService) and data (LocalDbService, Hive database, UserProfile model). Patterns used: MVVM with Provider, service locator (singleton), observer and repository.',
        challenges: [
          const ProjectChallenge(
            challenge: 'Authentication and session without a server',
            solution:
                'Sign-up and sign-in with a hashed password (SHA-256), session kept in a Hive box and restored automatically on launch, data cleared on sign-out.',
          ),
          const ProjectChallenge(
            challenge: 'Keeping the code scalable',
            solution:
                'Three-layer separation, with LocalDbService acting as repository so data access stays isolated from the rest of the app.',
          ),
        ],
        results: [
          const ProjectMetric(label: 'Version', value: 'v1.0.0-beta.1'),
        ],
        roadmap: [
          'Announcements and news',
          'Messaging between users',
          'Academic progress tracking',
          'Rating system',
          'Push notifications',
        ],
        stackByLayer: {
          'Application': ['Flutter', 'Dart', 'Provider'],
          'Data': ['Hive'],
          'Security': ['SHA-256'],
        },
        pageUrl: 'https://github.com/josoavj/lvlmindapp/releases',
        technologies: [
          'Flutter',
          'Dart',
          'Provider (MVVM)',
          'Hive (NoSQL)',
          'SHA256 Security',
        ],
        features: [
          'Secure authentication (SHA-256 and session recovery)',
          'Profile management with automatic persistence',
          'Sharing and browsing of courses organised by subject',
          'Timetable display',
          'Ultra-fast local Hive database',
          'Scalable architecture (singleton, repository, observer)',
        ],
        detailedDescription:
            'LevelMind is a complete digital ecosystem for students and teachers. Currently in BETA, the app offers a smooth and secure mobile experience. It relies on a rigorous MVVM architecture and uses Hive to guarantee fast data access, even offline. The project places a strong emphasis on extensibility to add messaging and academic tracking soon.',
      ),
      Project(
        name: 'mlOutfitSuggestion',
        category: ProjectCategory.backend,
        description:
            'Outfit recommendation API for MagicMirror: hybrid engine (OWL ontology, ChromaDB RAG, Random Forest) based on profile, weather and calendar',
        language: 'Python',
        stars: 0,
        url: 'https://github.com/josoavj/mlOutfitSuggestion',
        tagline:
            'MagicMirror outfit recommendation engine, exposed as an API',
        problem:
            'Suggest coherent outfits from the wardrobe, the profile (gender, age, height, body shape, preferences), the weather and the day\'s schedule.',
        solution:
            'A FastAPI API chaining four steps: hard filters, semantic validation (ChromaDB RAG and OWL ontology), Random Forest scoring, then MMR diversity.',
        architecture:
            'Four-step pipeline behind a FastAPI API: (1) hard filters (warmth, formality, gender), (2) semantic validation through ChromaDB RAG and OWL ontology, (3) scoring by a Random Forest model, (4) MMR diversity to avoid repeats. JSON or SQLite storage, a web test interface and a metrics dashboard.',
        challenges: [
          const ProjectChallenge(
            challenge: 'Guaranteeing coherent outfits',
            solution:
                'OWL ontology for colour harmony and formality, combined with semantic validation through RAG.',
          ),
          const ProjectChallenge(
            challenge: 'Avoiding repetitive suggestions',
            solution: 'MMR diversity applied to the highest-scoring outfits.',
          ),
          const ProjectChallenge(
            challenge: 'Improving the model over time',
            solution:
                'Feedback collection and retraining on real data.',
          ),
          const ProjectChallenge(
            challenge: 'Protecting the API',
            solution:
                'X-API-Key header, path traversal protection and upload size limit.',
          ),
        ],
        results: [
          const ProjectMetric(label: 'Pipeline steps', value: '4'),
        ],
        stackByLayer: {
          'API': ['Python', 'FastAPI'],
          'AI': ['scikit-learn (Random Forest)', 'ChromaDB', 'Owlready2 (OWL)'],
          'Data': ['JSON', 'SQLite'],
          'Quality & operations': ['Pytest', 'Docker', 'GitHub Actions'],
        },
        relatedProjects: ['MagicMirror'],
        technologies: [
          'Python',
          'FastAPI',
          'scikit-learn',
          'ChromaDB',
          'Owlready2 (OWL)',
          'SQLite',
          'Docker',
          'GitHub Actions',
        ],
        features: [
          'Four-step pipeline: filters, RAG semantic validation, ML scoring, MMR diversity',
          'OWL ontology for colour harmony and formality',
          'Face identification to load the user profile',
          'Real context: OpenWeather weather and the day\'s schedule',
          'Feedback collection and retraining on real data',
          'Secured API: X-API-Key, path traversal protection, upload limit',
          'JSON or SQLite storage (WAL) and CI with Pytest',
          'Web test interface and metrics dashboard',
        ],
        detailedDescription:
            'mlOutfitSuggestion is the outfit recommendation engine behind MagicMirror, exposed through a FastAPI API. A four-step pipeline turns the user\'s wardrobe into coherent outfits: hard filters (warmth, formality, gender), semantic validation through ChromaDB RAG and OWL ontology, Random Forest scoring, then MMR diversity to avoid repeats. The system accounts for gender, age, height, body shape, clothing preferences, the weather and the day\'s schedule, and can identify the user through the camera. It includes feedback collection to retrain the model on real data, a protected API and automated CI.',
      ),
      Project(
        name: 'elasticsearch-nodejs-server',
        category: ProjectCategory.backend,
        description:
            'Node.js/Express server and React client to filter, search and explore syslog (Fortinet) logs with Elasticsearch',
        language: 'JavaScript',
        stars: 15,
        url: 'https://github.com/josoavj/elasticsearch-nodejs-server',
        technologies: [
          'Node.js',
          'Express',
          'Elasticsearch',
          'React',
          'WebSockets',
          'JWT',
          'Docker',
          'Dotenv-vault'
        ],
        features: [
          'Syslog Explorer: advanced search interface',
          'Robust REST API with offset and cursor pagination',
          'Real-time streaming over WebSockets',
          'Security: JWT protection and Dotenv-vault',
          'Performance: circuit breaker (ES Guard) and rate limiting',
          'Normalised Syslog/Raw output',
          'Full index and mapping management',
        ],
        detailedDescription:
            'elasticsearch-nodejs-server is a sophisticated interface layer for the Elastic Stack. It provides a robust backend able to process large volumes of syslog logs while keeping the server stable through circuit-breaker mechanisms. The project includes a modern React client for intuitive data exploration and secure environment variable management.',
      ),
      Project(
        name: 'myportfolio',
        category: ProjectCategory.mobile,
        description: 'Cross-platform portfolio built with Flutter',
        language: 'Dart',
        stars: 9,
        url: 'https://github.com/josoavj/myportfolio',
        pageUrl: 'https://github.com/josoavj/myportfolio/releases',
        technologies: [
          'Flutter',
          'Dart',
          'Riverpod',
          'GitHub API',
          'Responsive Design'
        ],
        features: [
          'Cross-platform interface (iOS, Android, Web, Linux)',
          'Real-time integration with the GitHub API',
          'Dynamic display of projects and contributions',
          'Live GitHub statistics',
          'Responsive, modern design',
          'Cache service for performance',
        ],
        detailedDescription:
            'Cross-platform personal portfolio built with Flutter that dynamically displays projects and GitHub statistics. It uses the GitHub API to fetch data in real time, offering a modern and interactive presentation of my work.',
      ),
      Project(
        name: 'Prospectius',
        category: ProjectCategory.desktop,
        description:
            'Complete CRM platform for managing prospects and customers',
        language: 'Dart',
        stars: 7,
        url: 'https://github.com/josoavj/ProspectiusFinal',
        pageUrl: 'https://josoavj.github.io/ProspectiusFinal',
        problem:
            'A company\'s prospecting work is often kept in scattered tools or notes, sometimes spread across several folders. Tracking each prospect is also costly in resources and time. Prospect management therefore needs to be digitalised in a platform that centralises prospect tracking and their lifecycle.',
        solution:
            'A platform using a local database, complete for managing and tracking prospects',
        technologies: [
          'Flutter',
          'Dart',
          'MySQL',
          'Provider',
        ],
        features: [
          'Full management of prospects and new customers',
          'Tracking system and pipelines for the prospect lifecycle',
          'Detailed analytics and reports',
          'Real-time notifications',
          'Advanced search and filtering',
        ],
        detailedDescription:
            'Prospectius is a professional CRM platform built with Flutter for complete prospect and customer management. It uses a SQL database for real-time data storage. The platform offers tracking, analytics and sales pipeline management behind an intuitive cross-platform interface.',
      ),
      Project(
        name: 'elasticsearch-config',
        category: ProjectCategory.tools,
        description:
            'Elastic Stack configuration and tuning (ELK 8.14+) for Ubuntu servers',
        language: 'Markdown',
        stars: 5,
        url: 'https://github.com/josoavj/elasticsearch-config',
        technologies: [
          'Elasticsearch 8.14+',
          'Kibana',
          'Filebeat',
          'Ubuntu Server',
          'Linux',
          'ELK Stack'
        ],
        features: [
          'Step-by-step ELK Stack installation',
          'Optimised multi-node configuration',
          'Elastic Basic licence management',
          'Full Kibana and Filebeat integration',
          'Tuning for Ubuntu Server',
          'Detailed technical documentation',
        ],
        detailedDescription:
            'elasticsearch-config is a practical guide and configuration base for deploying the Elastic Stack in Linux environments. It covers installation, basic hardening and performance tuning for versions 8.14+, with configurations specific to multi-node architectures.',
      ),
    ];
  }

  @override
  Map<String, List<Skill>> get skillsByCategory {
    return {
      'Languages': const [
        Skill(name: 'Dart', color: Colors.blue),
        Skill(name: 'JavaScript', color: Colors.yellow),
        Skill(name: 'Python', color: Colors.yellow),
      ],
      'Frameworks': const [
        Skill(name: 'Flutter', color: Colors.blue),
        Skill(name: 'Node.js', color: Colors.green),
        Skill(name: 'Express.js', color: Colors.grey),
        Skill(name: 'React', color: Colors.cyan),
      ],
      'Databases': const [
        Skill(name: 'MySQL', color: Colors.blue),
        Skill(name: 'Elasticsearch', color: Colors.teal),
        Skill(name: 'Hive', color: Colors.green),
      ],
      'DevOps & Tools': const [
        Skill(name: 'Linux', color: Colors.orange),
        Skill(name: 'Git', color: Colors.orange),
        Skill(name: 'Nginx', color: Colors.green),
        Skill(name: 'Bash', color: Colors.grey),
        Skill(name: 'VS Code', color: Colors.blue),
        Skill(name: 'Android Studio', color: Colors.green),
        Skill(name: 'PyCharm', color: Colors.blue),
        Skill(name: 'WebStorm', color: Colors.blue),
      ],
      'Security & Networking': const [
        Skill(name: 'Cybersecurity', color: Colors.red),
        Skill(name: 'Networking', color: Colors.indigo),
        Skill(name: 'Kali Linux', color: Colors.red),
        Skill(name: 'Firewall Config', color: Colors.red),
      ],
    };
  }
}
