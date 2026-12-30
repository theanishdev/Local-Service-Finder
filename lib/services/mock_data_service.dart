import '../models/provider.dart';

class MockDataService {
  static List<ServiceProvider> getProviders() {
    return [
      // Electricians
      ServiceProvider(
        name: 'Rajesh Kumar',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=rajesh',
        category: ServiceCategory.electrician,
        rating: 4.8,
        reviewCount: 127,
        distanceKm: 1.2,
        startingPrice: 299,
        bio: 'Certified electrician with 12+ years experience in residential and commercial wiring. Expert in smart home installations.',
        services: [
          'House Wiring & Rewiring',
          'Switch & Socket Installation',
          'Ceiling Fan & Light Installation',
          'MCB & DB Box Installation',
          'Smart Home Setup',
          'Emergency Repairs',
        ],
        reviews: [
          Review(userName: 'Priya S.', rating: 5, comment: 'Excellent work! Very professional and punctual. Fixed our wiring issue in no time.', date: DateTime.now().subtract(const Duration(days: 5))),
          Review(userName: 'Amit K.', rating: 5, comment: 'Great service, fair pricing. Highly recommended for any electrical work.', date: DateTime.now().subtract(const Duration(days: 12))),
          Review(userName: 'Sunita R.', rating: 4, comment: 'Good work but took slightly longer than expected.', date: DateTime.now().subtract(const Duration(days: 28))),
        ],
        phone: '+91 98765 43210',
      ),
      ServiceProvider(
        name: 'Suresh Patel',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=suresh',
        category: ServiceCategory.electrician,
        rating: 4.6,
        reviewCount: 89,
        distanceKm: 2.5,
        startingPrice: 249,
        bio: 'Licensed electrician specializing in modern electrical solutions. 8 years of experience with focus on energy-efficient installations.',
        services: [
          'Complete House Wiring',
          'LED Lighting Solutions',
          'Inverter & Battery Setup',
          'Electrical Safety Inspection',
          'Appliance Installation',
        ],
        reviews: [
          Review(userName: 'Vikram M.', rating: 5, comment: 'Very knowledgeable and clean work. Explained everything clearly.', date: DateTime.now().subtract(const Duration(days: 3))),
          Review(userName: 'Neha P.', rating: 4, comment: 'Good service, reasonable rates.', date: DateTime.now().subtract(const Duration(days: 18))),
        ],
        phone: '+91 98765 43211',
      ),

      // Plumbers
      ServiceProvider(
        name: 'Mohammed Ali',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=mohammed',
        category: ServiceCategory.plumber,
        rating: 4.9,
        reviewCount: 156,
        distanceKm: 0.8,
        startingPrice: 199,
        bio: 'Master plumber with 15 years experience. Expert in leak detection, pipe replacement, and bathroom renovations.',
        services: [
          'Leak Detection & Repair',
          'Pipe Installation & Replacement',
          'Bathroom Fitting Installation',
          'Water Heater Installation',
          'Drain Cleaning',
          'Toilet Repair & Installation',
        ],
        reviews: [
          Review(userName: 'Kavya D.', rating: 5, comment: 'Amazing! Fixed a major leak in 30 mins. Very professional.', date: DateTime.now().subtract(const Duration(days: 2))),
          Review(userName: 'Rohit S.', rating: 5, comment: 'Best plumber in the area. Honest pricing, quality work.', date: DateTime.now().subtract(const Duration(days: 7))),
          Review(userName: 'Meera J.', rating: 5, comment: 'Punctual, clean, and efficient. Will definitely use again.', date: DateTime.now().subtract(const Duration(days: 14))),
        ],
        phone: '+91 98765 43212',
      ),
      ServiceProvider(
        name: 'Vikram Singh',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=vikram',
        category: ServiceCategory.plumber,
        rating: 4.5,
        reviewCount: 72,
        distanceKm: 3.1,
        startingPrice: 179,
        bio: 'Experienced plumber offering reliable services for all plumbing needs. Quick response for emergencies.',
        services: [
          'Emergency Plumbing',
          'Tap & Mixer Repair',
          'Water Purifier Installation',
          'Pipeline Maintenance',
          'Septic Tank Cleaning',
        ],
        reviews: [
          Review(userName: 'Anjali M.', rating: 4, comment: 'Good service, arrived on time. Fixed the issue properly.', date: DateTime.now().subtract(const Duration(days: 10))),
          Review(userName: 'Deepak L.', rating: 5, comment: 'Very reasonable rates and quality work.', date: DateTime.now().subtract(const Duration(days: 22))),
        ],
        phone: '+91 98765 43213',
      ),

      // AC Repair
      ServiceProvider(
        name: 'Arjun Reddy',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=arjun',
        category: ServiceCategory.acRepair,
        rating: 4.7,
        reviewCount: 98,
        distanceKm: 1.5,
        startingPrice: 349,
        bio: 'AC specialist with 10+ years experience. Expert in split AC, window AC, and central AC repair & maintenance.',
        services: [
          'AC Gas Refilling (R32/R410/R22)',
          'AC Repair & Troubleshooting',
          'AC Installation & Uninstallation',
          'AC Deep Cleaning & Servicing',
          'Compressor Repair/Replacement',
          'PCB Repair',
        ],
        reviews: [
          Review(userName: 'Sonia G.', rating: 5, comment: 'Fixed my AC in one visit. Very knowledgeable about all brands.', date: DateTime.now().subtract(const Duration(days: 4))),
          Review(userName: 'Karan W.', rating: 5, comment: 'Best AC service in town. Transparent pricing, no hidden charges.', date: DateTime.now().subtract(const Duration(days: 11))),
          Review(userName: 'Ritu B.', rating: 4, comment: 'Good service, AC cooling perfectly now.', date: DateTime.now().subtract(const Duration(days: 25))),
        ],
        phone: '+91 98765 43214',
      ),
      ServiceProvider(
        name: 'Deepak Sharma',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=deepak',
        category: ServiceCategory.acRepair,
        rating: 4.4,
        reviewCount: 65,
        distanceKm: 2.8,
        startingPrice: 299,
        bio: 'Certified HVAC technician. Specializes in energy-efficient AC solutions and preventive maintenance.',
        services: [
          'Annual Maintenance Contracts',
          'AC Chemical Cleaning',
          'Duct Cleaning',
          'Thermostat Installation',
          'VRF System Maintenance',
        ],
        reviews: [
          Review(userName: 'Pooja T.', rating: 4, comment: 'Professional service, good value for money.', date: DateTime.now().subtract(const Duration(days: 6))),
          Review(userName: 'Manish K.', rating: 5, comment: 'Excellent annual maintenance service.', date: DateTime.now().subtract(const Duration(days: 30))),
        ],
        phone: '+91 98765 43215',
      ),

      // Cleaning
      ServiceProvider(
        name: 'Sunita Devi',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=sunita',
        category: ServiceCategory.cleaning,
        rating: 4.8,
        reviewCount: 203,
        distanceKm: 0.5,
        startingPrice: 499,
        bio: 'Professional home cleaning service with trained staff. Eco-friendly products, deep cleaning specialists.',
        services: [
          'Full Home Deep Cleaning',
          'Kitchen & Bathroom Cleaning',
          'Sofa & Carpet Shampooing',
          'Window & Glass Cleaning',
          'Post-Construction Cleaning',
          'Move In/Out Cleaning',
        ],
        reviews: [
          Review(userName: 'Aditi M.', rating: 5, comment: 'Incredible transformation! My home looks brand new.', date: DateTime.now().subtract(const Duration(days: 1))),
          Review(userName: 'Rahul P.', rating: 5, comment: 'Very thorough, punctual team. Used eco-friendly products.', date: DateTime.now().subtract(const Duration(days: 8))),
          Review(userName: 'Shweta K.', rating: 5, comment: 'Best cleaning service I have used. Highly recommend!', date: DateTime.now().subtract(const Duration(days: 15))),
        ],
        phone: '+91 98765 43216',
      ),
      ServiceProvider(
        name: 'CleanPro Services',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=cleanpro',
        category: ServiceCategory.cleaning,
        rating: 4.6,
        reviewCount: 134,
        distanceKm: 2.2,
        startingPrice: 399,
        bio: 'Professional cleaning company with 20+ trained cleaners. Customized packages for homes and offices.',
        services: [
          'Regular Housekeeping',
          'Deep Cleaning Packages',
          'Office Cleaning',
          'Sanitization Services',
          'Appliance Cleaning',
        ],
        reviews: [
          Review(userName: 'Nisha R.', rating: 4, comment: 'Good service, reliable team. Easy booking process.', date: DateTime.now().subtract(const Duration(days: 3))),
          Review(userName: 'Amitabh S.', rating: 5, comment: 'Great for office cleaning. Professional and discreet.', date: DateTime.now().subtract(const Duration(days: 19))),
        ],
        phone: '+91 98765 43217',
      ),

      // Mechanics
      ServiceProvider(
        name: 'Ramesh Auto Care',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=ramesh',
        category: ServiceCategory.mechanic,
        rating: 4.7,
        reviewCount: 178,
        distanceKm: 1.8,
        startingPrice: 249,
        bio: 'Multi-brand car service center. Certified mechanics with latest diagnostic equipment. Doorstep service available.',
        services: [
          'Periodic Maintenance Service',
          'Engine Diagnostics & Repair',
          'Brake & Clutch Service',
          'AC Service & Repair',
          'Battery Replacement',
          'Tyre Care & Alignment',
          'Doorstep Car Service',
        ],
        reviews: [
          Review(userName: 'Gaurav M.', rating: 5, comment: 'Excellent doorstep service! Saved me a trip to the workshop.', date: DateTime.now().subtract(const Duration(days: 2))),
          Review(userName: 'Kavita S.', rating: 5, comment: 'Honest mechanics, fair pricing. No unnecessary upselling.', date: DateTime.now().subtract(const Duration(days: 9))),
          Review(userName: 'Vivek R.', rating: 4, comment: 'Good service, car running smoothly after service.', date: DateTime.now().subtract(const Duration(days: 21))),
        ],
        phone: '+91 98765 43218',
      ),
      ServiceProvider(
        name: 'QuickFix Motors',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=quickfix',
        category: ServiceCategory.mechanic,
        rating: 4.5,
        reviewCount: 92,
        distanceKm: 3.5,
        startingPrice: 199,
        bio: 'Quick and reliable two-wheeler & four-wheeler repair. Specialized in Japanese and Indian brands.',
        services: [
          'Bike/Scooter Servicing',
          'Car Minor Repairs',
          'Oil Change & Filter Replacement',
          'Chain & Sprocket Service',
          'Electrical System Repair',
        ],
        reviews: [
          Review(userName: 'Sanjay K.', rating: 5, comment: 'Fast service, very affordable. Great for bike servicing.', date: DateTime.now().subtract(const Duration(days: 5))),
          Review(userName: 'Priyanka L.', rating: 4, comment: 'Good work, friendly staff.', date: DateTime.now().subtract(const Duration(days: 17))),
        ],
        phone: '+91 98765 43219',
      ),

      // Medical
      ServiceProvider(
        name: 'Dr. HomeCare',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=drhomecare',
        category: ServiceCategory.medical,
        rating: 4.9,
        reviewCount: 245,
        distanceKm: 0.9,
        startingPrice: 599,
        bio: 'Home healthcare services by qualified doctors and nurses. Doctor consultations, nursing care, physiotherapy at home.',
        services: [
          'Doctor Home Visit (General Physician)',
          'Nursing Care (12hr/24hr)',
          'Physiotherapy at Home',
          'Elderly Care Services',
          'Post-Surgery Care',
          'Vaccination at Home',
          'Lab Sample Collection',
        ],
        reviews: [
          Review(userName: 'Meera P.', rating: 5, comment: 'Doctor was very caring and thorough. Excellent home visit service.', date: DateTime.now().subtract(const Duration(days: 1))),
          Review(userName: 'Rajesh K.', rating: 5, comment: 'Best decision for my elderly parents. Professional nurses.', date: DateTime.now().subtract(const Duration(days: 6))),
          Review(userName: 'Anita S.', rating: 5, comment: 'Physiotherapy at home helped my recovery immensely.', date: DateTime.now().subtract(const Duration(days: 13))),
        ],
        phone: '+91 98765 43220',
      ),
      ServiceProvider(
        name: 'CareWell Nursing',
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=carewell',
        category: ServiceCategory.medical,
        rating: 4.6,
        reviewCount: 112,
        distanceKm: 2.1,
        startingPrice: 449,
        bio: 'Specialized nursing care at home. ICU-trained nurses for critical care, post-operative care, and chronic disease management.',
        services: [
          'ICU Nursing at Home',
          'Wound Care & Dressing',
          'IV Therapy & Injections',
          'Catheter & Ryles Tube Care',
          'Palliative Care',
          'Dementia/Alzheimer Care',
        ],
        reviews: [
          Review(userName: 'Vikram D.', rating: 5, comment: 'Exceptional nursing care for my father post-surgery.', date: DateTime.now().subtract(const Duration(days: 4))),
          Review(userName: 'Sushma R.', rating: 4, comment: 'Very professional nurses, compassionate care.', date: DateTime.now().subtract(const Duration(days: 11))),
        ],
        phone: '+91 98765 43221',
      ),
    ];
  }

  static List<ServiceProvider> getProvidersByCategory(ServiceCategory category) {
    return getProviders().where((p) => p.category == category).toList();
  }

  static ServiceProvider? getProviderById(String id) {
    try {
      return getProviders().firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}