import 'package:flutter/material.dart';

import '../../routes/app_routes.dart';
import '../../app_theme.dart';

class PrincipalScreen extends StatelessWidget {
  const PrincipalScreen({super.key});

  Widget boton(
    BuildContext context,
    String texto,
    String descripcion,
    String ruta,
    IconData icono,
    Color iconBackground,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(13),
          onTap: () => Navigator.pushNamed(context, ruta),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 74),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: const Color(0xFFE1E5F0)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icono, color: const Color(0xFF172B55), size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          texto,
                          style: const TextStyle(
                            color: Color(0xFF172B55),
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          descripcion,
                          style: const TextStyle(
                            color: Color(0xFF26406F),
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFF1557C0),
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget seccion(String titulo, List<Widget> elementos) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.fromLTRB(13, 14, 13, 1),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: const Color(0xFF8DB0FF),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              color: Color(0xFF23406F),
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ...elementos,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF0FF),
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            constraints: const BoxConstraints(maxWidth: 390),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFF4F72F2),
                width: 2,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1A1D2C55),
                  blurRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    border: Border(
                      bottom: BorderSide(
                        color: Color(0xFFBFCBF4),
                        width: 2,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F5ED6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.account_balance_rounded,
                          color: Colors.white,
                          size: 23,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "Menú Principal",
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
                          color: const Color(0xFFF2F5FF),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFE1E6FA),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Text(
                              "8",
                              style: TextStyle(
                                color: Color(0xFF172B55),
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(width: 6),
                            Text(
                              "módulos",
                              style: TextStyle(
                                color: Color(0xFF172B55),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(13, 13, 13, 12),
                    children: [
                      Card(elevation: 0, child: Padding(padding: const EdgeInsets.all(12), child: Row(children: [
                        const Icon(Icons.palette_outlined), const SizedBox(width: 10), const Expanded(child: Text("Apariencia", style: TextStyle(fontWeight: FontWeight.w600))),
                        ValueListenableBuilder<ThemeMode>(valueListenable: temaActual, builder: (context, modo, _) => IconButton(tooltip: "Alternar modo oscuro", icon: Icon(modo == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode), onPressed: () => temaActual.value = modo == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark)),
                      ]))),
                      Card(elevation: 0, child: ListTile(leading: const Icon(Icons.people_alt_outlined), title: const Text("Créditos"), subtitle: const Text("Equipo desarrollador y colaboradores"), onTap: () => showDialog(context: context, builder: (context) => AlertDialog(title: const Text("Créditos"), content: const Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Desarrolladores", style: TextStyle(fontWeight: FontWeight.bold)), Text("Juan Quintanilla\nJunior Beleño\nJohiner Charris"), SizedBox(height: 12), Text("Colaboradores", style: TextStyle(fontWeight: FontWeight.bold)), Text("Key Rivero\nMaria Castro")]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cerrar"))])))),
                      seccion("PERSONAS Y ROLES", [
                        boton(
                          context,
                          "Registrar Persona",
                          "Datos básicos e identificación",
                          AppRoutes.personas,
                          Icons.badge_outlined,
                          const Color(0xFFE1E9FF),
                        ),
                        boton(
                          context,
                          "Registrar Aprendiz",
                          "Alta de estudiantes en formación",
                          AppRoutes.aprendiz,
                          Icons.school_outlined,
                          const Color(0xFFDDF3FE),
                        ),
                        boton(
                          context,
                          "Registrar Instructor",
                          "Docentes y especialistas",
                          AppRoutes.instructor,
                          Icons.contact_page_outlined,
                          const Color(0xFFE8EAFF),
                        ),
                      ]),
                      seccion("GESTIÓN ACADÉMICA", [
                        boton(
                          context,
                          "Registrar Curso",
                          "Programas, fichas y horarios",
                          AppRoutes.cursos,
                          Icons.menu_book_outlined,
                          const Color(0xFFD1EEE9),
                        ),
                        boton(
                          context,
                          "Registrar Matrícula",
                          "Inscripción de aprendices a cursos",
                          AppRoutes.matricula,
                          Icons.assignment_ind_outlined,
                          const Color(0xFFCCECE7),
                        ),
                        boton(
                          context,
                          "Asignar Instructor a Curso",
                          "Vinculación docente por asignatura",
                          AppRoutes.imparte,
                          Icons.groups_outlined,
                          const Color(0xFFCCECE7),
                        ),
                      ]),
                      seccion("EVALUACIÓN Y CALIFICACIONES", [
                        boton(
                          context,
                          "Registrar Evaluación",
                          "Pruebas, talleres y evidencias",
                          AppRoutes.evaluacion,
                          Icons.receipt_long_outlined,
                          const Color(0xFFFFE1DF),
                        ),
                        boton(
                          context,
                          "Registrar Nota",
                          "Calificaciones por matrícula",
                          AppRoutes.matEva,
                          Icons.subject_rounded,
                          const Color(0xFFFFE7D1),
                        ),
                      ]),
                    ],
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
