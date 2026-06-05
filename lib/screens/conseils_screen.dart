import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cycle_provider.dart';
import '../services/cycle_service.dart';
import '../theme/app_theme.dart';

class ConseilsScreen extends StatefulWidget {
  const ConseilsScreen({super.key});

  static final List<Map<String, dynamic>> _conseils = [
    // ─── PHASE 1 — MENSTRUELLE ───────────────────────────────────────────────
    {
      'phase': 1,
      'category': 'douleur',
      'title': 'Bouillotte anti-crampes',
      'icon': Icons.local_fire_department_rounded,
      'color': AppColors.primary,
      'content':
          'Applique une bouillotte chaude sur le bas-ventre pendant 15-20 min. La chaleur relaxe les muscles utérins et réduit les crampes.',
      'tips': [
        'Température idéale : 40-45°C',
        'Glisse une serviette entre la peau et la bouillotte',
      ],
    },
    {
      'phase': 1,
      'category': 'nutrition',
      'title': 'Aliments riches en fer',
      'icon': Icons.restaurant_rounded,
      'color': AppColors.primary,
      'content':
          'Pendant tes règles, ton corps perd du fer. Privilégie : lentilles corail, épinards sautés, viande rouge maigre (2x/sem), tofu ferme. Accompagne toujours d\'un aliment riche en vitamine C (citron, poivron, kiwi) pour doubler l\'absorption.',
      'tips': [
        'Besoin : 18 mg de fer / jour pendant les règles',
        '100g de lentilles = 3,3 mg de fer',
        'Évite le thé/café 1h avant et après le repas ferreux',
      ],
    },
    {
      'phase': 1,
      'category': 'nutrition',
      'title': 'Tisane gingembre & curcuma',
      'icon': Icons.local_cafe_rounded,
      'color': AppColors.alert,
      'content':
          'Fais bouillir 250 ml d\'eau, ajoute 1 cm de gingembre frais râpé + ½ c.c. de curcuma + 1 pincée de poivre noir. Infuse 5 min, filtre. Ajoute le jus d\'½ citron et 1 c.c. de miel. Bois 2-3 tasses/jour.',
      'tips': [
        'Gingembre : réduit les prostaglandines responsables des crampes',
        'Curcuma : puissant anti-inflammatoire naturel',
        'Le poivre noir décuple l\'absorption du curcuma (x20)',
      ],
    },
    {
      'phase': 1,
      'category': 'nutrition',
      'title': 'Aliments anti-inflammatoires',
      'icon': Icons.eco_rounded,
      'color': AppColors.success,
      'content':
          'Pendant les règles, l\'inflammation est au plus haut. Mise sur : saumon (oméga-3), noix, graines de lin, huile d\'olive extra-vierge, baies rouges, brocoli, patate douce. Évite les aliments ultra-transformés, frits et sucrés qui aggravent l\'inflammation.',
      'tips': [
        'Oméga-3 : 2 portions de poisson gras / semaine',
        'Une poignée de noix par jour suffit',
        'L\'huile d\'olive crue sur les plats = anti-douleur naturel',
      ],
    },
    {
      'phase': 1,
      'category': 'nutrition',
      'title': 'Hydratation & rétention d\'eau',
      'icon': Icons.water_drop_rounded,
      'color': AppColors.secondary,
      'content':
          'Bois au moins 1,5 à 2 L d\'eau par jour. L\'eau chaude et les tisanes de camomille ou d\'ortie soulagent les crampes et réduisent la rétention d\'eau. Évite le sel en excès et les sodas qui gonflent le ventre.',
      'tips': [
        'Tisane de camomille : antispasmodique naturel',
        'Tisane d\'ortie : reminéralisante, riche en fer',
        'Ajoute du citron ou de la menthe pour faciliter la prise',
      ],
    },
    {
      'phase': 1,
      'category': 'nutrition',
      'title': 'Petit-déjeuner réconfortant',
      'icon': Icons.breakfast_dining_rounded,
      'color': AppColors.alert,
      'content':
          'Prépare : 60g flocons d\'avoine cuits dans 200ml lait de coco. Ajoute 1 banane écrasée (magnésium), 1 c.s. graines de courge (zinc + magnésium), 1 c.c. cannelle (anti-crampes), quelques myrtilles.',
      'tips': [
        'L\'avoine stabilise la glycémie et réduit les sautes d\'humeur',
        'La banane apporte 37mg de magnésium anti-crampes',
        'La cannelle a un effet antispasmodique documenté',
      ],
    },
    {
      'phase': 1,
      'category': 'nutrition',
      'title': 'Aliments à éviter',
      'icon': Icons.no_food_rounded,
      'color': AppColors.primary,
      'content':
          'Pendant tes règles, ces aliments aggravent les douleurs et l\'inconfort : café (augmente l\'anxiété et les crampes), alcool (amplifie les saignements), aliments salés (rétention d\'eau), sucre raffiné (pic inflammatoire), produits laitiers en excès (pro-inflammatoires).',
      'tips': [
        'Remplace le café par du maté ou du thé vert',
        'Si tu craques, prends du chocolat noir 70%+',
        'Les produits laitiers fermentés (yaourt) sont mieux tolérés',
      ],
    },

    // Sport — Phase 1
    {
      'phase': 1,
      'category': 'sport',
      'title': 'Bouger doucement pendant les règles',
      'icon': Icons.directions_walk_rounded,
      'color': AppColors.primary,
      'content':
          'Pendant tes règles, l\'objectif n\'est pas la performance mais le mouvement doux. La marche lente (20-30 min), le stretching et le yoga restauratif suffisent. Bouger libère des endorphines qui soulagent naturellement les crampes.',
      'tips': [
        'Même 15 min de marche réduit la douleur perçue',
        'Évite les sports à fort impact (course, sauts) les 2 premiers jours',
        'Écoute ton corps : si tu es épuisée, repose-toi',
      ],
    },
    {
      'phase': 1,
      'category': 'sport',
      'title': 'Yoga restauratif anti-crampes',
      'icon': Icons.self_improvement_rounded,
      'color': AppColors.primary,
      'content':
          'Ces postures yoga soulagent les crampes et relâchent le bas-ventre : Posture de l\'enfant (Balasana) 2 min, Papillon allongé (Supta Baddha Konasana) 3 min, Jambes contre le mur (Viparita Karani) 5 min, Torsion douce allongée 1 min de chaque côté.',
      'tips': [
        'Respiration abdominale profonde dans chaque posture',
        'La posture de l\'enfant soulage la pression sur l\'utérus',
        'Utilise un coussin sous les genoux pour plus de confort',
      ],
    },
    {
      'phase': 1,
      'category': 'sport',
      'title': 'Stretching & mobilité douce',
      'icon': Icons.accessibility_new_rounded,
      'color': AppColors.primary,
      'content':
          'Routine de 15 min pour soulager les tensions : rotation du bassin (10 cercles chaque sens), étirement des fléchisseurs de hanche (1 min / côté), chat-vache debout (10 rép), étirement du dos en boule allongée. Tout en douceur, sans forcer.',
      'tips': [
        'Les tensions des hanches amplifient les crampes : étire-les en priorité',
        'Inspire sur l\'étirement, expire en relâchant',
        'Fais cette routine le matin pour démarrer la journée sans douleur',
      ],
    },
    {
      'phase': 1,
      'category': 'sport',
      'title': 'Natation douce',
      'icon': Icons.pool_rounded,
      'color': AppColors.secondary,
      'content':
          'La natation lente est idéale pendant les règles : l\'eau portant le poids du corps, les crampes diminuent. 20-30 min de brasse ou dos crawlé à rythme tranquille. L\'eau chaude (piscine couverte) détend aussi les muscles.',
      'tips': [
        'Préfère la brasse ou le dos, évite le crawl intensif',
        'Rythme conversationnel : tu dois pouvoir parler',
        'Évite l\'eau froide qui peut amplifier les crampes',
      ],
    },

    // ─── PHASE 2 — FOLLICULAIRE ──────────────────────────────────────────────
    {
      'phase': 2,
      'category': 'sport',
      'title': 'Cardio et renforcement',
      'icon': Icons.directions_run_rounded,
      'color': AppColors.success,
      'content':
          'C\'est ta phase la plus énergique ! Profite pour faire du cardio : course à pied, natation, vélo, musculation. 40-60 min recommandées. L\'estrogène en hausse améliore l\'endurance, la force et la récupération.',
      'tips': [
        'Niveau d\'énergie au maximum : profites-en',
        'Idéal pour apprendre de nouveaux mouvements',
        'Récupération plus rapide qu\'en phase lutéale',
      ],
    },
    {
      'phase': 2,
      'category': 'sport',
      'title': 'Musculation & prise de force',
      'icon': Icons.fitness_center_rounded,
      'color': AppColors.success,
      'content':
          'En phase folliculaire, l\'estrogène augmente la synthèse protéique : c\'est le meilleur moment pour progresser en force. Programme suggéré : squats, fentes, soulevé de terre, pompes, tractions. 3-4 séries de 8-12 répétitions. Tu récupères plus vite et tes muscles s\'adaptent mieux.',
      'tips': [
        'L\'estrogène améliore la récupération musculaire de 30%',
        'Augmente progressivement les charges chaque semaine',
        'N\'oublie pas 48h de récup entre deux séances du même groupe musculaire',
      ],
    },
    {
      'phase': 2,
      'category': 'sport',
      'title': 'Sports collectifs & coordination',
      'icon': Icons.groups_rounded,
      'color': AppColors.success,
      'content':
          'Ton cerveau est aussi au top en phase folliculaire ! C\'est le moment pour les sports qui demandent coordination et apprentissage : tennis, danse, arts martiaux, sport collectif (basket, volley, foot). Tes réflexes sont plus vifs et tu retiens mieux les nouveaux mouvements.',
      'tips': [
        'L\'estrogène améliore la concentration et la coordination',
        'Parfait pour s\'inscrire à un nouveau cours',
        'Tes temps de réaction sont à leur minimum',
      ],
    },
    {
      'phase': 2,
      'category': 'sport',
      'title': 'Running & endurance',
      'icon': Icons.directions_run_rounded,
      'color': AppColors.success,
      'content':
          'La phase folliculaire est parfaite pour progresser en course à pied. Essaie une sortie longue (45-60 min) à rythme modéré, ou un fartlek (alternances rapide/lent). Ton corps utilise mieux les graisses comme carburant et supporte mieux l\'effort prolongé.',
      'tips': [
        'Test de parole : tu dois pouvoir parler en courant (rythme aérobie)',
        'Hydrate-toi 30 min avant le départ',
        'Profite pour faire ton record personnel cette semaine',
      ],
    },
    {
      'phase': 2,
      'category': 'nutrition',
      'title': 'Protéines & reconstruction',
      'icon': Icons.fitness_center_rounded,
      'color': AppColors.success,
      'content':
          'Après les règles, ton corps reconstitue l\'endomètre. Il a besoin de protéines de qualité : œufs, poulet, légumineuses, yaourt grec, cottage cheese, tempeh. Vise 1,2 à 1,5 g de protéines / kg de poids corporel.',
      'tips': [
        '2 œufs + 100g de légumineuses = repas reconstituant idéal',
        'Le yaourt grec (15g de protéines / 100g) est parfait au petit-déj',
        'Le tempeh est fermenté : meilleur pour les hormones',
      ],
    },
    {
      'phase': 2,
      'category': 'nutrition',
      'title': 'Graines de lin & phytoestrogènes',
      'icon': Icons.grass_rounded,
      'color': AppColors.success,
      'content':
          'Les graines de lin moulues contiennent des lignanes qui soutiennent naturellement l\'estrogène en phase folliculaire. Ajoute 1 à 2 c.s./jour dans un smoothie, du yaourt ou de la bouillie. Les graines de sésame et le soja ont le même effet.',
      'tips': [
        'Moud les graines toi-même : les entières ne s\'absorbent pas',
        '1 c.s. de lin moulu = 2,3 g d\'oméga-3',
        'Le soja fermenté (miso, tempeh) est mieux assimilé',
      ],
    },
    {
      'phase': 2,
      'category': 'nutrition',
      'title': 'Bowl folliculaire énergisant',
      'icon': Icons.rice_bowl_rounded,
      'color': AppColors.success,
      'content':
          'Base : 80g quinoa cuit. Ajouter : ½ avocat tranché, 2 œufs mollets, roquette, tomates cerises, radis, 1 c.s. graines de lin moulues, quelques graines de citrouille. Sauce : citron pressé + 1 c.s. huile d\'olive + sel.',
      'tips': [
        'Quinoa : protéine complète avec tous les acides aminés essentiels',
        'L\'avocat fournit les graisses saines pour les hormones',
        'Prépare le quinoa en batch cooking pour la semaine',
      ],
    },
    {
      'phase': 2,
      'category': 'nutrition',
      'title': 'Légumes verts & folates',
      'icon': Icons.eco_rounded,
      'color': AppColors.success,
      'content':
          'Les folates (vitamine B9) sont essentiels pour soutenir la croissance folliculaire. Sources : épinards, brocoli, asperges, avocat, lentilles. Une portion quotidienne de légumes verts à feuilles couvre une grande partie des besoins.',
      'tips': [
        'Cuis les légumes à la vapeur pour préserver les folates',
        '80g d\'épinards crus = 140 µg de folates (35% des besoins)',
        'L\'avocat est l\'un des fruits les plus riches en folates',
      ],
    },
    {
      'phase': 2,
      'category': 'nutrition',
      'title': 'Smoothie vert reconstituant',
      'icon': Icons.blender_rounded,
      'color': AppColors.success,
      'content':
          'Mixe : 1 grosse poignée d\'épinards + 1 kiwi + ½ pomme verte + 1 c.s. graines de lin moulues + 200ml eau de coco + quelques glaçons. Option protéinée : ajoute 1 c.s. de protéine végétale (chanvre ou pois).',
      'tips': [
        'L\'eau de coco apporte potassium et électrolytes',
        'Le kiwi = vitamine C pour absorber le fer des épinards',
        'Consomme idéalement le matin à jeun',
      ],
    },
    {
      'phase': 2,
      'category': 'nutrition',
      'title': 'Zinc & sélénium pour les follicules',
      'icon': Icons.stars_rounded,
      'color': AppColors.alert,
      'content':
          'Le zinc et le sélénium soutiennent la maturation des follicules et la production d\'estrogène. Sources de zinc : huîtres, graines de courge, bœuf, pois chiches. Sources de sélénium : noix du Brésil (2 par jour suffisent !), thon, sardines.',
      'tips': [
        '2 noix du Brésil par jour = 100% des besoins en sélénium',
        'Une poignée de graines de courge = 25% des besoins en zinc',
        'Le zinc est anti-acné : double bénéfice en phase folliculaire',
      ],
    },

    // ─── PHASE 3 — OVULATION ─────────────────────────────────────────────────
    {
      'phase': 3,
      'category': 'sport',
      'title': 'HIIT — Haute intensité',
      'icon': Icons.bolt_rounded,
      'color': AppColors.secondary,
      'content':
          'Tu es au pic absolu de ton énergie ! Le HIIT est parfait : 20 sec d\'effort max + 10 sec repos, 8 rounds (= 4 min), 4-6 exercices. Exemple : burpees, mountain climbers, jumping jacks, squats sautés, sprint sur place. Récupération entre les blocs : 1 min.',
      'tips': [
        'Durée totale efficace : 20-30 min de HIIT suffisent',
        'Ton corps brûle les graisses jusqu\'à 24h après',
        'Hydrate-toi bien avant, pendant et après',
      ],
    },
    {
      'phase': 3,
      'category': 'sport',
      'title': 'Danse & zumba',
      'icon': Icons.music_note_rounded,
      'color': AppColors.secondary,
      'content':
          'L\'ovulation booste ta sociabilité et ton envie de te dépenser. La danse (zumba, afrobeat, salsa, kizomba) est idéale : cardio intense + coordination + plaisir. 45-60 min. C\'est aussi le meilleur moment pour essayer un nouveau style de danse.',
      'tips': [
        'La danse brûle 400-600 kcal/h selon l\'intensité',
        'L\'effet de groupe booste encore plus la motivation',
        'N\'hésite pas à aller en cours collectif cette semaine',
      ],
    },
    {
      'phase': 3,
      'category': 'sport',
      'title': 'Musculation lourde & records',
      'icon': Icons.fitness_center_rounded,
      'color': AppColors.secondary,
      'content':
          'Pendant l\'ovulation, la testostérone fait aussi un pic. C\'est le meilleur moment de tout ton cycle pour soulever lourd et tenter de battre tes records. Mise sur : deadlift, squat lourd, développé couché, soulevé olympique. 4-5 séries de 4-6 répétitions à charge maximale.',
      'tips': [
        'Pic de testostérone = force maximale disponible',
        'C\'est la fenêtre idéale pour un test de RM (répétition maximum)',
        'Assure-toi d\'être bien échauffée avant les charges lourdes',
      ],
    },
    {
      'phase': 3,
      'category': 'sport',
      'title': 'Sports de plein air',
      'icon': Icons.nature_people_rounded,
      'color': AppColors.secondary,
      'content':
          'Profite de l\'énergie du pic ovulatoire pour les sports en extérieur : randonnée en montagne, vélo longue distance, surf, escalade, beach volley. L\'air frais et la nature amplifient le bien-être hormonal. Vise des sorties de 60-90 min à intensité modérée à élevée.',
      'tips': [
        'Emporte une collation riche en glucides (banane, dattes, barre céréales)',
        'Protection solaire obligatoire : la peau est plus sensible à l\'ovulation',
        'Hydrate-toi toutes les 20 min lors des efforts prolongés',
      ],
    },
    {
      'phase': 3,
      'category': 'nutrition',
      'title': 'Smoothie antioxydant puissant',
      'icon': Icons.blender_rounded,
      'color': AppColors.secondary,
      'content':
          'Mixe : 100g myrtilles fraîches + 1 banane mûre + 1 grande poignée d\'épinards + 1 c.s. graines de chia + 200ml lait d\'amande non sucré + ½ c.c. curcuma. Consomme le matin de préférence.',
      'tips': [
        'Les myrtilles protègent les ovocytes du stress oxydatif',
        'Le chia apporte oméga-3 et fibres pour réguler les hormones',
        'Hydratation essentielle : l\'ovulation augmente la température corporelle',
      ],
    },
    {
      'phase': 3,
      'category': 'nutrition',
      'title': 'Antioxydants pour l\'ovulation',
      'icon': Icons.local_florist_rounded,
      'color': AppColors.secondary,
      'content':
          'Pendant l\'ovulation, les radicaux libres augmentent. Protège tes ovocytes avec des antioxydants : vitamine E (amandes, noisettes, huile de germe de blé), vitamine C (poivron rouge, kiwi, fraises), bêta-carotène (carotte, patate douce, mangue).',
      'tips': [
        '30g d\'amandes = 7mg de vitamine E (47% des besoins)',
        '½ poivron rouge = 150mg de vitamine C (150% des besoins)',
        'Mange cru ou cuit à la vapeur pour préserver les vitamines',
      ],
    },
    {
      'phase': 3,
      'category': 'nutrition',
      'title': 'Fibres & détox hormonale',
      'icon': Icons.grass_rounded,
      'color': AppColors.secondary,
      'content':
          'Les fibres aident le foie à éliminer l\'excès d\'estrogène après le pic ovulatoire. Vise 25-30g de fibres/jour : légumes, fruits entiers, légumineuses, graines, céréales complètes. Les légumes crucifères (brocoli, chou, cresson) contiennent de l\'I3C, un composé qui aide à métaboliser les estrogènes.',
      'tips': [
        'Augmente les fibres progressivement pour éviter les ballonnements',
        'Brocoli vapeur + citron = détox hormonale optimale',
        'Les graines de lin sont aussi riches en fibres solubles',
      ],
    },
    {
      'phase': 3,
      'category': 'nutrition',
      'title': 'Repas ovulation idéal',
      'icon': Icons.restaurant_rounded,
      'color': AppColors.secondary,
      'content':
          'Déjeuner parfait pour l\'ovulation : 150g saumon grillé (oméga-3 + vitamine D) + 80g quinoa cuit + salade d\'épinards, tomates, poivron rouge, concombre + vinaigrette huile d\'olive + citron + ail. Finir par une poignée de fraises.',
      'tips': [
        'La vitamine D du saumon soutient la fertilité',
        'L\'ail contient des composés soufrés qui protègent les ovocytes',
        'Ce repas couvre zinc, sélénium, oméga-3 et vitamine C',
      ],
    },
    {
      'phase': 3,
      'category': 'nutrition',
      'title': 'Hydratation intense',
      'icon': Icons.water_drop_rounded,
      'color': AppColors.secondary,
      'content':
          'Lors de l\'ovulation, la glaire cervicale augmente et ton corps a besoin de plus d\'eau. Bois 2 à 2,5L/jour. Ajoute des aliments hydratants : concombre (96% d\'eau), pastèque, fraises, soupe de légumes. Évite les diurétiques (café, alcool) qui déshydratent.',
      'tips': [
        'Urine claire = bonne hydratation',
        'La pastèque apporte aussi du lycopène antioxydant',
        'Une tisane de framboise aide à préparer l\'utérus',
      ],
    },
    {
      'phase': 3,
      'category': 'nutrition',
      'title': 'Aliments à privilégier',
      'icon': Icons.thumb_up_rounded,
      'color': AppColors.alert,
      'content':
          'Top 10 aliments pour l\'ovulation : myrtilles, épinards, saumon, avocat, noix du Brésil, graines de lin, poivron rouge, brocoli, huîtres (zinc), œufs (choline). Ces aliments combinent antioxydants, oméga-3, zinc et vitamines essentiels à la maturation de l\'ovocyte.',
      'tips': [
        'La choline des œufs est essentielle au développement cellulaire',
        'Combine toujours fer + vitamine C dans le même repas',
        'Varie les couleurs dans l\'assiette = diversité en antioxydants',
      ],
    },

    // ─── PHASE 4 — LUTÉALE ───────────────────────────────────────────────────
    {
      'phase': 4,
      'category': 'douleur',
      'title': 'Gérer le SPM naturellement',
      'icon': Icons.self_improvement_rounded,
      'color': AppColors.alert,
      'content':
          'Réduis le sucre, l\'alcool et le café. Augmente le magnésium (chocolat noir, amandes). Pratique la respiration profonde et le yoga doux.',
      'tips': [
        'Le magnésium réduit l\'irritabilité et les crampes',
        '400 mg de magnésium recommandés/jour',
      ],
    },
    {
      'phase': 4,
      'category': 'nutrition',
      'title': 'Magnésium anti-SPM',
      'icon': Icons.spa_rounded,
      'color': AppColors.alert,
      'content':
          'Le magnésium est le minéral le plus important en phase lutéale. Il réduit l\'irritabilité, l\'anxiété, les crampes et la rétention d\'eau. Sources : chocolat noir 70%+ (2-3 carrés/jour), amandes, graines de courge, épinards cuits, haricots noirs, banane.',
      'tips': [
        '100g de chocolat noir 70% = 228mg de magnésium',
        '30g d\'amandes = 80mg de magnésium',
        'Prends-en le soir : le magnésium favorise aussi le sommeil',
      ],
    },
    {
      'phase': 4,
      'category': 'nutrition',
      'title': 'Porridge anti-SPM',
      'icon': Icons.breakfast_dining_rounded,
      'color': AppColors.alert,
      'content':
          '60g flocons d\'avoine + 200ml lait d\'amande, chauffer 5 min à feu doux. Ajouter : ½ banane écrasée, 1 c.s. beurre d\'amande, 1 c.s. cacao cru non sucré, 2 carrés chocolat noir 70%, 1 c.c. graines de chia. Facultatif : pincée de cannelle.',
      'tips': [
        'L\'avoine est riche en magnésium et en fibres apaisantes',
        'La combinaison cacao + amande = double dose de magnésium',
        'Ce petit-déj stabilise la glycémie pour éviter les fringales',
      ],
    },
    {
      'phase': 4,
      'category': 'nutrition',
      'title': 'Calcium & vitamine B6',
      'icon': Icons.stars_rounded,
      'color': AppColors.alert,
      'content':
          'Le calcium réduit les douleurs du SPM de 48% selon les études. Sources : sardines avec arêtes, brocoli, amandes, lait végétal enrichi, tofu au calcium. La vitamine B6 (poulet, pois chiches, banane, avocaт) aide à réguler la sérotonine et améliore l\'humeur.',
      'tips': [
        '1 boîte de sardines = 350mg de calcium',
        '100g de tofu = 350mg de calcium et 8g de protéines',
        'B6 + magnésium ensemble = combo anti-SPM puissant',
      ],
    },
    {
      'phase': 4,
      'category': 'nutrition',
      'title': 'Gérer les fringales intelligemment',
      'icon': Icons.cookie_rounded,
      'color': AppColors.alert,
      'content':
          'Les fringales sucrées en phase lutéale sont normales (chute de sérotonine). Ne les combats pas, redirige-les : dates Medjool (magnésium + sucres naturels), banana bread maison allégé, carrés de chocolat noir 85%, smoothie banane-cacao, Energy balls avoine-noix-cacao.',
      'tips': [
        '2-3 dates = collation anti-fringale avec index glycémique modéré',
        'Le chocolat noir libère de l\'endorphine sans pic glycémique',
        'Mange toutes les 3-4h pour éviter l\'hypoglycémie',
      ],
    },
    {
      'phase': 4,
      'category': 'nutrition',
      'title': 'Oméga-3 & humeur',
      'icon': Icons.water_drop_rounded,
      'color': AppColors.alert,
      'content':
          'Les oméga-3 réduisent les symptômes dépressifs et l\'irritabilité du SPM. Consomme en phase lutéale : maquereau, sardines, saumon (3x/sem), noix (1 poignée/jour), huile de lin (1 c.s./jour sur les salades). L\'huile de lin ne chauffe pas — ajouter crue.',
      'tips': [
        'EPA et DHA du poisson gras = anti-dépresseurs naturels',
        '4 cerneaux de noix = 2,5g d\'oméga-3 végétal (ALA)',
        'Les oméga-3 réduisent aussi la douleur des seins',
      ],
    },
    {
      'phase': 4,
      'category': 'nutrition',
      'title': 'Repas anti-rétention d\'eau',
      'icon': Icons.no_food_rounded,
      'color': AppColors.secondary,
      'content':
          'La rétention d\'eau en phase lutéale se combat par l\'alimentation : réduis le sel (max 5g/jour), augmente le potassium (banane, patate douce, avocat), consomme des aliments diurétiques naturels (asperges, concombre, tisane de pissenlit). Évite les plats préparés, sauces et snacks salés.',
      'tips': [
        '1 banane = 422mg de potassium (le sel fait perdre du potassium)',
        'L\'asperge est le légume le plus diurétique naturellement',
        'Tisane de pissenlit : 2 tasses/jour pour désengorger',
      ],
    },
    {
      'phase': 4,
      'category': 'sport',
      'title': 'Yoga doux & respiration',
      'icon': Icons.spa_rounded,
      'color': AppColors.alert,
      'content':
          'En phase lutéale, ton énergie baisse progressivement. Le yoga doux est parfait : posture du chat-vache, torsions assises, étirements des hanches, posture du pigeon, savasana. 30-40 min. La respiration profonde (4-7-8) réduit l\'anxiété du SPM.',
      'tips': [
        'Respiration 4-7-8 : inspire 4s, retiens 7s, expire 8s',
        'Le yoga réduit le cortisol (hormone de stress) de 30%',
        'Préfère les cours de yin yoga ou yoga restauratif',
      ],
    },
    {
      'phase': 4,
      'category': 'sport',
      'title': 'Pilates & gainage doux',
      'icon': Icons.accessibility_new_rounded,
      'color': AppColors.alert,
      'content':
          'Le pilates est idéal en phase lutéale : il renforce en profondeur sans épuiser. Routine : cent (100 battements), roll-up, pont fessier, planche sur les genoux, étirement en ciseaux. 30-40 min à intensité modérée. Cible le gainage profond et les abdominaux transverses.',
      'tips': [
        'Le pilates réduit les douleurs lombaires prémenstruelles',
        'Rythme lent = muscles profonds sollicités',
        'Combine avec une respiration latérale (thoracique) propre au pilates',
      ],
    },
    {
      'phase': 4,
      'category': 'sport',
      'title': 'Marche rapide & méditation en mouvement',
      'icon': Icons.directions_walk_rounded,
      'color': AppColors.alert,
      'content':
          '30-45 min de marche rapide en extérieur est l\'exercice parfait en phase lutéale. Elle libère des endorphines, améliore l\'humeur, réduit la rétention d\'eau et ne surcharge pas le corps. Bonus : marche pieds nus dans l\'herbe (earthing) pour réduire l\'inflammation.',
      'tips': [
        'Cadence idéale : 100-120 pas par minute',
        'La lumière naturelle du matin régule aussi la mélatonine',
        'Écoute un podcast ou de la musique douce pour en faire un moment zen',
      ],
    },
    {
      'phase': 4,
      'category': 'sport',
      'title': 'Natation & aquagym',
      'icon': Icons.pool_rounded,
      'color': AppColors.alert,
      'content':
          'La natation douce et l\'aquagym sont particulièrement recommandées en phase lutéale : l\'eau soulage la tension des articulations (souvent plus douloureuses à cette période), réduit la rétention d\'eau par la pression hydrostatique et apaise le système nerveux.',
      'tips': [
        'Préfère l\'eau chaude (28-30°C) pour ses effets décontractants',
        'L\'aquagym brûle 400-500 kcal/h sans impact sur les articulations',
        'Évite les longueurs intensives : privilégie un rythme tranquille',
      ],
    },
    {
      'phase': 4,
      'category': 'sport',
      'title': 'Stretching profond & mobilité',
      'icon': Icons.airline_seat_flat_rounded,
      'color': AppColors.alert,
      'content':
          'La phase lutéale est le meilleur moment pour travailler la souplesse : la relaxine et la progestérone rendent les ligaments plus souples. Profite-en pour des étirements profonds : grand écart assis, ouverture des hanches, étirement des ischio-jambiers, sphinx pour le dos. Maintiens chaque posture 60-90 secondes.',
      'tips': [
        'La relaxine augmente la souplesse mais aussi le risque de claquage : étire doucement',
        'Étirements statiques uniquement (pas de rebond)',
        'Idéal après une séance ou le soir avant de dormir',
      ],
    },
  ];

  @override
  State<ConseilsScreen> createState() => _ConseilsScreenState();
}

class _ConseilsScreenState extends State<ConseilsScreen> {
  int _selectedPhaseIndex = 0; // 0..3 -> correspond à phases 1..4
  bool _inited = false;

  List<Color> _headerGradient(int phase) {
    switch (phase) {
      case 1:
        return [const Color(0xFFE8527A), const Color(0xFFB52060)];
      case 2:
        return [const Color(0xFF26B593), const Color(0xFF0A8A6A)];
      case 3:
        return [const Color(0xFF9575CD), const Color(0xFF5E35B1)];
      default:
        return [const Color(0xFFFFB74D), const Color(0xFFE65100)];
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_inited) {
      final provider = Provider.of<CycleProvider>(context, listen: false);
      final currentPhaseNum = CycleService.phaseNumber(provider.currentPhase);
      setState(() => _selectedPhaseIndex = (currentPhaseNum - 1).clamp(0, 3));
      _inited = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CycleProvider>(context);
    final currentPhaseNum = CycleService.phaseNumber(provider.currentPhase);
    final gradient = _headerGradient(currentPhaseNum);
    final topPadding = MediaQuery.of(context).padding.top;
    final selectedPhaseNum = _selectedPhaseIndex + 1;
    final filtered = ConseilsScreen._conseils
        .where((c) => c['phase'] == selectedPhaseNum)
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(24, topPadding + 16, 24, 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Conseils',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          CycleService.phaseName(provider.currentPhase),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Phases du cycle',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(4, (i) {
                              final labels = [
                                'Phase menstruelle',
                                'Phase folliculaire',
                                'Ovulation',
                                'Phase lutéale',
                              ];
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(
                                    labels[i],
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  selected: _selectedPhaseIndex == i,
                                  onSelected: (sel) {
                                    if (sel) {
                                      setState(() => _selectedPhaseIndex = i);
                                    }
                                  },
                                  selectedColor: Colors.white.withValues(
                                    alpha: 0.95,
                                  ),
                                  backgroundColor: Colors.white.withValues(
                                    alpha: 0.12,
                                  ),
                                  labelStyle: TextStyle(
                                    color: _selectedPhaseIndex == i
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _conseilCard(context, filtered[i], gradient[0]),
                ),
                childCount: filtered.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _conseilCard(
    BuildContext context,
    Map<String, dynamic> conseil,
    Color accent,
  ) {
    final color = conseil['color'] as Color;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(conseil['icon'] as IconData, color: color, size: 22),
          ),
          title: Text(
            conseil['title'] as String,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              _categoryLabel(conseil['category'] as String),
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          iconColor: AppColors.neutral,
          collapsedIconColor: AppColors.neutral,
          children: [
            const Divider(height: 1),
            const SizedBox(height: 16),
            Text(
              conseil['content'] as String,
              style: const TextStyle(
                fontSize: 13,
                height: 1.55,
                color: Color(0xFF444444),
              ),
            ),
            const SizedBox(height: 14),
            ...(conseil['tips'] as List<String>).map(
              (tip) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 3),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.check_rounded, size: 10, color: color),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        tip,
                        style: const TextStyle(fontSize: 12, height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _categoryLabel(String cat) {
    switch (cat) {
      case 'douleur':
        return 'Gestion douleur';
      case 'nutrition':
        return 'Nutrition';
      case 'sport':
        return 'Sport & mouvement';
      default:
        return cat;
    }
  }
}
