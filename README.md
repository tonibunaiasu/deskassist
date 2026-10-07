# DeskAssist by Brand Mentors

Asistență la distanță pentru echipa Brand Mentors, pe serverul nostru.

DeskAssist e o versiune cu numele și iconița Brand Mentors a [RustDesk](https://github.com/rustdesk/rustdesk) 1.5.0.
Serverul `deskassist.brandmentors.pro` și cheia lui publică sunt deja compilate în aplicație.
Colegii nu completează nimic la instalare.

## Descărcare

Fișierele sunt în pagina [Releases](../../releases):

| Platformă | Fișier |
|---|---|
| Windows | `deskassist-<versiune>-x86_64.exe` (sau `aarch64` pentru Windows pe ARM) |
| Mac cu Apple Silicon (M1–M4) | `deskassist-<versiune>-aarch64.dmg` |
| Mac cu Intel | `deskassist-<versiune>-x86_64.dmg` |
| Android | `deskassist-<versiune>-aarch64.apk` (telefoane recente) sau `armv7` (telefoane vechi) |

Aplicațiile nu sunt semnate cu certificate plătite. La prima pornire:

- **Windows** arată SmartScreen: „More info” → „Run anyway”.
- **Mac**: deschizi aplicația o dată, apoi System Settings → Privacy & Security → „Open Anyway”.
- **Android**: permiți instalarea din sursa din care ai descărcat APK-ul.

## Ce e diferit față de RustDesk

| Fișier | Schimbare |
|---|---|
| `res/custom-client.json` | Numele `DeskAssist`, serverul, cheia publică, setările de rețea ascunse |
| `src/common.rs` | Încarcă fișierul de mai sus la pornire, cu același mecanism ca un client RustDesk Pro, fără semnătură |
| `src/flutter_ffi.rs` | Încarcă aceleași setări și când serviciul Android pornește fără interfață |
| `res/`, `flutter/assets/`, `flutter/*/` | Iconițe și antet generate din logo-ul Brand Mentors |
| `flutter/macos/.../AppInfo.xcconfig` | Aplicația Mac se numește `DeskAssist.app` |
| `.github/workflows/` | Compilează doar Windows, Mac și Android; fișierele se numesc `deskassist-*` |

## Compilare

Un tag de forma `1.5.0-1` pornește compilarea pe GitHub Actions și publică fișierele în Releases.
O compilare durează aproximativ o oră.

## Actualizare la o versiune RustDesk nouă

1. Importă tag-ul nou din `rustdesk/rustdesk` peste commit-ul de import.
2. Reaplică commit-urile DeskAssist.
3. Creează un tag nou, de exemplu `1.5.1-1`.

## Licență

RustDesk e publicat sub [AGPL-3.0](LICENCE). DeskAssist păstrează aceeași licență.
Codul modificat e public în acest depozit, cum cere licența.
README-ul original e în `README-RustDesk.md`.
