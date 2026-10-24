return {
  ["lv2_81"] = {
    title = "プラグインなしで単語を丸括弧で囲む (ciw(<C-r>\"))",
    mission = "`return x;` の `x` を丸括弧で囲んで `return (x);` にせよ",
    explanation = "ciw で切り取った単語を (<C-r>\") で貼り付け直すことで、どんな長さの単語でも8打鍵で括弧囲みできます。",
  },
  ["lv2_82"] = {
    title = "プラグインなしで単語を角括弧で囲む (ciw[<C-r>\"])",
    mission = "`items = item` の `item` を角括弧で囲んで `[item]` にせよ",
    explanation = "ciw[<C-r>\"]<Esc> で単語を配列リテラルに即変換できます。",
  },
  ["lv2_83"] = {
    title = "プラグインなしで式全体を丸括弧で囲む (ciW(<C-r>\"))",
    mission = "`a + b * 2` の `b*2` を丸括弧で囲んで `(b*2)` にせよ",
    explanation = "空白区切りの式 `b*2` は ciW で1つの塊として切り取れるため、ciW(<C-r>\")<Esc> で一発で括弧囲みできます！",
  },
  ["lv2_84"] = {
    title = "プラグインなしで単語をタグで囲む (ciw<b><C-r>\"</b>)",
    mission = "`Hello vim` の `vim` を `<b>vim</b>` にせよ",
    explanation = "ciw<b><C-r>\"</b><Esc> で単語をそのままHTMLタグでラップできます。",
  },
  ["lv2_85"] = {
    title = "角括弧の剥がし技 (yi[va[p)",
    mission = "`const x = [value];` の角括弧を剥がして `const x = value;` にせよ",
    explanation = "yi[ で中身をコピーし、va[p で角括弧ごと選択して上書きペーストします。",
  },
  ["lv2_86"] = {
    title = "波括弧の剥がし技 (yiBvaBp)",
    mission = "`{return_value}` の波括弧を剥がして `return_value` にせよ",
    explanation = "yiBvaBp で波括弧だけを綺麗に剥がせます。",
  },
  ["lv2_87"] = {
    title = "クォート内の文字列コピー＆別クォートへの置換 (yi\" + ci\"<C-r>0)",
    mission = "1行目の `\"production\"` をコピーし、2行目の `\"development\"` を置き換えよ",
    explanation = "yi\" でヤンクした文字列はレジスタ 0 に保持されるため、ci\" で消した直後に <C-r>0 で貼り付けられます（または yi\"jvi\"p で8打鍵）。",
  },
  ["lv2_88"] = {
    title = "ビジュアル上書きペーストによるクォート内置換 ($yi\"j$vi\"p)",
    mission = "1行目の `\"admin\"` を2行目の `\"guest\"` に上書きペーストせよ",
    explanation = "yi\" でクォート内をヤンクし、下の行で vi\"p（ビジュアル選択してペースト）すると8打鍵で差し替えられます！",
  },
  ["lv2_89"] = {
    title = "丸括弧内の引数をそのまま下の関数へ移植 (yibjvibp)",
    mission = "1行目の `fn1(a, b, c)` の引数をコピーし、2行目の `fn2(x)` の引数を置き換えよ",
    explanation = "yib で丸括弧内をヤンクし、jvibp で下の丸括弧内を選択して上書きペーストします。",
  },
  ["lv2_90"] = {
    title = "タグ内のテキストを下のタグへ移植 (yitjvitp)",
    mission = "1行目の `<h1>` の中身を、2行目の `<h2>Old</h2>` の中身に上書きせよ",
    explanation = "yit でタグ内をヤンクし、jvitp で2行目のタグ内を選択して上書きします。",
  },
  ["lv2_91"] = {
    title = "ブラックホールレジスタでヤンクを保持したまま削除 (\"_diw)",
    mission = "1行目の `good` をヤンクした後、2行目の `trash ` を `\"_daw` で消してから3行目の `bad` を `good` に上書きせよ",
    explanation = "\"_（ブラックホールレジスタ）を使って削除すると、直前にヤンクした good が上書きされずにそのまま p で使えます！",
  },
  ["lv2_92"] = {
    title = "2つの単語の順序入れ替え (dawwP)",
    mission = "`first second third` の1単語目と2単語目を入れ替えて `second first third` にせよ",
    explanation = "daw で後ろの空白込みで1単語目を切り取り、w で次の単語の後ろへ進んで P で貼り付けると5打鍵で単語の順序を入れ替えられます！",
  },
  ["lv2_93"] = {
    title = "2つのクォート文字列の中身を入れ替え (di\"$vi\"p0p)",
    mission = "`\"left\", \"right\"` を `\"right\", \"left\"` に入れ替えよ",
    explanation = "di\" で1つ目を切り取り、$vi\"p で2つ目に上書きすると2つ目が無名レジスタに入るため、そのまま 0p で1つ目の空クォート内に入れられます！",
  },
  ["lv2_94"] = {
    title = "現在行と上の行の2行一撃削除 (dk)",
    mission = "コメント行を除いた2〜3行目の代入文2行だけを削除せよ（カーソルは3行目）",
    explanation = "dk たった2打鍵で、現在の行と1つ上の行の計2行を一撃で削除できます（下と現在行なら dj）。",
  },
  ["lv2_95"] = {
    title = "下から上への行ビジュアル削除 (Vkd)",
    mission = "2行目と3行目を削除せよ（カーソルは3行目）",
    explanation = "Vkd（または dk）なら3打鍵で上の行と現在行をまとめて削除できます。",
  },
  ["lv2_96"] = {
    title = "直前のビジュアル選択範囲の再選択とインデント (gv)",
    mission = "1〜2行目を2段階インデント（`>>` を2回相当）せよ",
    explanation = "ビジュアルモードで > したあと、gv を押すと直前の選択範囲を即座に再選択できます！",
  },
  ["lv2_97"] = {
    title = "関数呼び出しのラッパー解除 (f(yi(0v%p)",
    mission = "` outer(inner(x))` を `inner(x)` だけにせよ",
    explanation = "f(yib で外側の括弧の中身 `inner(x)` をコピーし、0v$p で行全体に上書きします（または dt(yi(va(p でも可）。",
  },
  ["lv2_98"] = {
    title = "dt( と括弧剥がしのコンボ",
    mission = "`wrapper(value)` から `wrapper(...)` を剥がして `value` だけにせよ",
    explanation = "1行なら yib で括弧内をコピーして Vp（5打鍵！）で丸ごと置き換えられますが、行内の一部なら dt(yi(va(p が使えます。",
  },
  ["lv2_99"] = {
    title = "行内の関数ラッパー解除 (dt( + yi(va(p)",
    mission = "`const x = wrap(core);` の `wrap(...)` を剥がして `const x = core;` にせよ",
    explanation = "dt( で関数名を消し、yibvabp で括弧を剥がすことで、式の途中にあるラッパー関数も綺麗に剥がせます！",
  },
  ["lv2_100"] = {
    title = "複数要素のテキストオブジェクト連続削除",
    mission = "`[\"a\", \"b\", \"c\"]` の中身をすべて消して `[]` にせよ",
    explanation = "クォートの中にカーソルがあっても、外側の角括弧に対して di[ を打てば一撃で空配列 [] にできます！",
  },
}
