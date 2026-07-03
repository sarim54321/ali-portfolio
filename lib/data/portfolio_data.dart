import '../models/project_model.dart';

/// Default/seed projects, sourced from the original portfolio PDF.
/// These load on first run; after that, anything added/edited/removed
/// in the Admin screen is what persists (see ProjectController).
List<ProjectModel> seedProjects() => [
      ProjectModel(
        id: 'lms-app',
        name: 'Accurate Education System',
        title: 'Learning Management System (LMS)',
        shortDescription:
            'A full-featured LMS with real-time admin–user interaction, '
            'slot booking, and payment workflows.',
        fullDescription:
            'A full-featured Learning Management System mobile app built for '
            'both students and admins. Students can register, browse and '
            'book class slots, chat with admins in real time, and request '
            'refunds. Admins get a full dashboard to manage slots, classes, '
            'users, revenue, and push notifications — all backed by '
            'Firebase Firestore for live data sync.',
        techStack: const [
          'Flutter',
          'Dart',
          'Firebase',
          'Firestore',
          'GetX',
          'REST APIs',
          'FCM',
        ],
        backend: 'Firebase (Firestore, Authentication, Cloud Messaging)',
        workType: 'Independent Developer · User + Admin App',
        category: 'Mobile App',
        completionTime: '~10 weeks',
        year: '2026',
        status: ProjectStatus.live,
        futurePlans: 'Adding richer push-notification coverage across booking, '
            'payment, and chat events, plus analytics for admin revenue '
            'tracking and automated slot-expiry handling.',
        keyFeatures: const [
          'User & Admin dashboards with role-based access',
          'Real-time user–admin chat (Firebase Firestore)',
          'Slot booking with automatic expiry system',
          'Refund request & approval workflow',
          'Revenue tracking with monthly breakdown',
          'Firebase Auth + push notifications',
        ],
        images: [
          ProjectImage(
              assetPath: 'assets/images/lms/lms1.jpeg', label: 'Login Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms2.jpeg',
              label: 'User Dashboard Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms3.jpeg',
              label: 'User Drawer Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms4.jpeg',
              label: 'User Booking Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms5.jpeg',
              label: 'Available Slot Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms6.jpeg',
              label: 'User Chat Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms7.jpeg',
              label: 'Admin Dashboard Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms8.jpeg',
              label: 'Admin Slot Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms9.jpeg',
              label: 'Class Creation Screen'),
          ProjectImage(
              assetPath: 'assets/images/lms/lms10.jpeg',
              label: 'Enrolled User Screen'),
        ],
        version: 'v0.9.0',
      ),
      ProjectModel(
        id: 'majestic-time',
        name: 'Majestic Time — Watch Store',
        title: 'eCommerce Web & Android Application',
        shortDescription:
            'A full-featured Flutter eCommerce platform with a responsive '
            'Web + Android storefront and a complete admin panel.',
        fullDescription:
            'A complete eCommerce experience for a watch store, with one '
            'Flutter codebase shipping to both Web and Android. Customers '
            'browse, filter, and sort products, manage a cart and wishlist, '
            'and check out with Cash on Delivery. A separate admin panel '
            'handles products, categories, and order management, with '
            'product images hosted on Cloudinary.',
        techStack: const [
          'Flutter',
          'Dart',
          'Firebase',
          'Firestore',
          'REST APIs',
          'Cloudinary',
        ],
        backend: 'Firebase (Firestore) + Cloudinary for image storage',
        workType: 'Independent Developer · Storefront + Admin Panel',
        category: 'Web + Mobile App',
        completionTime: '~8 weeks',
        year: '2026',
        status: ProjectStatus.live,
        liveUrl: 'https://www.majestictime.shop/',
        futurePlans:
            'Adding online payment gateways beyond Cash on Delivery, order '
            'status notifications, and a customer reviews/ratings system.',
        keyFeatures: const [
          'Responsive UI — Web & Android',
          'Product listing with categories & filters',
          'Add to cart, wishlist, buy now',
          'Admin panel: products, categories, orders',
          'Order tracking & management',
          'Firebase backend + Cloudinary images',
        ],
        images: [
          ProjectImage(
              assetPath: 'assets/images/majestic-time/majestic1.jpeg',
              label: 'Splash Screen'),
          ProjectImage(
              assetPath: 'assets/images/majestic-time/majestic2.jpeg',
              label: 'HOME SCREEN... Product Listing with Filters & Sort'),
          ProjectImage(
              assetPath: 'assets/images/majestic-time/majestic3.jpeg',
              label: 'Admin Panel'),
          ProjectImage(
              assetPath: 'assets/images/majestic-time/majestic4.jpeg',
              label: 'Buying Products'),
          ProjectImage(
              assetPath: 'assets/images/majestic-time/majestic5.jpeg',
              label: 'Checkout'),
        ],
        version: 'v1.2.0',
      ),
      ProjectModel(
        id: 'mindcare-ai',
        name: 'MindCare AI',
        title: 'On-Device AI Mental Health Support App',
        shortDescription:
            'An AI-powered mental health app with on-device ML mood '
            'detection, an NLP chatbot, and emergency support.',
        fullDescription:
            'MindCare AI is an on-device AI mental health companion. A '
            'TFLite-powered model analyzes facial expression and combines '
            'it with a self-reported check-in for a 3-step "holistic" mood '
            'reading, while an NLP chatbot offers supportive conversation. '
            'Mood history is tracked on a weekly graph, and the app surfaces '
            'verified Pakistani emergency and mental-health helplines when '
            'someone needs them.',
        techStack: const [
          'Flutter',
          'Dart',
          'Firebase',
          'TFLite',
          'NLP',
          'Machine Learning',
          'GetX',
        ],
        backend: 'Firebase (Auth, Firestore) + on-device TFLite inference',
        workType: 'Independent Developer · Solo Build',
        category: 'AI / ML Mobile App',
        completionTime: '~12 weeks',
        year: '2025',
        status: ProjectStatus.live,
        futurePlans: 'Server-hosted generative response model for deeper '
            'conversations, more languages beyond English & Roman Urdu, '
            'and clinician-facing mood-trend exports.',
        keyFeatures: const [
          'AI chatbot for mental health support (NLP)',
          '3-step holistic mood analysis system',
          'Facial expression detection via TFLite',
          'Mood history & weekly graph visualization',
          'Emergency support (Rescue 1122, Umang, Taskeen)',
          'Multilingual (English & Roman Urdu) + dark mode',
        ],
        images: [
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare1.jpeg',
              label: 'Login Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare2.jpeg',
              label: 'AI Chatbot Dashboard'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare3.jpeg',
              label: 'Home Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare4.jpeg',
              label: 'Chat Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare5.jpeg',
              label: 'Mood Tracker Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare6.jpeg',
              label: 'Mood Tracker; Graph'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare7.jpeg',
              label: 'Wellness Activities Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare8.jpeg',
              label: 'Daily Inspiration Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare9.jpeg',
              label: 'Resources Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare10.jpeg',
              label: 'Emergency Support Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare11.jpeg',
              label: 'Mood Analysis Screen'),
          ProjectImage(
              assetPath: 'assets/images/mindcare/mindcare12.jpeg',
              label: 'Edit Profile Screen'),
        ],
        version: 'v1.0.0',
      ),
      ProjectModel(
        id: 'eye_trend',
        name: 'EyeTrend',
        title: 'EyeTrend – Premium Eyewear E-Commerce Platform',
        shortDescription:
            'EyeTrend is a modern, full-featured e-commerce platform designed for selling premium eyewear, including sunglasses, optical frames, blue-light glasses, and reading glasses. The platform provides customers with a seamless shopping experience while offering administrators a powerful dashboard to efficiently manage products, orders, inventory, banners, customer reviews, and sales analytics. ',
        fullDescription:
            'EyeTrend was developed to simplify the online eyewear shopping experience by combining an elegant user interface with powerful backend management tools. Customers can browse products, search frames instantly, place orders securely, manage wishlists, and track purchases, while administrators have complete control over inventory, promotions, and business operations through an advanced admin panel.',
        techStack: const [
          'Flutter',
          'Dart',
          'Firebase',
          'GetX',
          'Flutter Web',
          'GetX',
        ],
        backend: 'Firebase (Auth, Firestore)',
        workType: 'Independent Developer · Solo Build',
        category: 'Mobile Web',
        completionTime: 'Under Process',
        year: '2026',
        status: ProjectStatus.inProgress,
        futurePlans:
            'EyeTrend will continue to evolve with advanced features aimed at improving customer experience and business management. ',
        keyFeatures: const [
          "Modern and responsive UI",
          "Beautiful homepage with promotional banners",
          "Featured products section",
          "Trending eyewear collections",
          "Product categories",
          "Powerful search functionality",
          "Product details with images",
          "Wishlist management",
          "Shopping cart",
          "Secure checkout process",
          "Order history",
          "Responsive navigation",
          "Discount badges"
              "Product ratings & reviews",
          "Customer reviews",
          "Mobile, Web and Desktop support",
        ],
        images: [
          ProjectImage(
              assetPath: 'assets/images/eyetrend/eyetrend1.png',
              label: 'Dashboard Screen'),
          ProjectImage(
              assetPath: 'assets/images/eyetrend/eyetrend2.png',
              label: 'Products Screen'),
          ProjectImage(
              assetPath: 'assets/images/eyetrend/eyetrend3.png',
              label: 'Banner Screen'),
        ],
        version: 'v1.0.0',
      ),
    ];
