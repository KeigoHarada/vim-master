return {
  ["lv2_01"] = {
    title = "波括弧ブロックの一括書き換え (ci{)",
    mission = "関数の中身をすべて消して `pass` だけにせよ",
    explanation = "波括弧の中ならどこでも ci{（または ciB）でインデントを保ったまま中身を丸ごと書き換えられます。",
  },
  ["lv2_02"] = {
    title = "ドットコマンド反復 (j.)",
    mission = "すべての `old_val` を `new_val` に変更せよ",
    explanation = "1行目を ciw で変更したら、次行からは j. の2打鍵だけで同じ変更を繰り返せます。",
  },
  ["lv2_03"] = {
    title = "HTML/XMLタグの中身書き換え (cit)",
    mission = "タグの中身を `Home` に変更せよ",
    explanation = "開始タグの属性上にカーソルがあっても、cit でタグに囲まれた内側を一撃で書き換えられます。",
  },
  ["lv2_04"] = {
    title = "丸括弧内の引数を一括置換 (cib)",
    mission = "`calc(a + b * c)` の引数を `total` に変更せよ",
    explanation = "cib（= ci(）を使えば、括弧内のどこにカーソルがあっても中身を一発で書き換えられます。",
  },
  ["lv2_05"] = {
    title = "丸括弧内の全消去 (dib)",
    mission = "`logger.info(user, req, res)` の引数をすべて消して `logger.info()` にせよ",
    explanation = "dib（= di(）3打鍵で、丸括弧の中の複数の引数を一網打尽に削除できます。",
  },
  ["lv2_06"] = {
    title = "丸括弧ごとの削除 (dab)",
    mission = "`return (a + b);` の外側の丸括弧ごと消して `return ;` にせよ",
    explanation = "dab（= da(）は丸括弧そのものを含めて削除します。",
  },
  ["lv2_07"] = {
    title = "波括弧エイリアスでの中身削除 (diB)",
    mission = "オブジェクト `{ id: 1, name: 'a' }` の中身を空にして `{}` にせよ",
    explanation = "diB は di{ と同じ動作です。位置を問わず波括弧内を空にできます。",
  },
  ["lv2_08"] = {
    title = "波括弧ブロックごとの削除 (daB)",
    mission = "`if (debug) { log(); }` の `{ log(); }` ブロックを括弧ごと削除せよ",
    explanation = "daB（= da{）で波括弧とその中身を丸ごと削除できます。",
  },
  ["lv2_09"] = {
    title = "角括弧内の配列要素を置換 (ci[)",
    mission = "`matrix[i + 1]` のインデックスを `0` に変更せよ",
    explanation = "ci[ で角括弧 `[...]` の中の式を一撃で `0` に置き換えられます。",
  },
  ["lv2_10"] = {
    title = "C# 属性の丸ごと削除 (da[)",
    mission = "`[Obsolete] public void Run()` から `[Obsolete]` を削除せよ",
    explanation = "da[ で角括弧 `[...]` ごと属性を消去できます。",
  },
  ["lv2_11"] = {
    title = "ジェネリクス型の中身書き換え (ci<)",
    mission = "`Promise<void>` を `Promise<string>` に変更せよ",
    explanation = "ci< で山括弧 `<...>` 内の型パラメータを即座に書き換えられます。",
  },
  ["lv2_12"] = {
    title = "ジェネリクス型の丸ごと削除 (da<)",
    mission = "`Array<number>` から `<number>` を削除せよ",
    explanation = "da< で `<number>` を山括弧ごと削除できます。",
  },
  ["lv2_13"] = {
    title = "ネストした外側の丸括弧を一撃削除 (2dib)",
    mission = "`outer(inner(x, y))` の `outer(...)` の中身をすべて消して `outer()` にせよ（カーソルは内側の `x`）",
    explanation = "内側の括弧の中にいても、カウント 2 を付けて 2dib（= d2ib）と打てば1段階外側の括弧の中身を消せます！",
  },
  ["lv2_14"] = {
    title = "ネストした外側の丸括弧を書き換え (2cib)",
    mission = "`assert(calc(a, b) == 10)` の括弧内全体を `true` に書き換えよ（カーソルは `a` の上）",
    explanation = "2cib を使うことで、内側の括弧から脱出することなく外側の括弧内を直接書き換えられます。",
  },
  ["lv2_15"] = {
    title = "ネストした内側の括弧ごと削除 (dab)",
    mission = "`fn(a + (b * c))` の `(b * c)` を括弧ごと削除して `fn(a + )` にせよ",
    explanation = "内側の括弧内にカーソルがある状態で dab を打てば、内側の括弧ペアだけが消えます。",
  },
  ["lv2_16"] = {
    title = "ネストした波括弧の外側の中身を削除 (2diB)",
    mission = "外側のブロックの中身を空にせよ（カーソルは内側の if ブロック内）",
    explanation = "2diB（= 2di{）で、内側の波括弧から外側の関数ブロック全体の中身を一撃で消去できます。",
  },
  ["lv2_17"] = {
    title = "行指向ビジュアルとの連携で波括弧ごと行削除 (vaBVd)",
    mission = "2〜4行目の `{ ... }` ブロックを行ごと完全に削除し、1行目と5行目だけにせよ",
    explanation = "daB だとインデントの空白や空行が残りますが、vaB で選択してから V（行選択）に切り替えて d すると行ごと綺麗に消せます！",
  },
  ["lv2_18"] = {
    title = "辞書の中身を別キーバリューに置換 (ciB)",
    mission = "波括弧の中身を `\"ok\": true` に書き換えよ",
    explanation = "1行JSONオブジェクトも ciB で中身を一掃して書き換えられます。",
  },
  ["lv2_19"] = {
    title = "タプルの要素を丸ごと置換 (cib)",
    mission = "`point = (10, 20, 30)` を `point = (0, 0)` に変更せよ",
    explanation = "cib でタプルの中身をまとめて書き換えます。",
  },
  ["lv2_20"] = {
    title = "2次元配列の内側だけ空にする (di[)",
    mission = "`grid = [[1, 2], [3, 4]]` の1つ目の内側配列を空 `[[], [3, 4]]` にせよ",
    explanation = "内側の角括弧内にカーソルがあれば、di[ で内側だけ正確に空にできます。",
  },
}
