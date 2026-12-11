// 本体の .scad を読み込み、傘のダミーを書き出す。描画に使う寸法も JSON で echo する
include <../airtag_umbrella_holder.scad>
part = "none";

echo(str("DIMS{",
    "\"pocket_bot_z\":", pocket_bot_z, ",\"half_bot_z\":", half_bot_z, ",\"lip_h\":", lip_h,
    ",\"cap_floor\":", cap_floor,
    ",\"thread_len\":", thread_len, ",\"head_h\":", head_h, ",\"thread_pitch\":", thread_pitch,
    ",\"airtag_d\":", airtag_d, ",\"airtag_h\":", airtag_h, "}"));

umbrella_dummy();
