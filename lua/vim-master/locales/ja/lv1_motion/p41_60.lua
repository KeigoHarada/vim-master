return {
  ["lv1_41"] = {
    title = "中間のメソッド呼び出し削除 (dt)",
    mission = "`.trim()` を削除して `str.toLowerCase()` にせよ",
    explanation = "f. で最初のドットに飛び、dt. で次のドットの手前まで削除します。",
  },
  ["lv1_42"] = {
    title = "名前空間プレフィックスの削除 (dt)",
    mission = "`std::` を削除して `vector<int>` だけにせよ",
    explanation = "dtv（vの手前まで削除）で `std::` を3打鍵で消せます。",
  },
  ["lv1_43"] = {
    title = "先頭引数の削除 (dt)",
    mission = "第1引数 `ctx, ` を削除して `Run(req)` にせよ",
    explanation = "f(l で第1引数先頭に移動し、dtr（rの手前まで削除）で `ctx, ` を一撃で消せます。",
  },
  ["lv1_44"] = {
    title = "dt による第1引数削除",
    mission = "第1引数 `self, ` を削除して `def run(x):` にせよ",
    explanation = "f(l で s の上に移動し、dtx で x の手前まで（`self, `）を一撃で削除します。",
  },
  ["lv1_45"] = {
    title = "関数名の変更 (ct)",
    mission = "`calculateTotal(items)` の関数名を `sum` に変更せよ",
    explanation = "ct( で開き括弧の手前までを消し、そのまま `sum` を入力できます。",
  },
  ["lv1_46"] = {
    title = "URLプロトコルの変更 (ct)",
    mission = "`http://example.com` を `https://example.com` に変更せよ",
    explanation = "f: でコロンに飛び、is<Esc> で直前に s を挿入するのが最短です。",
  },
  ["lv1_47"] = {
    title = "URLドメインの変更 (ct)",
    mission = "`api.dev.local/v1` の `dev.local` を `example.com` に変更せよ",
    explanation = "fd で dev の先頭に飛び、ct/ でスラッシュの手前までを一括置換します。",
  },
  ["lv1_48"] = {
    title = "ジェネリクス型引数の削除 (da<)",
    mission = "`List<string>` の `<string>` を削除せよ",
    explanation = "da< で山括弧 `<...>` ごと一撃で削除できます。",
  },
  ["lv1_49"] = {
    title = "ジェネリクス型引数の変更 (ci<)",
    mission = "`Vec<i32>` を `Vec<u64>` に変更せよ",
    explanation = "ci< で `<...>` の中身を直接書き換えられます。",
  },
  ["lv1_50"] = {
    title = "キャスト式の削除 (da()",
    mission = "`(int)value` の `(int)` を削除せよ",
    explanation = "da( で括弧とその中身 `(int)` を丸ごと消去できます。",
  },
  ["lv1_51"] = {
    title = "配列スライスの変更 (ci[)",
    mission = "`arr[1:5]` のスライスを `arr[0:3]` に変更せよ",
    explanation = "ci[ で角括弧 `[...]` の中身を一発で書き換えられます。",
  },
  ["lv1_52"] = {
    title = "角括弧の中身を空にする (di[)",
    mission = "`items = [1, 2, 3]` を空配列 `items = []` にせよ",
    explanation = "di[ だけで角括弧内の要素をすべてクリアできます。",
  },
  ["lv1_53"] = {
    title = "オブジェクトの中身を空にする (di{)",
    mission = "`const cfg = { a: 1, b: 2 };` を `const cfg = {};` にせよ",
    explanation = "di{ で波括弧の中身を一瞬で空にできます。",
  },
  ["lv1_54"] = {
    title = "ディレクトリパスの短縮 (df)",
    mission = "`/var/log/nginx/error.log` から `nginx/` を削除せよ",
    explanation = "fn で nginx の n に飛び、df/ でスラッシュごと削除します。",
  },
  ["lv1_55"] = {
    title = "df によるパス階層削除",
    mission = "`src/legacy/utils.py` から `legacy/` を削除せよ",
    explanation = "fl で legacy の l に飛んで df/ を打てばスラッシュまで綺麗に消えます。",
  },
  ["lv1_56"] = {
    title = "キーバリューの値だけ変更 (f:)",
    mission = "`port: 80` を `port: 443` に変更せよ",
    explanation = "f8 で数値に飛び、C443<Esc> で置換します。",
  },
  ["lv1_57"] = {
    title = "コロン手前までのキー名変更 (ct:)",
    mission = "`old_key: 123` のキー名を `new_key` に変更せよ",
    explanation = "ct: でコロンの手前までを書き換えます（または ciw でも可）。",
  },
  ["lv1_58"] = {
    title = "イコール手前の変数名変更 (ct=)",
    mission = "`temp_val=100` の `temp_val` を `max_val` に変更せよ",
    explanation = "スペースがない代入式でも ct= でイコール手前までを正確に置換できます。",
  },
  ["lv1_59"] = {
    title = "逆方向削除 (dT)",
    mission = "カーソル位置（`d`の上）から `(` の直後まで逆向きに削除せよ",
    explanation = "dT( で左側の開き括弧の直後までを一気に逆方向削除できます。",
  },
  ["lv1_60"] = {
    title = "記号込みの変数変更 (cW)",
    mission = "`$total` を記号ごと `price` に書き換えよ",
    explanation = "$total のように記号を含む識別子は cW（大文字W）で丸ごと書き換えられます。",
  },
}
