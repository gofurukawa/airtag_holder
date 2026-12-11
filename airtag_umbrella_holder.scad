// =============================================================
//  AirTag umbrella holder（折りたたみ傘の握り端用）
//  使用時の向きでモデリング：+Z = 生地側、リム上端 = Z0
//  挟みパーツ A / B は円盤だけを挟み、外周におねじ。AirTag はキャップの受け皿に入れ、
//  挟みパーツの平らな下面との間に置くだけ。キャップを下からねじ込んで全体を固定する
//  part を切り替えて STL を書き出す
// =============================================================

/* [出力する部品] */
part = "assembly"; // [assembly, half_a, half_b, cap, handle_cap, gauge, print_all]
use_handle_cap = false; // assembly と print_all で、通常のキャップ（底 2mm）の代わりに取っ手付きキャップ（底 5mm）を使う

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
// Apple の寸法図の断面を、白い面とステンレスの面のどちらを下にしても入るように包んだ形。pocket_clr_d = 0.5 のときのすき間は、
// 一番太い所のまわりで 0.25、それ以外で 0.4 以上（README の「AirTag の寸法と出典」を参照）。実際のすき間は、pocket_clr_d と pocket_fit で変わる。
// キャップには、一番太い所から下（受け皿）だけを彫る。その上はめねじの内側（AirTag より太い）で、
// 天井は挟みパーツの平らな下面。上の楕円の高さ（pocket_up_h）は、受け皿の上端（一番太い所の終わり）を決めるのに使う
// 幅を 0 にするとその側は円柱に戻り、幅を減らすほどポケットが広がる
pocket_lo_h = 4.35;   // 下の楕円の高さ（ポケットの底から、一番太い所の始まりまで）
pocket_lo_w = 3.2;    // 下の楕円の幅。下の開口は Ø(pocket_d - 2 × pocket_lo_w) = 26.4。キャップの窓より狭くしない
pocket_up_h = 3.85;   // 上の楕円の高さ（一番太い所の終わりから、ポケットの天井まで）
pocket_up_w = 6.6;    // 上の楕円の幅。キャップの形には使わない（組み付け確認用の AirTag のダミーの形にだけ使う）

/* [クリアランス] */
clr          = 0.2;   // 円盤まわりの片側すき間（0.2 で縁も中央もぴったり固定できた実績あり）
pocket_clr_d = 0.9;   // AirTag ポケットの直径方向すき間。受け皿の一番太い所は Ø(airtag_d + pocket_clr_d) = 32.8。
                      // 0.5（pocket_fit 0 で Ø32.4）では、刷った受け皿が狭く出て、AirTag（実測 Ø31.8）がどちらの面を下にしても入らなかった。
                      // 0.9 で、白い面を下にして底まで入った（A1 mini ＋ PLA のゲージ）
pocket_clr_h = 0.3;   // AirTag ポケットの高さ方向すき間
pocket_fit   = 0;     // 受け皿の内面を、楕円の形のまま全周で内側へ寄せる量（AirTag のまわりのすき間がこの分だけ減る）。下の開口の径は変えない。
                      // 挟みパーツで AirTag を挟んでいた前の形では 0.15 にしていた（0 では振るとカタカタ鳴った）。上から落として座らせる今の形では、
                      // 0.15 / 0.1 / 0.05 / 0 のどれも AirTag が入らなかったので 0 にし、すき間は pocket_clr_d で広げる
ceiling_drop = 1.45;  // 挟みパーツの下面（AirTag の天井）を、ポケットの天井（pocket_top_z）から下げる量。増やすと AirTag を上から強く押さえる。
                      // 0.15 では振るとカチャカチャ鳴った（受け皿を広げたぶん AirTag が低く座る）。1.45 で鳴らなくなった（A1 mini ＋ PLA）
thread_clr   = 0.5;   // ねじの半径方向すき間（0.35 では試し刷りで回すのがきつかった）
thread_aclr  = 0.25;  // ねじの軸方向すき間（片側）

/* [本体] */
lip_h        = 2.0;   // 爪の上端高さ（リム上端から）
partition_t  = 1.0;   // 円盤と AirTag の仕切り（中央の厚み）。挟みパーツの平らな下面が AirTag の天井になる
head_h       = 2.0;   // 挟みパーツの頭（おねじより上の、太らせた所）の高さ。頭の下面にキャップのめねじの上端が当たって止まる

/* [ねじ] */
thread_major_d = 35;   // おねじは円盤のまわり。円盤の空洞とねじの谷の間の肉厚は (thread_major_d - 2 × thread_depth) / 2 - 空洞の半径 = 1.15。
                       // 薄くなるのは、円盤の側面の帯（高さ 6mm）。キャップのめねじの内径（Ø thread_major_d - 2 × thread_depth + 2 × thread_clr）は、
                       // AirTag が通る太さが要る
thread_pitch   = 3;
thread_depth   = 1.4;
crest_w        = 1.0;  // 山頂の幅
root_w         = 2.6;  // 山の根元の幅（< ピッチ）

/* [キャップ] */
cap_wall   = 1.2;   // ノズル 0.4mm で 3 本分
cap_floor  = 2.0;
window_d   = 26;

/* [取っ手付きキャップ] */
handle_floor = 5.0;  // 取っ手付きキャップの底の厚さ（通常のキャップは cap_floor）

/* [キャップの筒] */
// キャップは挟みパーツの上端まで延ばした筒で、挟みパーツの外周を全部覆う。側面にパーツの境目（左右の合わせ目、
// キャップとの合わせ目）が出ないようにするため。境目は上端の面（傘の生地側）に、細い輪と短い線 2 本で出るだけになる。
// キャップは下からねじ込み、筒の部分がおねじの上を通るので、筒の内径はめねじの外径（thread_major_d + 2 × thread_clr）。
// 挟みパーツの頭は、筒の内面との間に sleeve_clr のすき間を残して、そこまで太らせる
sleeve_clr   = 0.25;  // 筒の内面と、挟みパーツの頭の外周の間（半径）。上端の面に見える輪の幅
cap_top_c    = 0.4;   // キャップ上端の外周の面取り（上端の平らな面は幅 cap_wall = 1.2）
cap_bot_c    = 0.8;   // キャップ下端の外周の面取り（ベッドに接する角なので、丸めずに 45°で面取り）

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
pocket_bot_z   = pocket_top_z - pocket_h;     // ポケットの底（キャップの底の上面）
band_top_z     = pocket_top_z - pocket_up_h;  // ポケットの一番太い所の上端。キャップの受け皿はここまで
half_bot_z     = pocket_top_z - ceiling_drop; // 挟みパーツの下面（AirTag の天井）
stop_z         = lip_h - head_h;              // おねじの上端＝挟みパーツの頭の下面。キャップのめねじの上端がここに当たって止まる
sleeve_r       = thread_major_d / 2 + thread_clr;   // キャップの筒の内半径（めねじの外径と同じ）
upper_od       = 2 * (sleeve_r - sleeve_clr);       // 挟みパーツの頭の外径
minor_d        = thread_major_d - 2 * thread_depth;
bore_d         = minor_d + 2 * thread_clr;           // キャップのめねじの内径（AirTag がここを通る）
thread_len     = stop_z - half_bot_z;                // 挟みパーツのおねじの長さ
cap_thread_h   = stop_z - band_top_z;                // キャップのめねじの長さ（受け皿の上から、頭の下面まで）
cap_od         = thread_major_d + 2 * thread_clr + 2 * cap_wall;
sleeve_h       = lip_h - pocket_bot_z;               // キャップの底より上の高さ
cap_h          = cap_floor + sleeve_h;
thread_wall    = minor_d / 2 - cavity_r;             // 円盤の空洞とねじの谷の間の肉厚
assert(pocket_lo_h + pocket_up_h <= pocket_h + 0.001, "ポケットの上下の楕円の高さの合計が、ポケットの高さを超えている");
assert(pocket_open_d >= window_d - 0.001, "ポケットの下の開口がキャップの窓より狭く、AirTag の音の出る所をふさぐ");
assert(bore_d >= airtag_d + 0.6, "キャップのめねじの内径が細く、AirTag が受け皿まで通らない（thread_major_d を大きくする）");
assert(thread_wall >= 0.8, "円盤の空洞とねじの谷の間の肉厚が 0.8mm より薄い（thread_major_d を大きくする）");
assert(stop_z > ledge_z && stop_z <= lip_h - 1, "head_h が大きすぎるか小さすぎる");
assert(half_bot_z >= band_top_z + 1, "挟みパーツの下面が、キャップの受け皿の上端に近すぎる（ceiling_drop を小さくする）");
assert(sleeve_clr > 0 && upper_od > thread_major_d, "挟みパーツの頭が、おねじより細くなる（sleeve_clr を小さくする）");

// 頂点 apex_z・半径 R の球面の、半径 r での高さ
function dome_z(r, apex_z, R) = apex_z + R - sqrt(R * R - r * r);
// 半径 r での空洞の底面（球面と縁の平らな部分の低い方）
function cavity_z_at(r) = min(dome_z(r, cavity_bot_z, dome_R_eff), ledge_z);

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
    // 下端を 45°で面取りしたおねじ。上端は面取りせず、そのまま挟みパーツの頭につなぐ
    intersection() {
        helix_ridge(minor_d / 2 - 0.05, thread_major_d / 2,
                    root_w, crest_w, thread_pitch, thread_len);
        rotate_extrude() polygon([
            [0, 0], [minor_d / 2, 0], [thread_major_d / 2 + 0.01, thread_depth],
            [thread_major_d / 2 + 0.01, thread_len + 0.01], [0, thread_len + 0.01]]);
    }
}

module int_thread_void(h) {
    // めねじの空間（すき間込み）。上端は面取りせず、平らな面のまま挟みパーツの頭の下面に当てる
    w_in = root_w - (root_w - crest_w) * thread_clr / thread_depth + 2 * thread_aclr;
    w_out = crest_w + 2 * thread_aclr;
    union() {
        cylinder(d = bore_d, h = h);
        intersection() {
            helix_ridge(minor_d / 2 + thread_clr - 0.05, thread_major_d / 2 + thread_clr,
                        w_in, w_out, thread_pitch, h + 1);
            cylinder(r = cap_od, h = h);
        }
    }
}

// ---------- AirTag のポケット ----------
// 断面は、一番太い所の上下を四分の一の楕円で狭めた形。キャップには、このうち一番太い所から下（受け皿）を彫る。
// 下の開口（キャップの窓）は AirTag より狭いので、AirTag は受け皿に乗り、上から挟みパーツの平らな下面で押さえられる
// 中心 (cx, cz)、半軸 w × h の四分の一の楕円。dir = -1 で下側（cz から下へ）、+1 で上側
function quarter_ellipse(cx, cz, w, h, dir, n = 24) =
    [for (i = [0 : n]) let (a = 90 * i / n) [cx + w * cos(a), cz + dir * h * sin(a)]];
module pocket_profile() {
    r0 = pocket_d / 2;
    lo = quarter_ellipse(r0 - pocket_lo_w, pocket_bot_z + pocket_lo_h, pocket_lo_w, pocket_lo_h, -1);
    up = quarter_ellipse(r0 - pocket_up_w, pocket_bot_z + pocket_h - pocket_up_h, pocket_up_w, pocket_up_h, 1);
    polygon(concat(
        [[0, pocket_bot_z - 1], [r0 - pocket_lo_w, pocket_bot_z - 1]],
        [for (i = [len(lo) - 1 : -1 : 0]) lo[i]],   // 開口から一番太い所へ
        up,                                          // 一番太い所から天井へ
        [[0, pocket_bot_z + pocket_h]]));
}
// 受け皿：ポケットの内面を pocket_fit だけ寄せ、一番太い所の上端（band_top_z）で切った形
module cradle_void() rotate_extrude() intersection() {
    union() {
        offset(delta = -pocket_fit) pocket_profile();
        // 内側へ寄せると中心軸と下の開口からも離れるので、そこを埋め戻す
        translate([0, pocket_bot_z - 1]) square([pocket_fit + 0.01, pocket_h + 1 - pocket_fit]);
        translate([0, pocket_bot_z - 1]) square([pocket_open_d / 2, 1 + pocket_fit + 0.01]);
    }
    translate([0, pocket_bot_z - 1]) square([pocket_d, band_top_z - pocket_bot_z + 1 + 0.01]);
}

module disc_cavity() {
    rotate_extrude() disc_profile(cavity_bot_z, dome_R_eff, ledge_z, cavity_r, clr);
}

// ---------- 挟みパーツ（分割前） ----------
// 円盤を収める筒。外周は、下から平らな下面（AirTag の天井）→ おねじ → 頭（キャップの筒の中に収まる）
module body() {
    difference() {
        union() {
            translate([0, 0, stop_z])
                cylinder(d = upper_od, h = head_h);                     // 頭（キャップの筒に覆われる）
            translate([0, 0, half_bot_z]) {
                cylinder(d = minor_d, h = thread_len + 0.01);
                ext_thread();
            }
        }
        translate([0, 0, -1]) cylinder(d = recess_d, h = lip_h + 2);   // 爪の開口
        disc_cavity();                                                  // 円盤
    }
}

module half(side) {
    intersection() {
        body();
        translate([-50, side > 0 ? 0 : -100, -50]) cube([100, 100, 100]);
    }
}

// floor：底の厚さ。底の上に、AirTag の受け皿、めねじ（cap_thread_h）、挟みパーツの頭を覆う筒が続く。
// 上端と下端の外周は cap_top_c / cap_bot_c で面取りする
module cap(floor = cap_floor) {
    h = floor + sleeve_h;
    R = cap_od / 2;
    difference() {
        cylinder(d = cap_od, h = h);
        translate([0, 0, -1]) cylinder(d = window_d, h = floor + 2);
        translate([0, 0, floor - pocket_bot_z]) cradle_void();                          // 受け皿
        // めねじは受け皿の上（band_top_z）から始まり、おねじ（half_bot_z から）とは始まる高さが違うので、
        // その差の分だけらせんを回して、山と溝の位置をそろえる
        translate([0, 0, floor + band_top_z - pocket_bot_z]) rotate([0, 0, 360 * (band_top_z - half_bot_z) / thread_pitch])
            int_thread_void(cap_thread_h + 0.01);
        translate([0, 0, floor + stop_z - pocket_bot_z]) cylinder(r = sleeve_r, h = head_h + 1);   // 筒の内面
        // 窓の外側の面取り
        translate([0, 0, -0.01]) cylinder(d1 = window_d + 1.2, d2 = window_d, h = 0.6);
        // 外周の面取り
        if (cap_top_c > 0) rotate_extrude() polygon([[R - cap_top_c, h + 0.01], [R + 0.01, h + 0.01], [R + 0.01, h - cap_top_c - 0.01]]);
        if (cap_bot_c > 0) rotate_extrude() polygon([[R - cap_bot_c, -0.01], [R + 0.01, -0.01], [R + 0.01, cap_bot_c + 0.01]]);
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
        translate([0, pocket_bot_z + 0.15]) square([airtag_d, airtag_h]);
    }
}

// ---------- 出力 ----------
// 印刷向き：挟みパーツは使用時の向きのまま（平らな下面を下）、キャップは底を下
module print_half(side) translate([0, 0, -half_bot_z]) half(side);
echo(str("外径：キャップ Ø", cap_od, "、ねじ Ø", thread_major_d, "、挟みパーツの頭 Ø", upper_od,
         "。円盤の空洞とねじの谷の間の肉厚 ", thread_wall, " mm、めねじの内径 Ø", bore_d, "、ポケットの下の開口 Ø", pocket_open_d));
echo(str("キャップ：高さ ", cap_h, " mm（取っ手付き ", handle_floor + sleeve_h, " mm）、めねじ ", cap_thread_h,
         " mm。挟みパーツ：高さ ", lip_h - half_bot_z, " mm、おねじ ", thread_len, " mm"));

if (part == "assembly") {
    umbrella_dummy();
    airtag_dummy();
    color("MediumPurple", 0.85) translate([0, 4, 0]) half(1);
    color("SlateBlue", 0.85) translate([0, -4, 0]) half(-1);
    cap_floor_used = use_handle_cap ? handle_floor : cap_floor;
    color("MediumSeaGreen") translate([0, 0, pocket_bot_z - cap_floor_used - 12]) cap(cap_floor_used);
} else if (part == "half_a") {
    print_half(1);
} else if (part == "half_b") {
    print_half(-1);
} else if (part == "cap") {
    cap();
} else if (part == "handle_cap") {
    cap(handle_floor);
} else if (part == "gauge") {
    // 試し刷り用：キャップの下の部分（底と AirTag の受け皿）だけ。AirTag が受け皿まで入って座るか、横にガタつかないかを確かめる
    intersection() {
        cap();
        translate([-50, -50, 0]) cube([100, 100, cap_floor + band_top_z - pocket_bot_z + 1]);
    }
} else if (part == "print_all") {
    translate([0, 3, 0]) print_half(1);
    translate([0, -3, 0]) print_half(-1);
    translate([cap_od + 8, 0, 0]) cap(use_handle_cap ? handle_floor : cap_floor);
}
