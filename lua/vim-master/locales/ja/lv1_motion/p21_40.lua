return {
  ["lv1_21"] = {
    title = "インラインコメントの一撃削除 (D)",
    mission = "末尾のコメント ` # TODO: remove` を削除せよ",
    explanation = "t# で # の手前の空白に飛び、D で行末まで一撃で削除します。",
  },
  ["lv1_22"] = {
    title = "代入値の一撃書き換え (C)",
    mission = "代入される値 `false;` を `true;` に書き換えよ",
    explanation = "ff で false の先頭に飛び、C で行末まで消しつつ挿入モードに入れます。",
  },
  ["lv1_23"] = {
    title = "行末へのセミコロン追加 (A)",
    mission = "行末に抜けた `;` を追加せよ",
    explanation = "$a ではなく A を使えば、1キーで行末移動と挿入モード突入を同時に行えます。",
  },
  ["lv1_24"] = {
    title = "行頭への export 追加 (I)",
    mission = "関数宣言の先頭に `export ` を追加せよ",
    explanation = "カーソルが行の途中にあっても、I で行頭へ飛び即座に挿入できます。",
  },
  ["lv1_25"] = {
    title = "インデントを保った行頭挿入 (I)",
    mission = "インデントされた行の先頭に `return ` を追加せよ",
    explanation = "I は行頭（0列目）ではなく「最初の非空白文字の前」に入るためインデントを壊しません。",
  },
  ["lv1_26"] = {
    title = "行末の余分なカンマ削除 ($x)",
    mission = "行末の余分な `,` を削除せよ",
    explanation = "2f, で2つ目のカンマに直接飛んで x で削除します。",
  },
  ["lv1_27"] = {
    title = "行末の1文字削除 ($x)",
    mission = "行末に誤って付いた `;` を削除せよ",
    explanation = "$ で行末に飛び、x で最後の文字を削除します。",
  },
  ["lv1_28"] = {
    title = "行頭のコメントアウト解除 (^x)",
    mission = "先頭の `#` を削除してコメントを解除せよ",
    explanation = "^ で最初の非空白文字（#）に飛び、x で削除します。",
  },
  ["lv1_29"] = {
    title = "メソッドチェーン後半の切り捨て (D)",
    mission = "`.filter(...)` 以降を削除して `items.map(fn)` だけにせよ",
    explanation = "2f. で2つ目のドットに飛び、D で行末まで一括削除します。",
  },
  ["lv1_30"] = {
    title = "コロン以降の型注釈書き換え (C)",
    mission = "型注釈 `: string` を `: number` に変更せよ",
    explanation = "f:w で string の先頭に飛び、C で行末まで書き換えます。",
  },
  ["lv1_31"] = {
    title = "行全体の書き換え (S / cc)",
    mission = "`pass` の行を `return None` に書き換えよ（インデント維持）",
    explanation = "S（または cc）はインデントを自動維持したまま行全体を書き換えられます。",
  },
  ["lv1_32"] = {
    title = "矢印関数の戻り値変更 (C)",
    mission = "`=> null` の `null` を `{}` に変更せよ",
    explanation = "fn で null の先頭に飛び、C{}<Esc> で最短置換できます。",
  },
  ["lv1_33"] = {
    title = "C言語コメントの削除 (D)",
    mission = "` // debug` コメントを削除せよ",
    explanation = "f; でセミコロンに飛び、l で1つ右の空白へ移動して D で行末まで消します。",
  },
  ["lv1_34"] = {
    title = "配列要素への末尾カンマ追加 (A)",
    mission = "1行目の末尾に `,` を追加せよ",
    explanation = "A,<Esc> はJSONや構造体定義で最も頻繁に使う3打鍵です。",
  },
  ["lv1_35"] = {
    title = "行頭への async 追加 (I)",
    mission = "`def fetch():` の先頭に `async ` を追加せよ",
    explanation = "Iasync <Esc> でカーソルを戻す手間なく先頭へ追記できます。",
  },
  ["lv1_36"] = {
    title = "クエリ条件の削除 (D)",
    mission = "` WHERE deleted = 1` を削除して全件取得にせよ",
    explanation = "tW で WHERE の直前のスペースに飛び、D で行末まで消去します。",
  },
  ["lv1_37"] = {
    title = "デフォルト引数値の削除 (dt)",
    mission = "`timeout=10` の `=10` を消して `timeout` だけにせよ",
    explanation = "f= でイコールに飛び、dt) で閉じ括弧の手前まで削除します。",
  },
  ["lv1_38"] = {
    title = "行末の括弧とセミコロン追加 (A)",
    mission = "閉じ忘れの `);` を行末に追加せよ",
    explanation = "A);<Esc> で行末へ瞬時に閉じ括弧とセミコロンを補完できます。",
  },
  ["lv1_39"] = {
    title = "ポート番号の書き換え (C)",
    mission = "ポート番号 `8080` を `3000` に変更せよ",
    explanation = "f8 で8080の先頭に飛び、C で行末まで書き換えます。",
  },
  ["lv1_40"] = {
    title = "Markdown見出しのレベル追加 (I)",
    mission = "`# Title` を `## Title` に変更せよ",
    explanation = "I#<Esc> だけで先頭に # を1つ追加できます。",
  },
}
