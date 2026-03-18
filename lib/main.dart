import 'package:flutter/material.dart';

void main() {
  runApp(const FlutterTripsApp());
}

class FlutterTripsApp extends StatelessWidget {
  const FlutterTripsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlutterTrips',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
        ),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: ThemeMode.system,

      home: const TelaDestinos(),
    );
  }
}

class TelaDestinos extends StatefulWidget {
  const TelaDestinos({super.key});

  @override
  State<TelaDestinos> createState() => _TelaDestinosState();
}

class _TelaDestinosState extends State<TelaDestinos> {

  final _formKey = GlobalKey<FormState>();
  final _itemController = TextEditingController();

  List<String> checklistViagem = [
    "Passaporte",
    "Passagens Aéreas"
  ];

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  void _adicionarItem() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        checklistViagem.add(_itemController.text);
      });

      _itemController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Item adicionado à mala!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FlutterTrips"),
        centerTitle: true,
      ),

      body: ListView(
  children: [

    /// 📍 DESTINOS
    const TravelCard(
      cidade: "Fortaleza",
      pais: "Ceará",
      descricao:
          "Fortaleza é famosa por suas praias, clima quente e vida noturna animada.",
      imagem: "assets/images/fortaleza.jpg",
    ),

    const TravelCard(
      cidade: "Santiago",
      pais: "Chile",
      descricao:
          "Santiago é cercada pela Cordilheira dos Andes e mistura modernidade com tradição.",
      imagem: "assets/images/santiago.jpg",
    ),

    const TravelCard(
      cidade: "Miami",
      pais: "Florida",
      descricao:
          "Miami é conhecida por suas praias, cultura vibrante e arquitetura Art Déco.",
      imagem: "assets/images/miami.jpg",
    ),

    /// 🧳 CHECKLIST
    const SizedBox(height: 20),

    const Center(
      child: Text(
        "🧳 Checklist de Viagem",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),

    const SizedBox(height: 10),

    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      child: Form(
        key: _formKey,

        child: Row(
          children: [

            Expanded(
              child: TextFormField(
                controller: _itemController,

                decoration: const InputDecoration(
                  labelText: 'Adicionar item...',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.luggage),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Digite um item!';
                  }
                  return null;
                },
              ),
            ),

            const SizedBox(width: 10),

            ElevatedButton(
              onPressed: _adicionarItem,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),

    const SizedBox(height: 10),

    /// 📋 LISTA
    ListView.builder(
      itemCount: checklistViagem.length,
      shrinkWrap: true, // 🔥 ESSENCIAL
      physics: const NeverScrollableScrollPhysics(), // 🔥 ESSENCIAL

      itemBuilder: (context, index) {
        final item = checklistViagem[index];

        return Dismissible(
          key: ValueKey(item),

          background: Container(
            color: Colors.red,
            padding: const EdgeInsets.only(right: 20),
            alignment: Alignment.centerRight,
            child: const Icon(Icons.delete, color: Colors.white),
          ),

          onDismissed: (direction) {
            setState(() {
              checklistViagem.removeAt(index);
            });
          },

          child: ListTile(
            leading: const Icon(Icons.check_circle_outline),
            title: Text(item),
          ),
        );
      },
    ),

    const SizedBox(height: 20),
  ],
),
    );
  }
}

class TravelCard extends StatefulWidget {

  final String cidade;
  final String pais;
  final String descricao;
  final String imagem;

  const TravelCard({
    super.key,
    required this.cidade,
    required this.pais,
    required this.descricao,
    required this.imagem,
  });

  @override
  State<TravelCard> createState() => _TravelCardState();
}

class _TravelCardState extends State<TravelCard> {

  bool isFavorito = false;
  bool jaVisitou = false;

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            blurRadius: 6,
            color: Colors.black26,
          )
        ],
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),

        child: Stack(
          children: [

            Image.asset(
              widget.imagem,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: Icon(
                  isFavorito ? Icons.favorite : Icons.favorite_border,
                  color: isFavorito ? Colors.red : Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    isFavorito = !isFavorito;
                  });
                },
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,

              child: Container(
                padding: const EdgeInsets.all(10),
                color: Colors.black54,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "${widget.cidade}, ${widget.pais}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      widget.descricao,
                      style: const TextStyle(color: Colors.white),
                    ),

                    Row(
                      children: [
                        const Text("Já visitei",
                            style: TextStyle(color: Colors.white)),
                        const Spacer(),
                        Switch(
                          value: jaVisitou,
                          onChanged: (v) {
                            setState(() {
                              jaVisitou = v;
                            });
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}