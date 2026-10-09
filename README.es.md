> Idiomas: [🇺🇸 Inglés](https://github.com/LuisMiSanVe/pendingTTS_Piper_Script/blob/main/README.md) | [🇪🇸 Español](https://github.com/LuisMiSanVe/pendingTTS_Piper_Script/blob/main/README.es.md) | [🇯🇵 Japonés](https://github.com/LuisMiSanVe/pendingTTS_Piper_Script/blob/main/README.jp.md)
# 🔊 Script de Piper para TTS
[![VisualStudioCode](https://img.shields.io/badge/Visual_Studio_Code-0078D4?style=for-the-badge&logo=visual%20studio%20code&logoColor=white)](https://code.visualstudio.com/)
[![Shell](https://img.shields.io/badge/Shell_Script-121011?style=for-the-badge&logo=gnu-bash&logoColor=white)]()
[![Arch](https://img.shields.io/badge/Arch-%231793d1.svg?style=for-the-badge&logo=Arch%20Linux&logoColor=ffffff)](https://archlinux.org/)
[![Gnome](https://img.shields.io/badge/Gnome-%23ffffff.svg?style=for-the-badge&logo=GNOME&logoColor=000000)](https://www.gnome.org/)

Script de bash que usa las capacidades de **TTS** (Text-to-speech, Texto-a-voz) de Piper.

## 📝 Explicación de Tecnología
El script usa las funciones de TTS de *Piper* y *Speech Dispatcher* para un programa de consola fácil de usar para convertir tu texto a voz en tiempo real.

The script detects the words you write and reads them automatically each 3 written words, to ensure the voice model can pronunce and say the words correctly.
At the end of the phrase press `Enter` to read the words left, the field will clear and you'll be able to write another phrase.

## 📋 Prerequisitos
You need to have both [Piper](https://github.com/rhasspy/piper) and [Speech Dispatcher](https://wiki.archlinux.org/title/Speech_dispatcher) installed in order to use the script, use this command to install it: 
```
sudo pacman -S speech-dispatcher espeak-ng
```

For *Piper* I recommend using [Pied](https://pied.mikeasoft.com/), a GUI *Piper* installer, it sets everything up and even lets you select and download different voice models. 

## 🛠️ Instalación
Clone the script `tts_piper.sh` and give it execution permissions, then execute it on a terminal.

## 💻 Tecnologías usadas
- Lenguaje de programación: Shell Bash
- Probado en: [Manjaro GNOME](https://manjaro.org/)
- Librerías:
  - [Piper](https://github.com/rhasspy/piper)
  - [Speech Dispatcher](https://wiki.archlinux.org/title/Speech_dispatcher)
- Otros: [Pied](https://pied.mikeasoft.com/)
- IDE Recomendado: [VS Code](https://code.visualstudio.com/)
