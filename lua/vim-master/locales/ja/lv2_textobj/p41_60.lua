return {
  ["lv2_41"] = {
    title = "空白を消さずにクォートごと書き換え (c2i\")",
    mission = "文字列 `\"100\"` をクォートごと数値の `100` に変更せよ（前のスペースを維持）",
    explanation = "ca\" は直前のスペースまで消してしまいますが、c2i\"（2段階の inner quote）を使うと前のスペースを残したままクォートごと書き換えられます！",
  },
  ["lv2_42"] = {
    title = "空白を消さずにシングルクォートごと書き換え (c2i')",
    mission = "`'true'` をクォートごと真偽値の `true` に変更せよ（前のスペースを維持）",
    explanation = "c2i' も同様に、直前のスペースを消さずにシングルクォートごと置換できる裏技です。",
  },
  ["lv2_43"] = {
    title = "クォートを丸括弧へ変更 (f\"r(f\"r))",
    mission = "`\"hello\"` のダブルクォートを丸括弧 `(hello)` に変更せよ",
    explanation = "f\"r( で開始クォートを ( にし、続けて f\"r) で閉じクォートを ) に変更します。",
  },
  ["lv2_44"] = {
    title = "f と ;. によるクォート種類の最速変更",
    mission = "`\"hello\"` を `'hello'` に6打鍵で変更せよ",
    explanation = "f\"r' で開始クォートを書き換え、;.（ドットの公式）で閉じクォートも書き換えるのがバニラVim最速の6打鍵です！",
  },
  ["lv2_45"] = {
    title = "段落オブジェクトで関数丸ごと削除 (dap)",
    mission = "真ん中の `unused()` 関数（空行区切りの段落）を空行ごと綺麗に削除せよ",
    explanation = "dap（delete around paragraph）は段落本体だけでなく直後の空行も一緒に消すため、空行が2連続にならず綺麗に消せます！",
  },
  ["lv2_46"] = {
    title = "段落の中身だけ削除して空行を残す (dip)",
    mission = "真ん中の設定ブロックの行だけ消して空行は残せ",
    explanation = "dap を使うことでブロックと余分な空行1つをまとめて消去できます。",
  },
  ["lv2_47"] = {
    title = "段落の丸ごと複製 (yap}p)",
    mission = "1つ目のブロックを空行込みでそのまま下に複製せよ",
    explanation = "yap で空行込みの段落をヤンクし、P でその場に貼り付けるだけで空行区切りを保ったまま複製できます！",
  },
  ["lv2_48"] = {
    title = "2つの段落（関数）の順序入れ替え (dap}p)",
    mission = "`func_b` と `func_a` の段落の順序を入れ替えよ",
    explanation = "dap で1つ目の関数を切り取り、} で次の段落末尾に飛んで p で貼り付けると関数単位の入れ替えが5打鍵で完了します！",
  },
  ["lv2_49"] = {
    title = "段落全体をコメントブロックから書き換え (cip)",
    mission = "2〜3行目のコメント段落を `# Ready` の1行に書き換えよ",
    explanation = "連続する非空行は1つの段落（ip）として扱われるため、cip でまとめて1行に書き換えられます。",
  },
  ["lv2_50"] = {
    title = "段落全体を大文字化 (gUip)",
    mission = "1つ目の段落の2行をすべて大文字に変換せよ",
    explanation = "gUip で空行までの段落全体を一撃で大文字に変換できます。",
  },
  ["lv2_51"] = {
    title = "文オブジェクトによる1文削除 (das)",
    mission = "2文目の `Remove this sentence.` を後ろのスペースごと削除せよ",
    explanation = "das（delete around sentence）はピリオド区切りの1文を余分な空白ごと綺麗に削除します！",
  },
  ["lv2_52"] = {
    title = "文オブジェクトによる1文書き換え (cis)",
    mission = "真ん中の文 `It is broken.` を `It works.` に書き換えよ",
    explanation = "cis（change inner sentence）で文のどこにカーソルがあってもその1文だけを書き換えられます。",
  },
  ["lv2_53"] = {
    title = "daW による記号付き要素の空白込み削除",
    mission = "スペース区切りのオプションから `--dry-run ` を削除せよ",
    explanation = "ハイフンを含むオプションの上にカーソルがあるとき、daW なら前後のハイフンも後ろの空白も3打鍵で消せます！",
  },
  ["lv2_54"] = {
    title = "ciW によるURL全体の書き換え",
    mission = "URLの上にカーソルがある状態から、URL全体を `localhost` に書き換えよ",
    explanation = "URLの途中にカーソルがあっても、ciW なら空白までのURL全体を一撃で置換できます。",
  },
  ["lv2_55"] = {
    title = "クォート内の文字列を大文字化 (gUi\")",
    mission = "`\"utf-8\"` の中身を大文字 `\"UTF-8\"` に変換せよ",
    explanation = "gU（大文字化）+ i\"（クォート内）で、クォート内の文字列だけを一撃で大文字化できます！",
  },
  ["lv2_56"] = {
    title = "丸括弧内の文字を小文字化 (guib)",
    mission = "`Lower(HELLO_WORLD)` の括弧内を小文字 `Lower(hello_world)` にせよ",
    explanation = "guib（= gui(）で丸括弧内だけを小文字に変換できます。",
  },
  ["lv2_57"] = {
    title = "単語途中のカーソルから空白込み削除 (daw)",
    mission = "`const   unused   = 1;`（カーソルは `unused` の真上）から `unused` と後ろの空白を削除せよ",
    explanation = "単語の途中にカーソルがあるときは dw ではなく daw を使うことで、先頭に戻らず空白ごと消せます。",
  },
  ["lv2_58"] = {
    title = "2単語をまとめて変更 (2caw)",
    mission = "`unsigned int count` の `unsigned int` を `size_t` に変更せよ",
    explanation = "2cw で2単語分を一括で書き換えられます。",
  },
  ["lv2_59"] = {
    title = "バッククォート引数の丸ごと削除 (da`)",
    mission = "`log(`temp`)` の引数をバッククォートごと削除して `log()` にせよ",
    explanation = "da` でバッククォート自身を含めて削除できます。",
  },
  ["lv2_60"] = {
    title = "クォートの剥がし技 (yi\"v2i\"p)",
    mission = "`\"value\"` のダブルクォートだけを剥がして変数 `value` にせよ（文字再入力なし）",
    explanation = "yi\" で中身をヤンクし、v2i\"p（空白を含めずクォートごと選択してペースト）すると、スペースを壊さずにクォートだけを剥がせます！",
  },
}
