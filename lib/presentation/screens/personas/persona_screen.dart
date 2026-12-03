import 'package:flutter/material.dart';

import '../../../core/services/persona_service.dart';

class PersonaRegistroScreen extends StatefulWidget {
  const PersonaRegistroScreen({super.key});

  @override
  State<PersonaRegistroScreen> createState() => _PersonaRegistroScreenState();
}

class _PersonaRegistroScreenState extends State<PersonaRegistroScreen> {
  TextEditingController cPriNombre = TextEditingController();
  TextEditingController cSegNombre = TextEditingController();
  TextEditingController cPriApellido = TextEditingController();
  TextEditingController cSegApellido = TextEditingController();
  TextEditingController cDocumento = TextEditingController();

  bool loading = false;
 
  void registrar() async {
    setState(() => loading = true);

    try {
      final resp = await personaService.registrar({
        "pri_nombre": cPriNombre.text,
        "seg_nombre": cSegNombre.text,
        "pri_apellido": cPriApellido.text,
        "seg_apellido": cSegApellido.text,
        "documento": int.parse(cDocumento.text),
      });

      mostrarMensaje(resp);
    } catch (e) {
      mostrarMensaje("Error al registrar usuario: $e");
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
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            color: Color(0xFF1E3A67),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controlador,
          keyboardType: teclado,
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
            prefixIcon: titulo == "Documento"
                ? const Icon(
                    Icons.badge_outlined,
                    color: Color(0xFF7287A8),
                    size: 22,
                  )
                : null,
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
                          "Registrar Usuario",
                          style: TextStyle(
                            color: Color(0xFF172B55),
                            fontSize: 20,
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
                          color: const Color(0xFFF1F4FF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "Personas",
                          style: TextStyle(
                            color: Color(0xFF2B4A80),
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
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Datos de la persona",
                                      style: TextStyle(
                                        color: Color(0xFF244A83),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      "Completa los nombres, apellidos y\ndocumento para crear el registro.",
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
                              const SizedBox(width: 8),
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE1E9FF),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.person_add_alt_1_outlined,
                                  color: Color(0xFF244A83),
                                  size: 24,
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
                                titulo: "Primer Nombre",
                                controlador: cPriNombre,
                                placeholder: "Ej. Mateo",
                              ),
                              const SizedBox(height: 14),
                              campoTexto(
                                titulo: "Segundo Nombre",
                                controlador: cSegNombre,
                                placeholder: "Ej. Andrés (opcional)",
                              ),
                              const SizedBox(height: 14),
                              campoTexto(
                                titulo: "Primer Apellido",
                                controlador: cPriApellido,
                                placeholder: "Ej. Gómez",
                              ),
                              const SizedBox(height: 14),
                              campoTexto(
                                titulo: "Segundo Apellido",
                                controlador: cSegApellido,
                                placeholder: "Ej. Salazar",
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
                            titulo: "Documento",
                            controlador: cDocumento,
                            placeholder: "Ej. 1024589310",
                            teclado: TextInputType.number,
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
                                        const Color(0xFF2454D7),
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
