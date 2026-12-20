class IbiheWeatherCard {
  final String region;
  final String temp;
  final String rainProb;
  final String summaryFr;
  final String summaryRn;
  final String source;

  const IbiheWeatherCard({
    required this.region,
    required this.temp,
    required this.rainProb,
    required this.summaryFr,
    required this.summaryRn,
    required this.source,
  });
}

class IbiheCropGuide {
  final String id;
  final String icon;
  final String nameFr;
  final String nameRn;
  final String season;
  final List<String> tipsFr;
  final List<String> tipsRn;

  const IbiheCropGuide({
    required this.id,
    required this.icon,
    required this.nameFr,
    required this.nameRn,
    required this.season,
    required this.tipsFr,
    required this.tipsRn,
  });
}

class IbiheMarketPrice {
  final String productFr;
  final String productRn;
  final String market;
  final String price;
  final String unit;

  const IbiheMarketPrice({
    required this.productFr,
    required this.productRn,
    required this.market,
    required this.price,
    required this.unit,
  });
}

const List<IbiheWeatherCard> ibiheWeatherList = [
  IbiheWeatherCard(
    region: 'Bujumbura',
    temp: '24°C - 30°C',
    rainProb: '45 %',
    summaryFr: 'Ciel variable, averses possibles en fin de journée. Protéger les cultures sensibles.',
    summaryRn: 'Ikirere ciza ariko imvura ishobora kugwa ku mugoroba. Kingira ibiterwa.',
    source: 'Source démo hors-ligne (à connecter à IGEBU)',
  ),
  IbiheWeatherCard(
    region: 'Gitega',
    temp: '17°C - 25°C',
    rainProb: '60 %',
    summaryFr: 'Pluies modérées attendues. Bonne période pour entretenir les fossés anti-érosifs.',
    summaryRn: 'Imvura isanzwe iritezwe. Ni umwanya mwiza wo gusibura imigende irwanya inkukura.',
    source: 'Source démo hors-ligne (à connecter à IGEBU)',
  ),
  IbiheWeatherCard(
    region: 'Ngozi',
    temp: '16°C - 24°C',
    rainProb: '55 %',
    summaryFr: 'Humidité matinale. Surveiller les signes de maladies foliaires sur les haricots.',
    summaryRn: 'Ubuhehere mu gitondo. Raba neza indwara z’ibibabi ku bishimbo.',
    source: 'Source démo hors-ligne (à connecter à IGEBU)',
  ),
];

const List<IbiheCropGuide> ibiheCropGuides = [
  IbiheCropGuide(
    id: 'C1',
    icon: '🌽',
    nameFr: 'Maïs (Ibigori)',
    nameRn: 'Ibigori',
    season: 'Saison A (Sept - Oct)',
    tipsFr: [
      'Préparer le sol et apporter du compost bien décomposé avant le semis.',
      'Pratiquer le paillage pour conserver l’humidité en cas de retard des pluies.',
      'Surveiller les feuilles dès le début de la croissance et signaler tout ravageur.',
    ],
    tipsRn: [
      'Tegura isi kandi ushiremwo ifumbire imbere yo gutera.',
      'Sasa ivyatsi mu mirima kugira isi igume ibitse amazi.',
      'Raba ibibabi kandi umenyeshe mu gihe ubonye udukoko.',
    ],
  ),
  IbiheCropGuide(
    id: 'C2',
    icon: '🫘',
    nameFr: 'Haricot (Ibishimbo)',
    nameRn: 'Ibishimbo',
    season: 'Saisons A & B',
    tipsFr: [
      'Utiliser des semences adaptées au climat local et pratiquer la rotation des cultures.',
      'Éviter l’excès d’eau stagnante qui favorise la pourriture des racines.',
      'Bien sécher les grains après la récolte avant le stockage pour éviter les moisissures.',
    ],
    tipsRn: [
      'Koresha imbuto zihanganira ikirere kandi uhinduranye ibiterwa.',
      'Irinde amazi yitsindagira mu mirima kuko abora imizi.',
      'Anika neza ibishimbo imbere yo kubibika kugira ntibisurumbwe.',
    ],
  ),
  IbiheCropGuide(
    id: 'C3',
    icon: '🌿',
    nameFr: 'Techniques face au climat',
    nameRn: 'Ubuhinga bw’ikirere',
    season: 'Toutes saisons',
    tipsFr: [
      'Agroforesterie : planter des arbres utiles pour protéger les sols et retenir l’eau.',
      'Fossés anti-érosifs : freiner le ruissellement sur les pentes lors des fortes pluies.',
      'Compostage collectif : améliorer la fertilité des sols à moindre coût.',
    ],
    tipsRn: [
      'Gutera ibiti mu mirima kugira isi ntigende kandi igume ibitse amazi.',
      'Guca imigende irwanya inkukura ku misozi.',
      'Gukora ifumbire hamwe kugira imirima irumbuke neza.',
    ],
  ),
];

const List<IbiheMarketPrice> ibiheMarketPrices = [
  IbiheMarketPrice(
    productFr: 'Haricot sec',
    productRn: 'Ibishimbo vyumye',
    market: 'Gitega (Démo)',
    price: '3 500 FBU',
    unit: '1 kg',
  ),
  IbiheMarketPrice(
    productFr: 'Maïs grain',
    productRn: 'Ibigori',
    market: 'Ngozi (Démo)',
    price: '1 800 FBU',
    unit: '1 kg',
  ),
  IbiheMarketPrice(
    productFr: 'Farine de manioc',
    productRn: 'Ifu y’imyumbati',
    market: 'Bujumbura (Démo)',
    price: '2 400 FBU',
    unit: '1 kg',
  ),
];
