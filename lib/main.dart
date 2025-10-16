import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taller2_c2/widgets.dart';
import 'package:taller2_c2/perfil.dart';

//Rutas
void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => const PantallaPrincipal(),
        "/perfil": (context) => const PantallaPerfil(),
      },
    ),
  );
}

//Pantalla Principal
class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // ignore: avoid_unnecessary_containers
                    Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Titulo: Saludo
                          Text(
                            "Hi Smith",
                            style: GoogleFonts.montserrat(
                              fontSize: 39,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Let´s check your activity",
                            style: GoogleFonts.montserrat(fontSize: 28),
                          ),
                        ],
                      ),
                    ),
                    //Foto De Perfil
                    SizedBox(
                      height: 110,
                      width: 110,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, "/perfil");
                        },
                        child: Image.asset("assets/images/Foto_Perfil.png"),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 50),
                //Tarjeta Resumen
                //1. In Progress
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //3. Finished
                    Container(
                      width: MediaQuery.of(context).size.width * 0.44,
                      height: MediaQuery.of(context).size.height * 0.35,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(127, 158, 158, 158),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Container(
                        padding: EdgeInsets.only(bottom: 60),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              "Finished",
                              style: TextStyle(
                                fontSize: 50,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "12",
                              style: GoogleFonts.montserrat(
                                fontSize: 100,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Completed",
                              style: GoogleFonts.montserrat(
                                fontSize: 35,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        TarjetaResumen(
                          titulo: "In progress",
                          contador: 2,
                          descripcion: "Workouts",
                          width: 0.44,
                          height: 0.167,
                          colorfondo: const Color.fromARGB(127, 158, 158, 158),
                        ),
                        //2. Time Spent
                        SizedBox(height: 20),
                        TarjetaResumen(
                          titulo: "Time Spent",
                          contador: 62,
                          descripcion: "Minutes",
                          width: 0.44,
                          height: 0.167,
                          colorfondo: const Color.fromARGB(127, 158, 158, 158),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          //Titulo: Discover New Workouts
          Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Discover new workouts",
              style: GoogleFonts.montserrat(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          //Tarjetas De Scroll Horizontal
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.17,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(left: 10),
              children: [
                //Cardio
                TarjetaWorkout(
                  titulo: "Cardio",
                  cantidadejercicio: 10,
                  cantidadminutos: 50,
                  width: 0.68,
                  height: 0.15,
                  colorfondo: const Color.fromARGB(255, 118, 157, 216),
                  imagen: "assets/images/Persona_Corriendo.png",
                ),
                //Arms
                TarjetaWorkout(
                  titulo: "Arms",
                  cantidadejercicio: 6,
                  cantidadminutos: 35,
                  width: 0.68,
                  height: 0.15,
                  colorfondo: Color.fromARGB(255, 255, 209, 111),
                  imagen: "assets/images/Brazo.png",
                ),
                //Legs
                TarjetaWorkout(
                  titulo: "Legs",
                  cantidadejercicio: 8,
                  cantidadminutos: 40,
                  width: 0.68,
                  height: 0.15,
                  colorfondo: const Color.fromARGB(255, 172, 135, 197),
                  imagen: "assets/images/Pierna.png",
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          //Titulo: Keep The Progress!
          Container(
            alignment: Alignment.center,
            margin: EdgeInsets.only(bottom: 30),
            child: Text(
              "Keep The Progress!",
              style: GoogleFonts.montserrat(
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
