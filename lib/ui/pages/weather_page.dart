// Página: WeatherPage
// Mudança: Substitui a tela inteira do arquivo original por uma página limpa
// que usa os componentes (átomos, moléculas e organismo).

import 'package:flutter/material.dart';
import '../molecules/action_buttons.dart';
import '../organisms/weather_card.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  String _cityName = 'São Paulo';
  double _temperature = 25.0;
  String _weatherDescription = 'Ensolarado';
  String _weatherIcon = '☀️';
  bool _isLoading = false;

  void _fetchWeather() {
    setState(() => _isLoading = true);
    // Simulação de API (igual ao original)
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _cityName = 'Rio de Janeiro';
        _temperature = 28.5;
        _weatherDescription = 'Chuva leve';
        _weatherIcon = '🌧️';
        _isLoading = false;
      });
    });
  }

  void _searchCity() {
    // Aqui poderíamos abrir um diálogo; por enquanto só troca a cidade
    setState(() {
      _cityName = 'Curitiba';
      _temperature = 18.2;
      _weatherDescription = 'Nublado';
      _weatherIcon = '☁️';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App do Clima'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  WeatherCard(
                    city: _cityName,
                    temperature: _temperature,
                    description: _weatherDescription,
                    icon: _weatherIcon,
                  ),
                  const SizedBox(height: 40),
                  ActionButtons(
                    onRefresh: _fetchWeather,
                    onSearchCity: _searchCity,
                  ),
                ],
              ),
      ),
    );
  }
}
