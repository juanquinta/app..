import 'package:flutter/material.dart';

import '../../../core/services/curso_service.dart'; // Asegúrate de tener este servicio creado

class CursoRegistroScreen extends StatefulWidget {
  const CursoRegistroScreen({super.key});

  @override
  State<CursoRegistroScreen> createState() => _CursoRegistroScreenState();
}

class _CursoRegistroScreenState extends State<CursoRegistroScreen> {
  TextEditingController cNombre = TextEditingController();
  TextEditingController cCodigo = TextEditingController();
  TextEditingController cDuracion = TextEditingController();
  TextEditingController cCosto = TextEditingController();
  TextEditingController cDescripcion = TextEditingController();

  bool loading = false;

  void registrar() async {
    setState(() => loading = true);

    try {
      final resp = await cursoService.registrar({
        "nombre": cNombre.text,
        "codigo": int.parse(cCodigo.text),
        "duracion": int.parse(cDuracion.text),
        "costo": double.parse(cCosto.text),
        "descripcion": cDescripcion.text,
      });

      mostrarMensaje(resp);
    } catch (e) {
      mostrarMensaje("Error al registrar curso: $e");
    }

    setState(() => loading = false);
  }

  void mostrarMensaje(String msg) {
    final esError = msg.toLowerCase().contains('error');
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(esError ? Icons.error_outline : Icons.check_circle_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(child: Text(esError ? msg : 'Registrado correctamente')),
          ],
        ),
        backgroundColor: esError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget campoTexto({
    required String titulo,
    required TextEditingController controlador,
    required String placeholder,
    TextInputType? teclado,
    IconData? icono,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            color: Color(0xFF1E3A67),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controlador,
          keyboardType: teclado,
          maxLines: maxLines,
          style: const TextStyle(
            color: Color(0xFF172B55),
            fontSize: 15,
          ),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: const TextStyle(
              color: Color(0xFF7F93B5),
              fontSize: 15,
            ),
            prefixIcon: icono == null
                ? null
                : Icon(
                    icono,
                    color: const Color(0xFF7287A8),
                    size: 22,
                  ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 15,
              vertical: maxLines > 1 ? 16 : 18,
            ),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFCBD6E8),
                width: 1.2,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFF2458E8),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF0FF),
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            constraints: const BoxConstraints(maxWidth: 390),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFBFD0F5),
                width: 1,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x140F285A),
                  blurRadius: 12,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  height: 68,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(14),
                    ),
                    border: Border(
                      bottom: BorderSide(
                        color: Color(0xFFDDE4F2),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF172B55),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          "Registrar Curso",
                          style: TextStyle(
                            color: Color(0xFF172B55),
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDDF8EE),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "Académica",
                          style: TextStyle(
                            color: Color(0xFF23705D),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(14, 22, 14, 16),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5FF),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFBBD0FF),
                              width: 1.2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFCCECE7),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.menu_book_outlined,
                                  color: Color(0xFF245C58),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Nuevo programa o ficha",
                                      style: TextStyle(
                                        color: Color(0xFF244A83),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      "Configura el nombre, código, duración,\ncosto y descripción del curso.",
                                      style: TextStyle(
                                        color: Color(0xFF31558F),
                                        fontSize: 13,
                                        height: 1.45,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F9FC),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFBFD0F5),
                              width: 1.2,
                            ),
                          ),
                          child: Column(
                            children: [
                              campoTexto(
                                titulo: "Nombre del Curso",
                                controlador: cNombre,
                                placeholder: "Ej. Desarrollo de Aplicaciones Móviles",
                                icono: Icons.school_outlined,
                              ),
                              const SizedBox(height: 14),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: campoTexto(
                                      titulo: "Código",
                                      controlador: cCodigo,
                                      placeholder: "Ej. 284710",
                                      teclado: TextInputType.number,
                                      icono: Icons.tag_rounded,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: campoTexto(
                                      titulo: "Duración (Horas/Días)",
                                      controlador: cDuracion,
                                      placeholder: "Ej. 120",
                                      teclado: TextInputType.number,
                                      icono: Icons.schedule_outlined,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              campoTexto(
                                titulo: "Costo",
                                controlador: cCosto,
                                placeholder: "Ej. 450000.00",
                                teclado: const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                icono: Icons.payments_outlined,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F9FC),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFBFD0F5),
                              width: 1.2,
                            ),
                          ),
                          child: campoTexto(
                            titulo: "Descripción",
                            controlador: cDescripcion,
                            placeholder:
                                "Describe los objetivos, competencias o\nrequisitos principales del curso.",
                            maxLines: 3,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: loading
                              ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                              : ElevatedButton(
                                  onPressed: registrar,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color(0xFF147B72),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.add_circle_outline,
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "Registrar Curso",
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
