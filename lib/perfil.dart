import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taller2_c2/widgets.dart';

//Pantalla Perfil
class PantallaPerfil extends StatelessWidget {
  const PantallaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            //Foto De Perfil
            // ignore: avoid_unnecessary_containers
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 250,
                  width: 250,
                  child: Image.asset("assets/images/Foto_Perfil_Chica.png"),
                ),
                SizedBox(
                  height: 250,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      //Titulo: Nombre Y Apellido
                      Text(
                        "Jane Chao",
                        style: GoogleFonts.montserrat(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 18),
                      Text(
                        "iOS Developer",
                        style: GoogleFonts.montserrat(fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            //Descripción
            SizedBox(height: 20),
            Text(
              "In love with Swift running a Swift tutorial channel, hoping to bring more people into the wonderful world of coding.",
              textAlign: TextAlign.justify,
              style: GoogleFonts.montserrat(fontSize: 23),
            ),
            SizedBox(height: 32),
            //Botón De Contacto
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 45,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 192, 137, 115),
                ),
                child: Text(
                  "Contact Me",
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            //Skills
            SizedBox(height: 15),
            Text(
              "Skills",
              style: GoogleFonts.montserrat(
                fontSize: 32.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Row(
                    children: [
                      //Python
                      Column(
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            margin: const EdgeInsets.symmetric(horizontal: 21),
                            child: Image.asset(
                              "assets/images/icons/Python.png",
                            ),
                          ),
                          Text("python", style: TextStyle(fontSize: 23)),
                        ],
                      ),
                      //Swift
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 21),
                            width: 70,
                            height: 70,
                            child: Image.asset("assets/images/icons/Swift.png"),
                          ),
                          Text("Swift", style: TextStyle(fontSize: 23)),
                        ],
                      ),
                      //MySQL
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 21),
                            width: 70,
                            height: 70,
                            child: Image.asset("assets/images/icons/MySQL.png"),
                          ),
                          Text("mySQL", style: TextStyle(fontSize: 23)),
                        ],
                      ),
                      //xd
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 21),
                            width: 70,
                            height: 70,
                            child: Image.asset("assets/images/icons/xd.png"),
                          ),
                          Text("xd", style: TextStyle(fontSize: 23)),
                        ],
                      ),
                      //HTML
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 21),
                            width: 70,
                            height: 70,
                            child: Image.asset("assets/images/icons/HTML.png"),
                          ),
                          Text("HTML", style: TextStyle(fontSize: 23)),
                        ],
                      ),
                      //CSS
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 21),
                            width: 70,
                            height: 70,
                            child: Image.asset("assets/images/icons/CSS.png"),
                          ),
                          Text("CSS", style: TextStyle(fontSize: 23)),
                        ],
                      ),
                      //JavaScript
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 21),
                            width: 70,
                            height: 70,
                            child: Image.asset(
                              "assets/images/icons/JavaScript.png",
                            ),
                          ),
                          Text("JavaScript", style: TextStyle(fontSize: 23)),
                        ],
                      ),
                      //Git
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 21),
                            width: 70,
                            height: 70,
                            child: Image.asset("assets/images/icons/Git.png"),
                          ),
                          Text("Git", style: TextStyle(fontSize: 23)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Experience",
              style: GoogleFonts.montserrat(
                fontSize: 32.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            //Content Experiences
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.24,
              child: ListView(
                padding: EdgeInsets.only(top: 0),
                scrollDirection: Axis.vertical,
                children: [
                  //Experiencia
                  Experiencia(
                    year: 2022,
                    cargo: "Swift Content Creator",
                    empresa: "ChaoCode",
                  ),
                  Experiencia(
                    year: 2021,
                    cargo: "App Developer",
                    empresa: "JC Studio",
                  ),
                  Experiencia(
                    year: 2019,
                    cargo: "PC Software Developer",
                    empresa: "Nebulous Software",
                  ),
                  Experiencia(
                    year: 2017,
                    cargo: "Web Developer",
                    empresa: "Web OS",
                  ),
                  Experiencia(
                    year: 2014,
                    cargo: "Videogame Developer",
                    empresa: "PixelWorld",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
