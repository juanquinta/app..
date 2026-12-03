import 'package:flutter/material.dart';

import '../../../core/services/matricula_service.dart';

class MatriculaRegistroScreen extends StatefulWidget {
  const MatriculaRegistroScreen({super.key});

  @override
  State<MatriculaRegistroScreen> createState() =>
      _MatriculaRegistroScreenState();
}

class _MatriculaRegistroScreenState extends State<MatriculaRegistroScreen> {
  TextEditingController cEstado = TextEditingController();
  TextEditingController cFechaInscripcion = TextEditingController();
  TextEditingController cAprId = TextEditingController();
  TextEditingController cCurId = TextEditingController();

  bool loading = false;

  void registrar() async {
    setState(() => loading = true);

    try {
      final resp = await matriculaService.registrar({
        "estado": cEstado.text,
        "fecha_inscripcion":
            cFechaInscripcion.text, // Formato esperado: YYYY-MM-DD
        "apr_id": int.parse(cAprId.text),
        "cur_id": int.parse(cCurId.text),
      });

      mostrarMensaje(resp);
    } catch (e) {
      mostrarMensaje("Error al registrar matrícula: $e");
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
          readOnly: titulo.toLowerCase().contains("fecha"),
          onTap: titulo.toLowerCase().contains("fecha") ? () async {
            final inicial = DateTime.tryParse(controlador.text) ?? DateTime.now();
            final fecha = await showDatePicker(context: context, initialDate: inicial, firstDate: DateTime(1900), lastDate: DateTime(2100));
            if (fecha != null) controlador.text = "${fecha.year}-${fecha.month.toString().padLeft(2, '0')}-${fecha.day.toString().padLeft(2, '0')}";
          } : null,
          controller: controlador,
          keyboardType: teclado,
          style: const TextStyle(
            color: Color(0xFF172B55),
            fontSize: 15,
          ),
          decoration: InputDecoration(
            suffixIcon: titulo.toLowerCase().contains("fecha") ? const Icon(Icons.calendar_month) : null,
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
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 18,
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
                          "Registrar Matrícula",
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
                                  Icons.assignment_ind_outlined,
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
                                      "Inscripción a curso",
                                      style: TextStyle(
                                        color: Color(0xFF244A83),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      "Registra el estado, la fecha y vincula al\naprendiz con el curso.",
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
                                titulo: "Estado (ej. Activa)",
                                controlador: cEstado,
                                placeholder: "Ej. Activa",
                                icono: Icons.settings_outlined,
                              ),
                              const SizedBox(height: 14),
                              campoTexto(
                                titulo:
                                    "Fecha de Inscripción (YYYY-MM-DD)",
                                controlador: cFechaInscripcion,
                                placeholder: "Ej. 2026-11-19",
                                icono: Icons.calendar_month_outlined,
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
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: campoTexto(
                                  titulo: "ID Aprendiz (APR_ID)",
                                  controlador: cAprId,
                                  placeholder: "Ej. 305",
                                  teclado: TextInputType.number,
                                  icono: Icons.badge_outlined,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: campoTexto(
                                  titulo: "ID Curso (CUR_ID)",
                                  controlador: cCurId,
                                  placeholder: "Ej. 108",
                                  teclado: TextInputType.number,
                                  icono: Icons.menu_book_outlined,
                                ),
                              ),
                            ],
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
                                        "Registrar",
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