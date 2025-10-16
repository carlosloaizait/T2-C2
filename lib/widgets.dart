import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

//------------------ Pantalla Principal
//Tarjeta Sección NeW Workouts
class TarjetaWorkout extends StatelessWidget {
  final String titulo;
  final int cantidadejercicio;
  final int cantidadminutos;
  final String imagen;
  final double width;
  final double height;
  final Color colorfondo;

  const TarjetaWorkout({
    super.key,
    required this.titulo,
    required this.cantidadejercicio,
    required this.cantidadminutos,
    required this.imagen,
    required this.width,
    required this.height,
    required this.colorfondo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * width,
      height: MediaQuery.of(context).size.height * height,
      margin: EdgeInsetsDirectional.symmetric(horizontal: 10),
      padding: EdgeInsets.only(top: 10, bottom: 10, left: 15),
      decoration: BoxDecoration(
        color: colorfondo,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "$cantidadejercicio",
                    style: GoogleFonts.montserrat(
                      fontSize: 35,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Exercises",
                    style: GoogleFonts.montserrat(
                      fontSize: 35,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "$cantidadminutos",
                    style: GoogleFonts.montserrat(
                      fontSize: 35,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Minutes",
                    style: GoogleFonts.montserrat(
                      fontSize: 35,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 140, width: 140, child: Image.asset(imagen)),
        ],
      ),
    );
  }
}

//Tarjeta Sección Resumen
class TarjetaResumen extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final int contador;
  final double width;
  final double height;
  final Color colorfondo;

  const TarjetaResumen({
    super.key,
    required this.titulo,
    required this.descripcion,
    required this.contador,
    required this.width,
    required this.height,
    required this.colorfondo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * width,
      height: MediaQuery.of(context).size.height * height,
      decoration: BoxDecoration(
        color: colorfondo,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: TextStyle(fontSize: 33, fontWeight: FontWeight.bold),
            ),
            Container(
              margin: EdgeInsets.only(right: 10),
              child: Row(
                children: [
                  Text(
                    "$contador",
                    style: GoogleFonts.montserrat(
                      fontSize: 70,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 15),
                  Text(
                    descripcion,
                    style: GoogleFonts.montserrat(
                      fontSize: 22,
                      color: const Color.fromARGB(255, 255, 255, 255),
                      fontWeight: FontWeight.bold,
                    ),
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

//------------------ Pantalla Perfil
//Contenido Experiencia
class Experiencia extends StatelessWidget {
  final int year;
  final String cargo;
  final String empresa;

  const Experiencia({
    super.key,
    required this.year,
    required this.cargo,
    required this.empresa,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      margin: EdgeInsets.only(bottom: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$year",
            style: TextStyle(
              fontSize: 25,
              color: const Color.fromARGB(125, 0, 0, 0),
            ),
          ),
          Text(
            cargo,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
          ),
          Text(
            empresa,
            style: TextStyle(
              fontSize: 30,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
          ),
        ],
      ),
    );
  }
}
