return {
  ["lv2_21"] = {
    title = "タグ内テキストの削除 (dit)",
    mission = "`<p>Loading...</p>` の中身を空にして `<p></p>` にせよ",
    explanation = "dit（delete inner tag）でタグで囲まれた中身だけを一撃で削除できます。",
  },
  ["lv2_22"] = {
    title = "要素全体の削除 (dat)",
    mission = "`<span>New!</span>` をタグごと削除せよ",
    explanation = "内側のタグ上にカーソルを置いて dat（delete around tag）を打てば、開始・終了タグごと消去できます。",
  },
  ["lv2_23"] = {
    title = "ネストした内側タグごと中身のテキストへ置換 (cat)",
    mission = "`<p>Hello <b>world</b>!</p>` の `<b>world</b>` をタグごと `vim` に置換せよ",
    explanation = "cat（change around tag）で <b>...</b> 全体を取り除いてそのまま文字を入力できます。",
  },
  ["lv2_24"] = {
    title = "ラッパータグの剥がし技 (yiwvatp)",
    mission = "`<span>Hello</span>` のタグだけを剥がして `Hello` だけにせよ（テキスト再入力なし）",
    explanation = "yiw で中の単語をヤンクし、vat でタグ全体を選択して p で上書きすると、surround プラグインなしでタグを剥がせます！",
  },
  ["lv2_25"] = {
    title = "複数語を含むタグの剥がし技 (yitvatp)",
    mission = "`<em>Very Important</em>` の `<em>` タグだけを剥がして中の文字列を残せ",
    explanation = "yit でタグの中身全体をヤンクし、vatp でタグ全体に上書きペーストすれば、何単語あっても7打鍵でタグを剥がせます！",
  },
  ["lv2_26"] = {
    title = "複数行HTMLタグの中身一括置換 (cit)",
    mission = "`<ul>` の中の `<li>` 群をすべて消して `<li>Empty</li>` にせよ（カーソルは `<ul>` 上）",
    explanation = "親の <ul> タグ上で cit を使うと、複数行の子要素を丸ごと置き換えられます。",
  },
  ["lv2_27"] = {
    title = "親タグの中身を一撃クリア (dit)",
    mission = "`<div>` の中の子要素をすべて消して `<div></div>` にせよ（カーソルは1行目）",
    explanation = "親の <div> タグ上にカーソルがあれば、dit 3打鍵で中の改行も子要素もすべて消去されます。",
  },
  ["lv2_28"] = {
    title = "開始タグの属性を一括削除 (ci<)",
    mission = "`<div class=\"box\" id=\"main\">Text</div>` の開始タグから属性をすべて消して `<div>Text</div>` にせよ",
    explanation = "開始タグは <...> で囲まれているため、ci<div<Esc>（または f d>）で属性を一掃できます。",
  },
  ["lv2_29"] = {
    title = "開始タグの属性だけ削除 (f dt>)",
    mission = "`<a href=\"https://example.com\">Link</a>` の属性を消して `<a>Link</a>` にせよ",
    explanation = "f Space でタグ名直後のスペースに飛び、dt> で閉じ山括弧の手前まで削除すると属性だけ綺麗に消えます！",
  },
  ["lv2_30"] = {
    title = "XML要素の値を書き換え (cit)",
    mission = "`<port>8080</port>` の値を `3000` に変更せよ",
    explanation = "行頭（開始タグの上）からでもそのまま cit でタグの値を書き換えられます。",
  },
  ["lv2_31"] = {
    title = "閉じタグ上にカーソルがある状態からの cit",
    mission = "`<title>Old</title>` を `<title>New</title>` に変更せよ（カーソルは閉じタグ上）",
    explanation = "閉じタグ `</title>` の上にカーソルがあっても、cit は自動で対応する開始タグとの間を対象にします。",
  },
  ["lv2_32"] = {
    title = "2段階外側のタグの中身を置換 (2cit)",
    mission = "内側の `<span>` 内にカーソルがある状態から、外側の `<p>` の中身ごと `Done` に書き換えよ",
    explanation = "2cit を使うことで、内側の <span> ではなく1つ外側の <p> タグの中身全体を一撃で置換できます。",
  },
  ["lv2_33"] = {
    title = "2段階外側のタグごと削除 (2dat)",
    mission = "内側の `<b>` 内にカーソルがある状態から、外側の `<li>...</li>` ごと削除せよ",
    explanation = "2dat で内側の <b> の1つ外側にある <li>...</li> 丸ごと削除できます。",
  },
  ["lv2_34"] = {
    title = "タグ内の文字列を大文字化 (gUit)",
    mission = "`<th>name</th>` のタグ内テキストを大文字 `<th>NAME</th>` に変換せよ",
    explanation = "オペレータ gU（大文字化）とテキストオブジェクト it（タグ内）を組み合わせた gUit で4打鍵で完了します！",
  },
  ["lv2_35"] = {
    title = "タグ内の文字列を小文字化 (guit)",
    mission = "`<code>TRUE</code>` の中身を小文字 `<code>true</code>` に変換せよ",
    explanation = "guit でタグ名を壊すことなく中身だけを小文字に変換できます。",
  },
  ["lv2_36"] = {
    title = "1つ目のタグの中身を2つ目のタグへコピー (yit)",
    mission = "1行目の `<p>` の中身をヤンクし、2行目の空の `<p></p>` の中へ貼り付けよ",
    explanation = "yit でタグ内をヤンクするとカーソルは列3（Hの上）に移動するため、j のあと F> で左の > に飛んで p を押せばタグ内にぴったり入ります。",
  },
  ["lv2_37"] = {
    title = "JSX コンポーネントの子要素置換 (cit)",
    mission = "`<Button>{label}</Button>` の中身を `Save` に変更せよ",
    explanation = "React/JSX のコンポーネントタグも標準の cit でそのまま操作できます。",
  },
  ["lv2_38"] = {
    title = "自己終了タグへの変換",
    mission = "`<div></div>` を `<div />` に変更せよ",
    explanation = "f> で最初の > に飛び、C /><Esc> で後ろの閉じタグごと書き換えるのが最短です。",
  },
  ["lv2_39"] = {
    title = "同じ行の2つ目のタグの中身を変更",
    mission = "`<td>Alice</td><td>Guest</td>` の `Guest` を `Admin` に変更せよ",
    explanation = "$ で行末（2つ目の閉じタグ上）に飛んでから cit を使えば、2つ目のタグ内を一発で書き換えられます！",
  },
  ["lv2_40"] = {
    title = "同じ行の2つ目のタグごと削除 ($dat)",
    mission = "`<span>A</span><span>B</span>` の後ろの `<span>B</span>` を削除せよ",
    explanation = "$ で行末に飛んで dat を打つだけで、末尾のタグ要素を4打鍵で消去できます。",
  },
}
