# 68k_nano
\
オリジナルの参照先(Special Thanks to DragonBallEZ-san)：https://github.com/kyo-ta04/68k-nano

\
\
電源ONで、68K NANO モニタROMが起動。
\
 bキーで、EhBASICが起動。
\
基板本体のリセットキー押しで、68K NANOが再起動。
\
\
rom-l.bin(ODD)、rom-u.bin(EVEN) のつくりかた
\
１．make rom を実行する。
\
２．出来上がり。
\
\
(Windows 11 で make コマンドが無い場合)
\
winget install GnuWin32.Make
\
※インストール後、環境変数 Path に C:\Program Files (x86)\GnuWin32\bin を追加し、ターミナルを再起動すると使えるようになります
\
\
![68k_nano, EhBASIC](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/68k_nano/68k_nano.png)
\
![68k_nano, EhBASIC](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/68k_nano/68k_nano_asciiart.png)
\
![68k_nano, EhBASIC](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/68k_nano/68k_nano_SBC.JPG)
\
### 確認できているバグ
\
　・PRINT EXP(1) が 2.7182718... にならない(オリジナル版から存在)
\
　・LIST コマンドが暴走する。(修正後、実機での確認が必要) ⇒ バグ修正済み(GitHub Copilot Free, chat.jsonにエクスポート)
\
![68k_nano, EhBASIC](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/68k_nano/copilot_bugfixed1.jpg)
\
![68k_nano, EhBASIC](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/68k_nano/copilot_bugfixed2.jpg)
\
![68k_nano, EhBASIC](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/68k_nano/copilot_bugfixed3.jpg)
\
![68k_nano, EhBASIC](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/68k_nano/copilot_bugfixed4.jpg)
\
