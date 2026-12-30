import 'package:flutter/material.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';

class InstruccionesPage extends StatelessWidget {
  const InstruccionesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDarkMode ? Colors.white : Colors.black;

    final steps = <(String, String)>[
      (
        l10n?.instrStep1Title ?? 'Paso 1: Ingresa los datos del usuario',
        l10n?.instrStep1Body ??
            'En la pantalla principal, ingresa el nombre del usuario que recibirá la receta. Asegúrate de escribir el nombre completo y correcto del paciente.',
      ),
      (
        l10n?.instrStep2Title ?? 'Paso 2: Agrega el medicamento',
        l10n?.instrStep2Body ??
            'En el campo "Nombre del medicamento", escribe el nombre del medicamento que se recetará. Puedes ingresar el nombre comercial o el nombre genérico del medicamento.',
      ),
      (
        l10n?.instrStep3Title ?? 'Paso 3: Selecciona la hora de toma',
        l10n?.instrStep3Body ??
            'Toca el campo "Hora de tomar el medicamento". Se abrirá un selector de tiempo. Ajusta la hora y los minutos en que el paciente debe tomar el medicamento.',
      ),
      (
        l10n?.instrStep4Title ?? 'Paso 4: Elige el número de dosis',
        l10n?.instrStep4Body ??
            'En el menú desplegable "Número de dosis", selecciona la cantidad de veces al día que el paciente debe tomar el medicamento. Las opciones disponibles generalmente van desde 1 hasta 10 dosis.',
      ),
      (
        l10n?.instrStep5Title ?? 'Paso 5: Revisa y confirma',
        l10n?.instrStep5Body ??
            'Revisa cuidadosamente todos los datos ingresados: nombre del usuario, nombre del medicamento, hora de toma y número de dosis. Asegúrate de que toda la información sea correcta y completa.',
      ),
      (
        l10n?.instrStep6Title ?? 'Paso 6: Agrega la receta',
        l10n?.instrStep6Body ??
            'Presiona el botón "Agregar". La aplicación validará la información ingresada. Si todo está correcto, se mostrará un mensaje de confirmación indicando que la receta se ha agregado correctamente. La nueva receta se guardará y estará disponible para su consulta en la sección de recetas de la aplicación.',
      ),
    ];

    return Scaffold(
      appBar: ModernAppBar(
        child: AppBar(
          centerTitle: true,
          title: Text(l10n?.helpHowToUseTitle ?? '¿Cómo usar la aplicación?'),
        ),
      ),
      body: ModernContentFade(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (var i = 0; i < steps.length; i++) ...[
                  Text(
                    steps[i].$1,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    steps[i].$2,
                    style: TextStyle(color: textColor, height: 1.45),
                  ),
                  if (i < steps.length - 1) const SizedBox(height: 20),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
