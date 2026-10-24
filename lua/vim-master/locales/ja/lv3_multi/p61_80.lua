return {
  ["lv3_61"] = {
    title = ":%norm A; で全行末にセミコロン追加",
    mission = "長さがバラバラな4行すべての末尾に ; を一括追加せよ",
    explanation = ":%norm A;<CR> でバッファ全行に対してノーマルモードの A; を一括実行できます。",
  },
  ["lv3_62"] = {
    title = ":%norm A, で全行末にカンマ追加",
    mission = "すべての文字列行の末尾にカンマ , を一括追加せよ",
    explanation = ":%norm A,<CR> で全行の行末に , を追加できます。",
  },
  ["lv3_63"] = {
    title = ":%norm $x で全行末の1文字を一括削除",
    mission = "全行の末尾にあるセミコロン ; を一括削除せよ",
    explanation = ":%norm $x<CR> で各行の末尾へ移動して1文字削除を一括実行します。",
  },
  ["lv3_64"] = {
    title = ":%norm x で全行頭のコメント記号を削除",
    mission = "全行の先頭にある # を一括削除せよ",
    explanation = ":%norm x<CR> で各行の先頭1文字を一括削除できます。",
  },
  ["lv3_65"] = {
    title = ":%norm dw で全行の先頭番号を一括削除",
    mission = "各行の先頭にある連番と空白（01 など）を一括削除せよ",
    explanation = ":%norm dw<CR> で全行の先頭1単語を一括削除できます。",
  },
  ["lv3_66"] = {
    title = ":%norm I// でインデントを保ってコメント化",
    mission = "インデント幅が異なる全行のコード先頭に // を一括挿入せよ",
    explanation = ":%norm I// <CR> を使うと、各行の非空白文字の先頭に // を挿入できます。",
  },
  ["lv3_67"] = {
    title = ":%norm ^dw でインデント後の先頭単語を削除",
    mission = "インデント幅が異なる全行から let だけを一括削除せよ",
    explanation = ":%norm ^dw<CR> で各行の非空白先頭へ移動してから1単語削除できます。",
  },
  ["lv3_68"] = {
    title = ":%norm f:D でコロン以降を一括切り落とし",
    mission = "各行の最初の : から行末までを一括削除し、ユーザー名だけを残せ",
    explanation = ":%norm f:D<CR> で各行の : を探してそこから行末まで削除できます。",
  },
  ["lv3_69"] = {
    title = ":%norm f=lD で環境変数の値だけを一括消去",
    mission = "各行の = は残したまま、右辺の値だけを一括削除せよ",
    explanation = ":%norm f=lD<CR> で = の1つ右から行末までを一括削除します。",
  },
  ["lv3_70"] = {
    title = ":%norm dib で全行の丸括弧内を一括消去",
    mission = "すべての関数呼び出しの引数（丸括弧の中身）を一括で空にせよ",
    explanation = ":%norm dib<CR> で各行の () 内テキストオブジェクトを一括削除できます。",
  },
  ["lv3_71"] = {
    title = ':%norm di" で全行のクォート内を一括消去',
    mission = 'すべての行のダブルクォート "" の中身を一括で空にせよ',
    explanation = ':%norm di"<CR> で各行のクォート内テキストを一括削除できます。',
  },
  ["lv3_72"] = {
    title = ':%norm ci"ok で全行のクォート内を一括置換',
    mission = 'すべての行のダブルクォートの中身を "ok" に一括変更せよ',
    explanation = ':%norm ci"ok<CR> のように :norm 内では末尾の <Esc> を省略して入力できます。',
  },
  ["lv3_73"] = {
    title = ":%norm di] で全行の角括弧内を一括消去",
    mission = "すべての配列添字 [] の中身を一括で空にせよ",
    explanation = ":%norm di]<CR> で各行の角括弧内を一括削除します。",
  },
  ["lv3_74"] = {
    title = ":%norm gUiw で全行の先頭単語を大文字化",
    mission = "各行のHTTPメソッド（先頭単語）を一括で大文字にせよ",
    explanation = ":%norm gUiw<CR> で全行の先頭単語を一括で大文字に変換できます。",
  },
  ["lv3_75"] = {
    title = ":%norm guiw で全行の先頭単語を小文字化",
    mission = "各行の先頭にある定数名を一括で小文字にせよ",
    explanation = ":%norm guiw<CR> で全行の先頭単語を一括で小文字に変換できます。",
  },
  ["lv3_76"] = {
    title = ":%norm ~ で全行の先頭文字を大文字化",
    mission = "各行の先頭1文字だけを一括で大文字に反転せよ",
    explanation = ":%norm ~<CR> で全行の先頭1文字のケースを反転できます。",
  },
  ["lv3_77"] = {
    title = "vip:norm A, で段落内の行末にだけカンマ追加",
    mission = "最初の段落の3行の末尾にだけ , を追加せよ",
    explanation = "vip で段落を選択してから :norm A,<CR> を実行すると選択範囲だけに適用されます。",
  },
  ["lv3_78"] = {
    title = "vip:norm I# で段落だけを一括コメント化",
    mission = "最初の段落の3行の先頭にだけ # を追加せよ",
    explanation = "vip:norm I# <CR> で選択した段落だけに一括挿入できます。",
  },
  ["lv3_79"] = {
    title = ":2,4norm A; で指定行範囲の末尾にセミコロン追加",
    mission = "関数本体である2〜4行目の末尾にだけ ; を一括追加せよ",
    explanation = ":2,4norm A;<CR> で行範囲を指定してノーマルコマンドを一括実行できます。",
  },
  ["lv3_80"] = {
    title = ":%norm ciw で全行の宣言キーワードを統一",
    mission = "各行の先頭キーワード（let, const, var）をすべて local に統一せよ",
    explanation = ":%norm ciwlocal<CR> で全行の先頭単語を一括で local に書き換えられます。",
  },
}
