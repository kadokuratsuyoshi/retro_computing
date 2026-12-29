# FPGA_EBAZ4205_Arcade
\
オリジナルの参照先(Special Thanks to pinballwizz-san)：https://github.com/pinballwizz/ZYNQ-Arcade
\
\
１．Vivado環境
\
　　2202.2 をインストール
\
　　AMD Unified Installer 2022.2: Windows Self Extracting Web Installer, 209.60MB
\
https://www.amd.com/en/support/downloads/adaptive-socs-and-fpgas/development-tools/2022-2.html
\
\
２．l_chika.bit ファイル生成
\
　　\l_chika\l_chika.runs\impl_1\l_chika.bit
\
\
３．TFカードにコピー (** == 00～31)
\
    \game_**\l_chika.bit
\
\
４．TFカードをEBAZ4205にセットして、RESETボタンを押してリスタート
\
\
・I/F基板の部品実装時、DATA 1, DATA 2, DATA 3 コネクタ3ケのはんだづけに要注意
\
　（はんだづけ次第でコネクタが奥まで入らず接触不良になる場合あり）
\
\
・gamesのBitstream作成時の注意点
\
　*.xprで、Vivadoを起動
\
　上側のメニューのReportsから、Report IP Status を選択
\
　下側枠に IP Status のタブが開く。全チェックして、Upgrade Selectedボタンを押す
\
　Up grade completedが表示 -> Generate ボタンを押す
\
　下側枠の「Return」文字を押して表示を更新させる
\
　左側のFlow Navigator から、Run Synthesisを右クリックでSettingを開く
\
　Settingが開く
\
　Settings -> Incremental synthesis 右側の「...]を押して、
\
　ラジオボタンの、「Disable incremental synthesis」を選択してチェックを入れる -> OK -> OK
\
　左側のFlow Navigato の「Run Synthesis」を左クリックして実行する
\
　ポップアップ画面が出て、「Run Implementation」 を 「OK」 して実行
\
　ポップアップ画面が出て、「Generate Bitstream」 を選択 「OK」 して実行
\
　*.runs > impl_1 > *.bit ファイルが生成される
\
　TFカードの任意のgame_**フォルダに配置する　
\
　（make_prom_*.bat は中身(フォルダ名修正、ファイル名修正、バイナリのマージ・分割など)を確認しながら
\
　　各gameごとに仕上げる必要あり）
\
\
\
![FPGA_EBAZ4205_Arcade, l_chika](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/FPGA_EBAZ4205_Arcade/l_chika1.JPG)
\
![FPGA_EBAZ4205_Arcade, l_chika](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/FPGA_EBAZ4205_Arcade/l_chika2.JPG)
\
![FPGA_EBAZ4205_Arcade, l_chika](https://github.com/kadokuratsuyoshi/retro_computing/blob/main/FPGA_EBAZ4205_Arcade/l_chika3.JPG)
\
