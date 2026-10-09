> Languages: [🇺🇸 English](https://github.com/LuisMiSanVe/TTS_Piper_Script/blob/main/README.md) | [🇪🇸 Spanish](https://github.com/LuisMiSanVe/TTS_Piper_Script/blob/main/README.es.md) | [🇯🇵 Japanese](https://github.com/LuisMiSanVe/TTS_Piper_Script/blob/main/README.jp.md)
# 🔊 TTS Piper Script
[![VisualStudioCode](https://img.shields.io/badge/Visual_Studio_Code-0078D4?style=for-the-badge&logo=visual%20studio%20code&logoColor=white)](https://code.visualstudio.com/)
[![Shell](https://img.shields.io/badge/Shell_Script-121011?style=for-the-badge&logo=gnu-bash&logoColor=white)]()
[![Arch](https://img.shields.io/badge/Arch-%231793d1.svg?style=for-the-badge&logo=Arch%20Linux&logoColor=ffffff)](https://archlinux.org/)
[![Gnome](https://img.shields.io/badge/Gnome-%23ffffff.svg?style=for-the-badge&logo=GNOME&logoColor=000000)](https://www.gnome.org/)

Bash Script to use Piper's **TTS** (Text-to-speech) functionalities.

## 📝 Technology Explanation
The script uses *Piper*'s and *Speech Dispatcher*'s TTS functions in a easy to use console program to turn your text into real time voice.

The script detects the words you write and reads them automatically each 3 written words, to ensure the voice model can pronunce and say the words correctly.
At the end of the phrase press `Enter` to read the words left, the field will clear and you'll be able to write another phrase.

## 📋 Prerequisites
You need to have both [Piper](https://github.com/rhasspy/piper) and [Speech Dispatcher](https://wiki.archlinux.org/title/Speech_dispatcher) installed in order to use the script, use this command to install it: 
```
sudo pacman -S speech-dispatcher espeak-ng
```

For *Piper* I recommend using [Pied](https://pied.mikeasoft.com/), a GUI *Piper* installer, it sets everything up and even lets you select and download different voice models. 

## 🛠️ Setup
Clone the script `tts_piper.sh` and give it execution permissions, then execute it on a terminal.

## 💻 Technologies Used
- Programming Language: Shell Bash
- Tested OS: [Manjaro GNOME](https://manjaro.org/)
- Libraries:
  - [Piper](https://github.com/rhasspy/piper)
  - [Speech Dispatcher](https://wiki.archlinux.org/title/Speech_dispatcher)
- Other: [Pied](https://pied.mikeasoft.com/)
- Recommended IDE: [VS Code](https://code.visualstudio.com/)
