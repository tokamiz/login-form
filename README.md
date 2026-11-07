# Login Form

## Vollständiges Login-Formular mit Validierung und UI-Features

Entwickle ein vollständiges Login-Formular mit **E-Mail** und **Passwort** Eingabefeldern,
**TextEditingController**, **Validierung**, verbessertem **Design** und **Passwort-Sichtbarkeit Toggle**.
Das Formular soll benutzerfreundlich sein und entsprechendes Feedback geben.


- Erstelle die Basis-Struktur des Login-Formulars:

- Erstelle ein StatefulWidget namens `LoginScreen`
- AppBar mit Titel "Login"
- Padding von 16.0 rundum
- Column mit zwei TextFields für E-Mail und Passwort
- Konfiguriere das E-Mail TextField mit labelText: "E-Mail", hintText: "deine@email.com", prefixIcon: Icons.email, keyboardType: TextInputType.emailAddress und OutlineInputBorder
- Konfiguriere das Passwort TextField mit labelText: "Passwort", hintText: "Dein Passwort", prefixIcon: Icons.lock, obscureText: true und OutlineInputBorder


- Implementiere TextEditingController und Login-Button:

- Erstelle zwei TextEditingController als Klassenvariablen (emailController und passwordController)
- Weise die Controller den entsprechenden TextFields zu
- Füge einen ElevatedButton unter den TextFields hinzu mit Text "Anmelden"
- Der Button soll die eingegebenen Werte in der Konsole ausgeben
- Implementiere die dispose() Methode für beide Controller
- Vollständige Breite mit SizedBox.expand oder Container


- Implementiere Validierung und Feedback:

- Erstelle eine Methode `validateAndLogin()` die prüft ob die Felder ausgefüllt sind
- Implementiere einfache E-Mail Validierung (prüfe ob "@" Zeichen enthalten ist)
- Zeige entsprechende Fehlermeldungen als SnackBar bei ungültigen Eingaben
- Bei erfolgreichem Login: Zeige "Login erfolgreich!" SnackBar, leere beide Eingabefelder und gib Login-Daten in der Konsole aus


- Erweitere UI mit Design-Verbesserungen und Passwort-Toggle:

- Verbessere das Layout mit SizedBox(height: 16) zwischen Elementen, zentriere das Formular und begrenze die Breite
- Füge einen "Passwort vergessen?" TextButton unter dem Login-Button hinzu (rechtsbündig)
- Erstelle einen "Noch kein Konto? Registrieren" Bereich mit Row, Text und TextButton (zentriert am unteren Rand)
- Implementiere Passwort-Sichtbarkeit Toggle mit bool Variable `isPasswordVisible`, suffixIcon im Passwort TextField und entsprechender setState() Logik


## Abgabe

Pushe deine Lösung in dieses Repository und warte auf Feedback im Feedback PR.
