return {
  ["lv1_61"] = {
    title = "不要な修飾子の削除 (dw)",
    mission = "`public static void` から `static ` を削除せよ",
    explanation = "w で次の単語に進み、dw で後続のスペースごと単語を削除します。",
  },
  ["lv1_62"] = {
    title = "2単語の一括削除 (2dw)",
    mission = "`unsigned long int` から `unsigned long ` を削除せよ",
    explanation = "2dw（または d2w）で2単語をスペースごと一撃で削除できます。",
  },
  ["lv1_63"] = {
    title = "WORD削除 (dW) による複合トークン消去",
    mission = "`--verbose=true ` オプションを丸ごと削除せよ",
    explanation = "小文字の dw だとハイフンやイコールで止まりますが、大文字の dW なら空白区切りで丸ごと消せます。",
  },
  ["lv1_64"] = {
    title = "WORD変更 (cW) によるパス差し替え",
    mission = "`/usr/local/bin/python` を `python3` に変更せよ",
    explanation = "スラッシュを含むパス全体は1つの WORD なので、cW で一括置換できます。",
  },
  ["lv1_65"] = {
    title = "スネークケースの一部削除 (df_)",
    mission = "`get_old_user()` から `old_` を削除して `get_user()` にせよ",
    explanation = "fo で old の先頭に飛び、df_ でアンダースコアまで削除します。",
  },
  ["lv1_66"] = {
    title = "単語末尾への追記 (ea)",
    mission = "1つ目の変数名 `user` を `users`（複数形）にせよ",
    explanation = "w で user に進み、ea で単語の末尾直後に挿入モードに入れます。",
  },
  ["lv1_67"] = {
    title = "前の単語の削除 (db)",
    mission = "カーソル位置（`Count`のC）から前の `total` を削除せよ",
    explanation = "db でカーソル位置の手前にある単語先頭までを逆方向に削除できます。",
  },
  ["lv1_68"] = {
    title = "修飾子の書き換え (cw)",
    mission = "`let` を `const` に変更せよ",
    explanation = "単語先頭からは cw で即座に単語を書き換えられます。",
  },
  ["lv1_69"] = {
    title = "戻り値型の変更 (cw)",
    mission = "`int calc()` の `int` を `double` に変更せよ",
    explanation = "行頭の単語は cw でそのまま変更できます。",
  },
  ["lv1_70"] = {
    title = "アクセス修飾子の変更 (cw)",
    mission = "`private` を `public` に変更せよ",
    explanation = "先頭にカーソルがあれば cw、途中でも ciw で変更できます。",
  },
  ["lv1_71"] = {
    title = "末尾の単語を空白ごと削除 ($daw)",
    mission = "行末の単語 `immediately` とその前の空白を削除せよ",
    explanation = "行末の単語を消す際、dw だと前の空白が残りますが daw なら前の空白も含めて綺麗に消せます。",
  },
  ["lv1_72"] = {
    title = "daw による空白込みの単語削除",
    mission = "`import os, sys` の `os, ` を削除せよ",
    explanation = "os, はカンマ込みで1つの WORD なので、wdW で空白ごと一撃で消せます。",
  },
  ["lv1_73"] = {
    title = "ハイフン繋ぎクラス名の削除 (dW)",
    mission = "`btn-primary ` クラスを削除せよ",
    explanation = "ハイフン繋ぎの単語は WORD 単位（B, W, dW, daW）で扱うと一発で操作できます。",
  },
  ["lv1_74"] = {
    title = "ハイフン繋ぎパッケージ名の変更 (ciW)",
    mission = "`vim-master` を `neovim` に変更せよ",
    explanation = "クォートで囲まれている場合は ciW よりも ci\" の方がクォート内だけ正確に置換できます。",
  },
  ["lv1_75"] = {
    title = "空白区切りの式を丸ごと置換 (ciW)",
    mission = "`a+b*c` を `total` に置換せよ",
    explanation = "空白で囲まれた `a+b*c` は ciW で1つの塊として一撃置換できます。",
  },
  ["lv1_76"] = {
    title = "関数呼び出し全体の置換 (cW)",
    mission = "`get_default()` を `0` に置換せよ",
    explanation = "括弧を含む `get_default()` も空白までが1つの WORD なので cW で一発置換できます。",
  },
  ["lv1_77"] = {
    title = "import元の変更",
    mission = "`from old_pkg import run` の `old_pkg` を `core` に変更せよ",
    explanation = "w で次の単語へ移動し、cw で書き換えます。",
  },
  ["lv1_78"] = {
    title = "SQLテーブル名の変更",
    mission = "`FROM temp_users WHERE` の `temp_users` を `users` に変更せよ",
    explanation = "全体を書き換えるより、ft で temp_users に飛び df_ で `temp_` だけ消す方が圧倒的に速いです。",
  },
  ["lv1_79"] = {
    title = "プレフィックス `is_` の削除 (df_)",
    mission = "`is_valid` を `valid` に変更せよ",
    explanation = "w で単語先頭に移動し、df_ で `is_` を消すだけで完了します。",
  },
  ["lv1_80"] = {
    title = "サフィックス `_temp` の削除 (f_dt)",
    mission = "`data_temp.json` から `_temp` を削除せよ",
    explanation = "f_ でアンダースコアに飛び、dt. でドットの手前まで削除します。",
  },
}
