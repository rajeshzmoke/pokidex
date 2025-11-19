import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pokedex/api.dart';
import 'package:pokedex/model/pokemon.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        primaryTextTheme: GoogleFonts.quattrocentoSansTextTheme(),
      ),
      home: const Pokedex(),
    );
  }
}

class Pokedex extends StatefulWidget {
  const Pokedex({super.key});

  @override
  State<Pokedex> createState() => _PokedexState();
}

class _PokedexState extends State<Pokedex> {
  late TextEditingController _controller;
  late Api _api;
  Pokemon? _pokemon;
  bool isLoading = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: '1');
    _api = Api();
  }

  fetchPokemon() async {
    setState(() {
      isLoading = true;
    });
    await Future.delayed(const Duration(seconds: 1));
    if (_controller.text.isNotEmpty) {
      try {
        _pokemon = await _api.fetchPokemon(int.parse(_controller.text));
        _errorMessage = '';
      } catch (e) {
        setState(() {
          _errorMessage = e.toString();
        });
      }

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokedex'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                    controller: _controller,
                    enabled: true,
                    decoration: InputDecoration(
                      enabled: true,
                      hintText: 'Search Pokémon',
                      border: OutlineInputBorder(),
                    )),
              ),
              Expanded(
                child: InkWell(
                    onTap: () {
                      String query = _controller.text;
                      if (query.isNotEmpty) {
                        fetchPokemon();
                      }
                    },
                    child: Icon(Icons.search)),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          if (isLoading) CircularProgressIndicator(),
          if (_pokemon != null && !isLoading && _errorMessage.isEmpty) ...[
            Image.network(_pokemon!.imgUrl),
            Text(_pokemon!.name.toUpperCase()),
            Text(_pokemon!.id.toString()),
          ] else if (_errorMessage.isNotEmpty) ...[
            Text(_errorMessage),
            SizedBox(height: 20),
            InkWell(
              onTap: () {
                fetchPokemon();
              },
              child: Icon(Icons.refresh),
            )
          ] else
            Text('No Pokémon found'),
        ],
      ),
    );
  }
}
