return {
  ["lv1_01"] = {
    title = "第2引数の削除",
    mission = "余分な第2引数 `, debug=True` を削除せよ",
    explanation = "f, でカンマに跳び、dt) で閉じ括弧の手前までを一撃で削除するのが最短です。",
  },
  ["lv1_02"] = {
    title = "クォート内の書き換え",
    mission = "文字列の中身を \"prod\" に書き換えよ",
    explanation = "同じ行内ならカーソルが前にあっても ci\" でクォート内を直接書き換えられます。",
  },
  ["lv1_03"] = {
    title = "単語の即時置換",
    mission = "`user_id` を `account_id` に変更せよ",
    explanation = "単語上ならどこでも ciw で単語を丸ごと書き換えられます。",
  },
  ["lv1_04"] = {
    title = "内側の括弧引数の削除",
    mission = "`data.clean(...)` の引数を消して `data.clean()` にせよ",
    explanation = "2f( で2つ目の括弧に飛び、di( で内側の引数群を一網打尽に消去できます。",
  },
  ["lv1_05"] = {
    title = "比較演算子の1文字修正",
    mission = "`x == 10` を `x >= 10` に修正せよ",
    explanation = "f= で等号に跳び、r> で1文字だけ直接上書きするのが最速です。",
  },
  ["lv1_06"] = {
    title = "配列インデックスの変更",
    mission = "`items[0]` を `items[1]` に変更せよ",
    explanation = "f0 で直接 0 に飛び、r1 で上書きします（または <C-a> でも可）。",
  },
  ["lv1_07"] = {
    title = "単語末尾のタイポ削除 (ex)",
    mission = "`functionn` の末尾の余分な `n` を削除せよ",
    explanation = "e で単語の末尾文字に直接飛び、x で削除するのが最短（2打鍵）です。",
  },
  ["lv1_08"] = {
    title = "セミコロン反復ジャンプ (;)",
    mission = "3つ目の引数の `0` を `1` に変更せよ",
    explanation = "f0 のあと ; を2回押すことで、3つ目の 0 に最小打鍵で到達できます。",
  },
  ["lv1_09"] = {
    title = "後方ジャンプ (F) で演算子修正",
    mission = "`a + b` を `a - b` に変更せよ（カーソルは行末）",
    explanation = "カーソルより左にある文字には F（大文字）で逆方向にジャンプできます。",
  },
  ["lv1_10"] = {
    title = "直前ジャンプ (t) と追記",
    mission = "セミコロンの直前に `()` を追加して関数呼び出しにせよ",
    explanation = "t; でセミコロンの1文字手前（wの上）に着地し、a で直後に挿入できます。",
  },
  ["lv1_11"] = {
    title = "数値への桁追加",
    mission = "`let x = 1;` の `1` を `100` に書き換えよ",
    explanation = "f1 で 1 に飛び、a00<Esc> で末尾に00を足すのが最短です。",
  },
  ["lv1_12"] = {
    title = "特定文字の前への挿入",
    mission = "`x` を `idx` に変更せよ",
    explanation = "fx で x に飛び、i で前に `id` を挿入すれば `idx` になります。",
  },
  ["lv1_13"] = {
    title = "不要なポインタ記号の削除",
    mission = "`*User` の `*` を削除して値型にせよ",
    explanation = "f* でアスタリスクに直接飛んで x で削除します。",
  },
  ["lv1_14"] = {
    title = "アンパサンドの追加",
    mission = "`user` の前に `&` を付けて参照渡しにせよ",
    explanation = "f( で開き括弧に飛び、a& で直後に & を挿入します。",
  },
  ["lv1_15"] = {
    title = "ファイル拡張子の1文字変更",
    mission = "`\"main.c\"` を `\"main.h\"` に変更せよ",
    explanation = "f. でドットに飛び、l で右の c に移動して rh で書き換えます。",
  },
  ["lv1_16"] = {
    title = "HTML見出しレベルの変更",
    mission = "`<h2>Title</h2>` を `<h3>Title</h3>` に変更せよ",
    explanation = "f2r3 で最初の2を3にし、;r3 で閉じタグの2も瞬時に3へ変更できます。",
  },
  ["lv1_17"] = {
    title = "CSS単位の削除",
    mission = "`margin: 0px;` の不要な `px` を削除せよ",
    explanation = "fp で p に飛び、xx で2文字消すだけです。",
  },
  ["lv1_18"] = {
    title = "論理積から論理和への変更",
    mission = "`a && b` を `a || b` に変更せよ",
    explanation = "f& で && に飛び、cw||<Esc>（または r|lr|）で書き換えます。",
  },
  ["lv1_19"] = {
    title = "オプショナルチェーンの追加",
    mission = "`user.name` を `user?.name` に変更せよ",
    explanation = "f. でドットに飛び、i? でドットの直前に ? を挿入します。",
  },
  ["lv1_20"] = {
    title = "辞書キーアクセスの修正",
    mission = "`data['id']` の `'id'` を `'key'` に変更せよ",
    explanation = "シングルクォートも ci' でカーソル位置に関わらず中身を一撃置換できます。",
  },
}
