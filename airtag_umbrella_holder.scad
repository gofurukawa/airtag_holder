// =============================================================
//  AirTag umbrella holder（折りたたみ傘の握り端用）
//  使用時の向きでモデリング：+Z = 生地側、リム上端 = Z0
//  part を切り替えて STL を書き出す
// =============================================================

/* [出力する部品] */
part = "assembly"; // [assembly, half_a, half_b, cap, handle_cap, gauge, print_all]
use_handle_cap = true;  // assembly と print_all で、通常のキャップの代わりに取っ手付きキャップ（底が厚い）を使う

/* [傘の実測値] */
disc_d        = 29.5;  // A 円盤の外径
recess_d      = 26.8;  // C 凹みの内径（リム内径）
disc_edge_h   = 5.6;   // B 縁での厚み（側面の平らな帯の高さ）
disc_center_h = 9.0;   // B 中央での厚み（底が膨らんでいる）
dome_R        = 0;     // 空洞の底の球面半径。0 なら縁と中央の厚みの差から自動（33.7、平らな肩なし＝実績のある形）。実物は約 28 で縁に幅約 1.5 の平らな肩があるが、再現すると印刷誤差で当たりやすい
shaft_d       = 7.7;   // E シャフト径（表示用）

/* [AirTag] */
airtag_d = 31.9;   // 直径・厚さは Apple の技術仕様の値。寸法図では Ø31.87 × 7.98（出典は README）
airtag_h = 8.0;
// ポケットの断面：一番太い所（Ø pocket_d）の上下を、四分の一の楕円で AirTag に沿って狭める。
// Apple の寸法図の断面を、白い面とステンレスの面のどちらを下にしても入るように包んだ形。すき間は、
// 一番太い所のまわりで 0.25、それ以外で 0.4 以上（README の「AirTag の寸法と出典」を参照）。実際のすき間は、ここから pocket_fit を引いた値。
// 幅を 0 にするとその側は円柱に戻り、幅を減らすほどポケットが広がる
pocket_lo_h = 4.35;   // 下の楕円の高さ（ポケットの底から、一番太い所の始まりまで）
pocket_lo_w = 3.2;    // 下の楕円の幅。下の開口は Ø(pocket_d - 2 × pocket_lo_w) = 26。キャップの窓より狭くしない
pocket_up_h = 3.85;   // 上の楕円の高さ（一番太い所の終わりから、ポケットの天井まで）
pocket_up_w = 6.6;    // 上の楕円の幅。天井の平らな所は Ø(pocket_d - 2 × pocket_up_w) = 19

/* [クリアランス] */
clr          = 0.2;   // 円盤まわりの片側すき間（0.2 で縁も中央もぴったり固定できた実績あり）
pocket_clr_d = 0.5;   // AirTag ポケットの直径方向すき間
pocket_clr_h = 0.3;   // AirTag ポケットの高さ方向すき間
pocket_fit   = 0.15;  // ポケットの内面を、上下の楕円の形のまま全周で内側へ寄せる量（AirTag のまわりのすき間がこの分だけ減る）。下の開口の径は変えない。
                      // 0 では振るとカタカタ鳴った。A1 mini ＋ PLA の試し刷りで、0.15 なら左右が閉じて鳴らなかった
thread_clr   = 0.5;   // ねじの半径方向すき間（0.35 では試し刷りで回すのがきつかった）
thread_aclr  = 0.25;  // ねじの軸方向すき間（片側）

/* [本体] */
lip_h        = 2.0;   // 爪の上端高さ（リム上端から）
upper_wall   = 1.6;   // 円盤まわりの肉厚
partition_t  = 1.0;   // 円盤と AirTag の仕切り（中央の厚み）

/* [ねじ] */
thread_major_d = 37;   // ポケットとねじの谷の間の肉厚は (thread_major_d - 2 × thread_depth - ポケット径) / 2 = 0.9（pocket_fit の分だけ厚くなる）。ポケットの角を丸めたので、この薄さになるのは高さ 3.8mm の帯だけ
thread_pitch   = 3;
thread_depth   = 1.4;
crest_w        = 1.0;  // 山頂の幅
root_w         = 2.6;  // 山の根元の幅（< ピッチ）

/* [キャップ] */
cap_wall   = 1.2;   // ノズル 0.4mm で 3 本分
cap_floor  = 2.0;
window_d   = 26;
washer_gap = 1.0;  // キャップ上端とねじの上端の間（裾の下の V 溝の大きさも決まる）

/* [取っ手付きキャップ] */
handle_floor = 5.0;  // 取っ手付きキャップの底の厚さ（通常のキャップは cap_floor）

/* [段差のつなぎ（挟みパーツの裾）] */
// 挟みパーツの円盤まわり（Ø upper_od）はキャップ（Ø cap_od）より細く、そのままでは握ると手に当たる段差ができる。
// 挟みパーツの外周に裾を付け、キャップの太さから円盤まわりの太さへ、両端で傾きが 0 になる S 字の曲線でつなぐ。
// 裾の下面は、キャップの入口の面取りに沿ってから 45°で外へ広がる（縦に刷ってもサポートが要らない）
skirt_len   = 8;     // 裾の外周が細くなる長さ。最大の傾きは垂直から atan(π/2 × 3.65 / skirt_len) = 36°。0 で裾なし
skirt_clr   = 0.5;   // 裾の下面と、キャップの入口の面取りの間の横方向のすき間
cap_top_c   = 0.4;   // キャップ上端の外周の面取り（上端の平らな面は幅 0.94 しかないので 0.6 まで）
cap_bot_c   = 0.8;   // キャップ下端の外周の面取り（ベッドに接する角なので、丸めずに 45°で面取り）
top_r       = 0.8;   // 挟みパーツ上端の外周の丸み（上端の平らな面は幅 3.15）

/* [位置決めピン（1.75mm フィラメントを流用）] */
pin_d     = 1.75;
pin_clr   = 0.08;
pin_depth = 3;
pin_x     = 12;

/* [印刷向き] */
// 挟みパーツは、ねじの軸を縦に（ポケットの開口を下に）して、サポートありで印刷する（初期値）。
// half_on_side = true にすると、合わせ面を下にしてサポートなしで印刷できる。このとき空洞の内面は横倒しのアーチになるので、
// 頂上（合わせ面から最も遠い所）を 45°の屋根と平らな橋に置き換え、たれが空洞に食い込まないようにする
half_on_side  = false;  // 試し刷りでは、縦に置いてサポートありで刷った方が見た目がきれいだった
bridge_relief = 0.6;    // 横倒しのときの橋の高さ（元の円からの逃げ）。0 で真円のまま（頂上はサポートが要る）

/* [解像度] */
$fn = 96;

// ---------- 派生寸法 ----------
cavity_r       = disc_d / 2 + clr;
sag            = disc_center_h - disc_edge_h;
dome_R_eff     = dome_R > 0 ? dome_R : (pow(disc_d / 2, 2) + sag * sag) / (2 * sag);  // 自動なら縁の角を通る球面
cavity_bot_z   = -(disc_center_h + clr);   // 空洞の底（球面の頂点）
ledge_z        = -(disc_edge_h + clr);     // 球面が縁の平らな部分に移る高さ（自動の球面では縁の角に一致）
pocket_d       = airtag_d + pocket_clr_d;
pocket_h       = airtag_h + pocket_clr_h;
pocket_open_d  = pocket_d - 2 * pocket_lo_w;  // ポケットの下の開口
pocket_top_z   = cavity_bot_z - partition_t;
body_bot_z     = pocket_top_z - pocket_h;
upper_od       = 2 * cavity_r + 2 * upper_wall;
thread_top_z   = -disc_center_h;
thread_len     = thread_top_z - body_bot_z;
minor_d        = thread_major_d - 2 * thread_depth;
cap_od         = thread_major_d + 2 * thread_clr + 2 * cap_wall;
cap_inner_h    = thread_len - washer_gap;
cap_h          = cap_floor + cap_inner_h;
cap_top_z      = thread_top_z - washer_gap;   // 組み付け後のキャップの上端
// キャップの入口の面取り（めねじの空間の上端）：高さ cap_top_z - thread_depth で半径 cham_r0、上端で cham_r1
cham_r0        = minor_d / 2 + thread_clr;
cham_r1        = thread_major_d / 2 + thread_clr + 0.3;
// 裾の下面：面取りから skirt_clr 離れて沿い、上端の高さから 45°で外へ広がって cap_od に達する
skirt_r1       = cham_r1 - skirt_clr;
skirt_bot_z    = cap_top_z + (cap_od / 2 - skirt_r1);  // 裾の外周の下端
skirt_top_z    = skirt_bot_z + skirt_len;              // 裾が円盤まわりの太さに戻る高さ
assert(pocket_lo_h + pocket_up_h <= pocket_h + 0.001, "ポケットの上下の楕円の高さの合計が、ポケットの高さを超えている");
assert(pocket_open_d >= window_d - 0.001, "ポケットの下の開口がキャップの窓より狭く、AirTag の音の出る所をふさぐ");
assert(skirt_len == 0 || skirt_top_z <= lip_h - top_r, "裾が長すぎて、挟みパーツの上端の丸みにかかる（skirt_len を小さくする）");
assert(!half_on_side || (minor_d - pocket_d) / 2 - bridge_relief >= 0.6,
       "横倒しで刷ると、天井の逃げの分だけポケットとねじの谷の間の壁が薄くなりすぎる（thread_major_d を 38 以上にする）");

// 頂点 apex_z・半径 R の球面の、半径 r での高さ
function dome_z(r, apex_z, R) = apex_z + R - sqrt(R * R - r * r);
// 半径 r での空洞の底面（球面と縁の平らな部分の低い方）
function cavity_z_at(r) = min(dome_z(r, cavity_bot_z, dome_R_eff), ledge_z);
pin_z = (pocket_top_z + cavity_z_at(pin_x)) / 2;

// ---------- 円盤の形（回転断面） ----------
// 底面は頂点 apex_z・半径 R の球面。球面が edge_z に達した先は edge_z の平面で、
// 半径 r_max の側面を経て top_z まで。空洞と確認用ダミーの両方で使う
module disc_profile(apex_z, R, edge_z, r_max, top_z, n = 48) {
    sag  = edge_z - apex_z;
    r_sh = sag < R ? min(r_max, sqrt(R * R - (R - sag) * (R - sag))) : r_max;  // 球面と平面の境目
    polygon(concat(
        [for (i = [0 : n]) let (r = r_sh * i / n) [r, dome_z(r, apex_z, R)]],
        [[r_max, edge_z], [r_max, top_z], [0, top_z]]));
}

// ---------- らせんのねじ山 ----------
// z=0..length の範囲に、半径 r_in→r_out の台形断面の山を生成
module helix_ridge(r_in, r_out, w_in, w_out, pitch, length, fn = 96) {
    n = ceil((length / pitch + 2) * fn);
    pts = [for (i = [0 : n])
        let (a = 360 * i / fn, z = -pitch + pitch * i / fn, c = cos(a), s = sin(a))
        each [[r_in * c, r_in * s, z - w_in / 2],
              [r_out * c, r_out * s, z - w_out / 2],
              [r_out * c, r_out * s, z + w_out / 2],
              [r_in * c, r_in * s, z + w_in / 2]]];
    side = [for (i = [0 : n - 1]) for (j = [0 : 3])
        let (a = 4 * i + j, b = 4 * i + (j + 1) % 4,
             c = 4 * (i + 1) + (j + 1) % 4, d = 4 * (i + 1) + j)
        each [[a, d, c], [a, c, b]]];
    faces = concat([[0, 1, 2], [0, 2, 3]], side,
                   [[4 * n, 4 * n + 2, 4 * n + 1], [4 * n, 4 * n + 3, 4 * n + 2]]);
    polyhedron(pts, faces, convexity = 10);
}

module ext_thread() {
    // 両端を 45°で面取りしたおねじ
    intersection() {
        helix_ridge(minor_d / 2 - 0.05, thread_major_d / 2,
                    root_w, crest_w, thread_pitch, thread_len);
        rotate_extrude() polygon([
            [0, 0], [minor_d / 2, 0], [thread_major_d / 2 + 0.01, thread_depth],
            [thread_major_d / 2 + 0.01, thread_len - thread_depth],
            [minor_d / 2, thread_len], [0, thread_len]]);
    }
}

module int_thread_void(h) {
    // めねじの空間（すき間込み）
    w_in = root_w - (root_w - crest_w) * thread_clr / thread_depth + 2 * thread_aclr;
    w_out = crest_w + 2 * thread_aclr;
    union() {
        cylinder(d = minor_d + 2 * thread_clr, h = h);
        intersection() {
            helix_ridge(minor_d / 2 + thread_clr - 0.05, thread_major_d / 2 + thread_clr,
                        w_in, w_out, thread_pitch, h + 1);
            cylinder(r = cap_od, h = h);
        }
        // 入口の面取り
        translate([0, 0, h - thread_depth])
            cylinder(r1 = minor_d / 2 + thread_clr,
                     r2 = thread_major_d / 2 + thread_clr + 0.3, h = thread_depth + 0.01);
    }
}

// ---------- 横倒し印刷用の逃げ ----------
// 半径 r の円に、±Y（合わせ面から最も遠い向き）へ 45°の屋根を足し、r + bridge_relief で平らに切る
module relief_2d(r) {
    k = r * sqrt(2);  // 屋根の頂点
    intersection() {
        hull() {
            circle(r = r);
            square([0.01, 2 * k], center = true);
        }
        square([2 * k, 2 * (r + bridge_relief)], center = true);
    }
}

// ---------- 本体（分割前） ----------
// AirTag のポケット。断面は、一番太い所の上下を四分の一の楕円で狭めた形。下の開口は AirTag より狭いので、
// AirTag は左右のパーツで挟んで閉じ込める（キャップを外して左右に開けば取り出せる）
// 中心 (cx, cz)、半軸 w × h の四分の一の楕円。dir = -1 で下側（cz から下へ）、+1 で上側
function quarter_ellipse(cx, cz, w, h, dir, n = 24) =
    [for (i = [0 : n]) let (a = 90 * i / n) [cx + w * cos(a), cz + dir * h * sin(a)]];
module pocket_profile() {
    r0 = pocket_d / 2;
    lo = quarter_ellipse(r0 - pocket_lo_w, body_bot_z + pocket_lo_h, pocket_lo_w, pocket_lo_h, -1);
    up = quarter_ellipse(r0 - pocket_up_w, body_bot_z + pocket_h - pocket_up_h, pocket_up_w, pocket_up_h, 1);
    polygon(concat(
        [[0, body_bot_z - 1], [r0 - pocket_lo_w, body_bot_z - 1]],
        [for (i = [len(lo) - 1 : -1 : 0]) lo[i]],   // 開口から一番太い所へ
        up,                                          // 一番太い所から天井へ
        [[0, body_bot_z + pocket_h]]));
}
module pocket_void() rotate_extrude() union() {
    offset(delta = -pocket_fit) pocket_profile();
    if (pocket_fit > 0) {
        // 内側へ寄せると中心軸と下の開口からも離れるので、そこを埋め戻す
        translate([0, body_bot_z - 1]) square([pocket_fit + 0.01, pocket_h + 1 - pocket_fit]);
        translate([0, body_bot_z - 1]) square([pocket_open_d / 2, 1 + pocket_fit + 0.01]);
    }
}

module disc_cavity() {
    rotate_extrude() disc_profile(cavity_bot_z, dome_R_eff, ledge_z, cavity_r, clr);
}

module body() {
    difference() {
        union() {
            translate([0, 0, thread_top_z - 0.01])   // ねじ部と 0.01 重ねて、段差面での面の重なりを避ける
                cylinder(d = upper_od, h = lip_h - thread_top_z + 0.01);
            translate([0, 0, body_bot_z]) {
                cylinder(d = minor_d, h = thread_len);
                ext_thread();
            }
            skirt_solid();
        }
        translate([0, 0, -1]) cylinder(d = recess_d, h = lip_h + 2);   // 爪の開口
        top_round();                                                    // 上端の外周の丸み
        disc_cavity();                                                  // 円盤
        pocket_void();                                                  // AirTag
        if (half_on_side && bridge_relief > 0) {                                        // 横倒し印刷用の逃げ
            translate([0, 0, body_bot_z - 1]) linear_extrude(pocket_h + 1) relief_2d(pocket_d / 2);
            translate([0, 0, ledge_z]) linear_extrude(clr - ledge_z) relief_2d(cavity_r);
            translate([0, 0, -1]) linear_extrude(lip_h + 2) relief_2d(recess_d / 2);
        }
        for (x = [-pin_x, pin_x])                                       // ピン穴
            translate([x, 0, pin_z]) rotate([90, 0, 0])
                cylinder(d = pin_d + 2 * pin_clr, h = 2 * pin_depth, center = true, $fn = 24);
    }
}

module half(side) {
    intersection() {
        body();
        translate([-50, side > 0 ? 0 : -100, -50]) cube([100, 100, 100]);
    }
}

// floor：底の厚さ。上端と下端の外周は cap_top_c / cap_bot_c で面取りする
module cap(floor = cap_floor) {
    h = floor + cap_inner_h;
    R = cap_od / 2;
    difference() {
        cylinder(d = cap_od, h = h);
        translate([0, 0, -1]) cylinder(d = window_d, h = floor + 2);
        translate([0, 0, floor]) int_thread_void(cap_inner_h + 0.01);
        // 窓の外側の面取り
        translate([0, 0, -0.01]) cylinder(d1 = window_d + 1.2, d2 = window_d, h = 0.6);
        // 外周の面取り
        if (cap_top_c > 0) rotate_extrude() polygon([[R - cap_top_c, h + 0.01], [R + 0.01, h + 0.01], [R + 0.01, h - cap_top_c - 0.01]]);
        if (cap_bot_c > 0) rotate_extrude() polygon([[R - cap_bot_c, -0.01], [R + 0.01, -0.01], [R + 0.01, cap_bot_c + 0.01]]);
    }
}

// ---------- 段差のつなぎ（挟みパーツの裾） ----------
// 裾の外周の断面：下端（Ø cap_od、高さ skirt_bot_z）から円盤まわり（Ø upper_od、高さ skirt_top_z）まで。
// 両端で傾きが 0 になる余弦の曲線なので、キャップの外周とも円盤まわりの外周とも、角を作らずにつながる
function skirt_outer(n = 32) = let (r1 = cap_od / 2, r0 = upper_od / 2)
    [for (i = [0 : n]) let (t = i / n) [r0 + (r1 - r0) * (1 + cos(180 * t)) / 2, skirt_bot_z + skirt_len * t]];

// 裾の回転断面。下面は、キャップの入口の面取り（cham_r0 → cham_r1）から skirt_clr 離れて沿い、
// キャップの上端の高さから 45°で外へ広がる。内側は円盤まわりの壁とねじの芯に重ねる
module skirt_profile() {
    r_in = upper_od / 2 - 0.2;
    polygon(concat(
        [[r_in, cap_top_z - thread_depth], [cham_r0 - skirt_clr, cap_top_z - thread_depth], [skirt_r1, cap_top_z]],
        skirt_outer(),
        [[upper_od / 2 - 0.01, skirt_top_z + 0.01], [r_in, skirt_top_z + 0.01]]));
}
module skirt_solid() if (skirt_len > 0) rotate_extrude() skirt_profile();

// 挟みパーツ上端の外周の丸み（削る側）
module top_round() if (top_r > 0) {
    R = upper_od / 2;
    rotate_extrude() difference() {
        translate([R - top_r, lip_h - top_r]) square(top_r + 0.01);
        translate([R - top_r, lip_h - top_r]) circle(r = top_r, $fn = 32);
    }
}

// ---------- 確認用のダミー ----------
module umbrella_dummy() {
    color("DimGray") {
        difference() {
            rotate_extrude() disc_profile(-disc_center_h, dome_R_eff, -disc_edge_h, disc_d / 2, 0);
            translate([0, 0, -4.6]) cylinder(d = recess_d, h = 5);
        }
        translate([0, 0, -5]) cylinder(d = shaft_d, h = 45);
    }
}

module airtag_dummy() {
    // ポケットの断面をすき間の分だけ内側へ寄せた、おおよその形
    color("WhiteSmoke") rotate_extrude() intersection() {
        offset(delta = -pocket_clr_d / 2) pocket_profile();
        translate([0, body_bot_z + 0.15]) square([airtag_d, airtag_h]);
    }
}

// ---------- 出力 ----------
// 印刷向き：挟みパーツはポケットの開口を下（half_on_side なら合わせ面を下にしてねじ山が上）、
// キャップは底を下
body_h = lip_h - body_bot_z;
module print_half(side)
    if (half_on_side)
        rotate([side * 90, 0, 0])                                 // 合わせ面（y=0）を z=0 に
            translate([0, 0, -(body_bot_z + lip_h) / 2]) half(side);  // ねじの軸方向の中央を原点に
    else
        translate([0, 0, -body_bot_z]) half(side);                // 使用時の向きのまま、ポケットの開口を z=0 に
echo(str("外径：キャップ Ø", cap_od, "、ねじ Ø", thread_major_d, "、円盤まわり Ø", upper_od, "。ポケットとねじの谷の間の肉厚は最小 ", (minor_d - pocket_d) / 2 + pocket_fit, " mm、ポケットの下の開口 Ø", pocket_open_d));
echo(str("裾：高さ ", skirt_bot_z, " で Ø", cap_od, "、", skirt_top_z, " で Ø", upper_od, "。キャップの上端との間 ", skirt_bot_z - cap_top_z, " mm。取っ手付きキャップの高さ ", handle_floor + cap_inner_h, " mm"));

if (part == "assembly") {
    umbrella_dummy();
    airtag_dummy();
    color("MediumPurple", 0.85) translate([0, 4, 0]) half(1);
    color("SlateBlue", 0.85) translate([0, -4, 0]) half(-1);
    cap_floor_used = use_handle_cap ? handle_floor : cap_floor;
    color("MediumSeaGreen") translate([0, 0, body_bot_z - cap_floor_used - 12]) cap(cap_floor_used);
} else if (part == "half_a") {
    print_half(1);
} else if (part == "half_b") {
    print_half(-1);
} else if (part == "cap") {
    cap();
} else if (part == "handle_cap") {
    cap(handle_floor);
} else if (part == "gauge") {
    // 試し刷り用：挟みパーツのねじの部分だけ（AirTag のポケットとおねじ）。AirTag の収まりとキャップのねじを確かめる
    for (side = [1, -1]) translate([0, side * 3, 0]) intersection() {
        translate([0, 0, -body_bot_z]) half(side);   // 向きは half_on_side によらず、ポケットの開口を下に
        translate([-50, -50, 0]) cube([100, 100, thread_top_z - body_bot_z]);
    }
} else if (part == "print_all") {
    gap = half_on_side ? body_h / 2 + 3 : 3;
    translate([0, gap, 0]) print_half(1);
    translate([0, -gap, 0]) print_half(-1);
    translate([cap_od + 8, 0, 0]) cap(use_handle_cap ? handle_floor : cap_floor);
}
