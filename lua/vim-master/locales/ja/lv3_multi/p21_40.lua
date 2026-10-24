return {
  ["lv3_21"] = {
    title = "* + cgn + . による単語一括置換",
    mission = "3箇所の `user_id` をすべて `acc_id` に変更せよ",
    explanation = "* でカーソル下の単語を検索し、cgn で1つ書き換えたら、あとは . を押すだけで次のマッチ箇所へ自動ジャンプして置換できます！",
  },
  ["lv3_22"] = {
    title = "関数名を壊さない単語境界検索 (* + cgn)",
    mission = "`getTemp()` の Temp は変えず、変数名 `temp` 3箇所だけを `data` に変更せよ",
    explanation = "* は単語境界（\\<temp\\>）で検索するため、getTemp には反応せず変数 temp だけを cgn + . で安全に置換できます。",
  },
  ["lv3_23"] = {
    title = "検索マッチのスキップと置換 (* + n + cgn)",
    mission = "2行目の `val` だけは残し、1・3・4行目の `val` を `num` に変更せよ",
    explanation = "* で2行目に飛んだあと n で3行目へスキップし、そこで cgnnum<Esc>.. と打てば2行目だけを避けて置換できます。",
  },
  ["lv3_24"] = {
    title = "2行目だけスキップする cgn ワークフロー",
    mission = "1行目と3行目の `foo` だけを `bar` に変更せよ（2行目は維持）",
    explanation = "* で2行目に飛んだら n でスキップし、3行目と1行目にだけ cgn と . を適用します。",
  },
  ["lv3_25"] = {
    title = "* + dgn + . によるキーワード連続削除",
    mission = "3行の `static` をすべて削除せよ",
    explanation = "dgn（delete global next）を使えば、検索にマッチした単語を . 1打鍵で次々と消去できます。",
  },
  ["lv3_26"] = {
    title = "部分文字列検索 + cgn によるプレフィックス一括変更",
    mission = "`old_name, old_age, old_role` の `old` をすべて `new` に変更せよ",
    explanation = "/old<CR> で部分一致検索してから cgnnew<Esc>.. を使えば、異なる変数名の共通プレフィックスだけを一網打尽に書き換えられます！",
  },
  ["lv3_27"] = {
    title = "逆方向検索 (#) + cgn",
    mission = "末尾行にあるカーソルから、全3箇所の `err` を `e` に変更せよ",
    explanation = "# は * の逆方向（上方向）へ同じ単語を検索します。そのまま cgne<Esc>.. で全箇所を置換できます。",
  },
  ["lv3_28"] = {
    title = "関数宣言とプロパティ参照の同時リネーム (* + cgn)",
    mission = "2箇所の `fetchUser` を `loadUser` に変更せよ",
    explanation = "*cgnloadUser<Esc>. でLSPがなくても瞬時にシンボル名をリネームできます。",
  },
  ["lv3_29"] = {
    title = "空白込み検索 + dgn で `mut ` を一括削除",
    mission = "3行の `mut `（後ろの空白込み）をすべて削除せよ",
    explanation = "/mut <CR> のようにスペースまで含めて検索し、dgn.. を打つと余分な空白を残さず綺麗に消去できます！",
  },
  ["lv3_30"] = {
    title = "開始・終了タグの一括変更 (/h2 + cgn)",
    mission = "2行にある `<h2>...</h2>`（計4箇所の `h2`）をすべて `h3` に変更せよ",
    explanation = "/h2<CR>cgnh3<Esc>... で、開始タグと閉じタグのタグ名をまとめて変更できます。",
  },
  ["lv3_31"] = {
    title = "関数呼び出し名の一括差し替え (/print + cgn)",
    mission = "3行の `print` をすべて `logger.info` に変更せよ",
    explanation = "/print<CR>cgnlogger.info<Esc>.. で複数行の関数名を一括置換します。",
  },
  ["lv3_32"] = {
    title = "SQL テーブルエイリアスの一括変更 (* + cgn)",
    mission = "4箇所のテーブル別名 `u` をすべて `usr` に変更せよ",
    explanation = "* は1文字の単語 `u` でも単語境界で正確にマッチするため、users の中の u を壊さずに `u` だけを一括置換できます！",
  },
  ["lv3_33"] = {
    title = "カラーコードの一括変更 (/ + cgn)",
    mission = "2箇所の `ff0000` を `00ff00` に変更せよ",
    explanation = "/ff0000<CR>cgn00ff00<Esc>. で複数箇所の定数値を安全に置換できます。",
  },
  ["lv3_34"] = {
    title = "離れた行にあるプレフィックスの一括変更",
    mission = "3箇所の `todo` をすべて `done` に変更せよ",
    explanation = "間に別の行（ok_1）が挟まっていても、/todo<CR>cgndone<Esc>.. なら自動で対象行だけにジャンプして置換します。",
  },
  ["lv3_35"] = {
    title = "テスト関数プレフィックスの一括変更",
    mission = "2箇所の `test_` の `test` を `spec` に変更せよ",
    explanation = "/test<CR>cgnspec<Esc>. で間の helper() を飛ばして置換できます。",
  },
  ["lv3_36"] = {
    title = "プロトコル http から https への一括変更",
    mission = "3行の `http` をすべて `https` に変更せよ",
    explanation = "/http<CR>cgnhttps<Esc>..（または矩形選択）で一括更新できます。",
  },
  ["lv3_37"] = {
    title = "JSONの真偽値一括反転 (* + cgn)",
    mission = "3箇所の `false` をすべて `true` に変更せよ",
    explanation = "最初の false の上で *cgntrue<Esc>.. を叩くだけで、列の位置がバラバラな値も一括変更できます！",
  },
  ["lv3_38"] = {
    title = "型推論 var から明示的型 int への一括変更",
    mission = "3行の `var` をすべて `int` に変更せよ",
    explanation = "*cgnint<Esc>.. で同一キーワードを最小打鍵で置換できます。",
  },
  ["lv3_39"] = {
    title = "TODO コメントの一括 DONE 化",
    mission = "2箇所の `TODO` を `DONE` に変更せよ",
    explanation = "*cgnDONE<Esc>. で散らばった TODO タグを一瞬で更新できます。",
  },
  ["lv3_40"] = {
    title = "Python の self から cls への一括変更",
    mission = "3行の `self` をすべて `cls` に変更せよ",
    explanation = "*cgncls<Esc>.. でクラスメソッド化に伴うレシーバ変更を10打鍵で完了できます。",
  },
}
