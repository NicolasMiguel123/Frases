import 'package:flutter/material.dart';
import '../controllers/frase_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final FraseController _controller = FraseController();
 




  @override
    void initState() {
    super.initState();
    _controller.buscarFrase();
    setState(() {
      
    });
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF11212D),
      appBar: AppBar(
        title: const Text(
          'Frases Racionais MCs',
          style: TextStyle(
            color: Color(0xFFCCD0CF),
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF06141B),
        elevation: 0,
      ),
      body: Center(
        child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '"${_controller.labelFrase}"',
                      style: const TextStyle(
                        fontSize: 20,
                        color: Color(0xFFCCD0CF),
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '— ${_controller.labelAutor}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: Color(0xFF9BA8AB),
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: (){
                        setState(() {
                          _controller.buscarFrase();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF253745),
                        foregroundColor: const Color(0xFFCCD0CF),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Gerar Frase',
                        style: TextStyle(
                          fontSize: 15,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}