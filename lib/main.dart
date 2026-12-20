import 'package:flutter/material.dart';
import 'data/ibihe_data.dart';

void main() {
  runApp(const IbiheNimirimaApp());
}

class IbiheNimirimaApp extends StatefulWidget {
  const IbiheNimirimaApp({super.key});

  @override
  State<IbiheNimirimaApp> createState() => _IbiheNimirimaAppState();
}

class _IbiheNimirimaAppState extends State<IbiheNimirimaApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<String> _reports = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Ibihe N'Imirima",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFF0277BD),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8F4),
      ),
      home: !_entered
          ? IbiheWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : IbiheMainShell(
              isKirundi: _isKirundi,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddReport: (msg) => setState(() => _reports.insert(0, msg)),
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class IbiheWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const IbiheWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF0277BD)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "IBIHE N'IMIRIMA",
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Gutahura ikirere, gukingira ibiterwa, kugaburira imiryango no kwubaka ugufashanya. »'
                        : '« Comprendre le climat, protéger nos cultures, nourrir nos familles et construire la solidarité. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Amakuru y’ikirere, impanuro z’uburimyi n’isoko y’ibiterwa, bikora no mu gihe ata interineti ihari.'
                        : 'Informations climatiques, conseils agricoles, suivi des prix et alertes communautaires, accessibles hors connexion.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.agriculture),
                label: Text(
                  rn ? 'INJIRA MU BURIMYI' : 'ACCÉDER À LA PLATEFORME',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IbiheMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<String> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onAddReport;
  final VoidCallback onBackHome;

  const IbiheMainShell({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onLanguageChanged,
    required this.onAddReport,
    required this.onBackHome,
  });

  @override
  State<IbiheMainShell> createState() => _IbiheMainShellState();
}

class _IbiheMainShellState extends State<IbiheMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      IbiheWeatherScreen(isKirundi: rn),
      IbiheCropsScreen(isKirundi: rn),
      IbiheMarketScreen(isKirundi: rn),
      IbiheReportScreen(
        isKirundi: rn,
        reports: widget.reports,
        onAddReport: widget.onAddReport,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        title: const Text("Ibihe N'Imirima", style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.cloud_outlined),
            selectedIcon: const Icon(Icons.cloud),
            label: rn ? 'Ikirere' : 'Météo',
          ),
          NavigationDestination(
            icon: const Icon(Icons.grass_outlined),
            selectedIcon: const Icon(Icons.grass),
            label: rn ? 'Imirima' : 'Cultures',
          ),
          NavigationDestination(
            icon: const Icon(Icons.storefront_outlined),
            selectedIcon: const Icon(Icons.storefront),
            label: rn ? 'Isoko' : 'Prix',
          ),
          NavigationDestination(
            icon: const Icon(Icons.report_problem_outlined),
            selectedIcon: const Icon(Icons.report_problem),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
        ],
      ),
    );
  }
}

class IbiheWeatherScreen extends StatelessWidget {
  final bool isKirundi;
  const IbiheWeatherScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE1F5FE),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn
                  ? 'Amakuru y’ikitegererezo (mode hors-ligne). Azohuzwa n’amakuru ya IGEBU.'
                  : 'Données indicatives hors-ligne (mode démo). À connecter aux bulletins officiels IGEBU.',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF01579B), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...ibiheWeatherList.map((w) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Color(0xFF0277BD)),
                        const SizedBox(width: 6),
                        Text(w.region, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                        const Spacer(),
                        Text(w.temp, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('🌧️ ${rn ? 'Imvura' : 'Probabilité de pluie'} : ${w.rainProb}',
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Text(rn ? w.summaryRn : w.summaryFr, style: const TextStyle(fontSize: 13.5, height: 1.35)),
                    const SizedBox(height: 6),
                    Text(w.source, style: const TextStyle(fontSize: 11.5, color: Colors.black45)),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}

class IbiheCropsScreen extends StatelessWidget {
  final bool isKirundi;
  const IbiheCropsScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: ibiheCropGuides.length,
      itemBuilder: (context, i) {
        final c = ibiheCropGuides[i];
        final tips = rn ? c.tipsRn : c.tipsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(c.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? c.nameRn : c.nameFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            subtitle: c.season.isNotEmpty ? Text(c.season) : null,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: tips
                      .map((t) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $t', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class IbiheMarketScreen extends StatelessWidget {
  final bool isKirundi;
  const IbiheMarketScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFFFF8E1),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn
                  ? 'Ibiciro vy’ikitegererezo (mode hors-ligne).'
                  : 'Prix indicatifs de démonstration (mode hors-ligne).',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFFE65100), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...ibiheMarketPrices.map((p) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE8F5E9),
                  child: Icon(Icons.shopping_basket, color: Color(0xFF2E7D32)),
                ),
                title: Text(rn ? p.productRn : p.productFr, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${p.market} · ${p.unit}'),
                trailing: Text(p.price, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
              ),
            )),
      ],
    );
  }
}

class IbiheReportScreen extends StatefulWidget {
  final bool isKirundi;
  final List<String> reports;
  final ValueChanged<String> onAddReport;

  const IbiheReportScreen({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onAddReport,
  });

  @override
  State<IbiheReportScreen> createState() => _IbiheReportScreenState();
}

class _IbiheReportScreenState extends State<IbiheReportScreen> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn
              ? 'MENYESHA INGWANO Y’IBITERWA CANKE IKIRERE'
              : 'SIGNALER UN PROBLÈME DE CULTURE OU CLIMAT',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF1B5E20)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _ctrl,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: rn
                ? 'Akarorero : Imvura nyinshi, udukoko mu bishimbo, inkukura...'
                : 'Ex : Maladie sur les feuilles, sécheresse, forte pluie, érosion...',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'BIKA RAPORO (HORS-LIGNE)' : 'ENREGISTRER (HORS-LIGNE)'),
          onPressed: () {
            final text = _ctrl.text.trim();
            if (text.isEmpty) return;
            widget.onAddReport(text);
            _ctrl.clear();
          },
        ),
        const SizedBox(height: 16),
        if (widget.reports.isNotEmpty)
          ...widget.reports.map((r) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.report, color: Color(0xFF2E7D32)),
                  title: Text(r, style: const TextStyle(fontSize: 13.5)),
                  subtitle: Text(rn ? 'Status : Yabitswe (hors-ligne)' : 'Statut : Enregistré en local (hors-ligne)'),
                ),
              )),
      ],
    );
  }
}
