// Ids granted by `# yokai:` and `# note:` tags. Later chapters append their ids here.
export const yokaiIds = [
  'summit_kappa',
  'kokura_bells',
  'painted_clay',
  'castle_shachi',
  'okiteke_hori',
  'shadow_fox_bell',
  'shadow_minoh_sketch',
  'shadow_roof_stencil',
  'shadow_pond',
] as const;

export const noteIds = [
  'wakato_bridge',
  'naosu',
  'dotonbori',
  'kitchen_street',
  'harbour',
  'paper_kappa',
  'shadow_hakata_clay',
  'shadow_last_bow',
] as const;

export type Card = {
  kind: 'yokai' | 'note';
  titleJa: string;
  titleEn: string;
  ja: string;
  en: string;
};

// Facts are the verified items in docs/story/vol1-factcheck.md; the tour illustrations are fiction.
export const cards: Record<string, Card> = {
  summit_kappa: {
    kind: 'yokai',
    titleJa: '山頂の河童',
    titleEn: 'Summit kappa',
    ja: '「石と釘」では、地下に二つの河童の群れが封じられている。高塔山の頂の虚空蔵菩薩は「かっぱ地蔵」と呼ばれ、背中に釘がある。',
    en: 'In the story Ishi to Kugi, two bands of kappa are sealed underground. The statue of Kokūzō Bosatsu on the summit is called Kappa Jizō and has a nail in its back.',
  },
  wakato_bridge: {
    kind: 'note',
    titleJa: '赤い橋',
    titleEn: 'Red bridge',
    ja: '高塔山から、若戸大橋が見える。洞海湾の入口で、若松と戸畑を結んでいる。',
    en: 'From Takatōyama you can see Wakato Bridge, which joins Wakamatsu and Tobata at the mouth of Dōkai Bay.',
  },
  kokura_bells: {
    kind: 'yokai',
    titleJa: '小倉三鈴',
    titleEn: 'Kokura’s three bells',
    ja: '小倉の土鈴には、河童、歌舞伎「小笠原騒動」の白い狐、小倉祇園の太鼓が描かれている。',
    en: 'Kokura’s clay bells show a kappa, the white fox from the kabuki play Ogasawara Sōdō, and Kokura Gion drumming.',
  },
  painted_clay: {
    kind: 'yokai',
    titleJa: '素焼きの人形',
    titleEn: 'Painted clay',
    ja: '博多人形は、素焼きのあとで色をつける。色の前に、白い下地を塗ることもある。',
    en: 'Hakata dolls are painted after unglazed firing. A white ground can come before the colour.',
  },
  naosu: {
    kind: 'note',
    titleJa: 'なおす',
    titleEn: 'なおす',
    ja: '佳代の台所から。「洗ったら、食器棚になおす。」',
    en: 'From Kayo’s kitchen: “Once it’s washed, put it back in the cupboard.” Here なおす means putting away.',
  },
  dotonbori: {
    kind: 'note',
    titleJa: '道頓堀',
    titleEn: 'Dōtonbori',
    ja: '道頓堀の芝居と食べ物の歴史は、江戸時代にさかのぼる。',
    en: 'The district’s theatre and dining history reaches back to the Edo period.',
  },
  castle_shachi: {
    kind: 'yokai',
    titleJa: '鯱',
    titleEn: 'Shachi',
    ja: '名古屋城の屋根の鯱は、水を呼んで火を防ぐと信じられていた。',
    en: 'The roof creatures of Nagoya Castle were believed to call water and protect against fire.',
  },
  kitchen_street: {
    kind: 'note',
    titleJa: '台所の街',
    titleEn: 'Kitchen street',
    ja: 'かっぱ橋は、台所道具の専門街。本物そっくりの食品サンプルも売っている。',
    en: 'Kappabashi specialises in kitchenware and sells realistic food models.',
  },
  okiteke_hori: {
    kind: 'yokai',
    titleJa: '置いてけ堀',
    titleEn: 'Okiteke-bori',
    ja: '本所の話。姿の見えない声が、釣り人に「置いてけ」と言う。釣った魚は消えてしまう。',
    en: 'A tale from Honjo: an unseen voice tells anglers to leave their catch behind, and their fish vanish.',
  },
  harbour: {
    kind: 'note',
    titleJa: '港',
    titleEn: 'Harbour',
    ja: '若松は、筑豊の石炭を積み出した港。海沿いには、古い商業の建物が残っている。',
    en: 'Wakamatsu shipped coal from Chikuhō. Historic commercial buildings survive along the waterfront.',
  },
  paper_kappa: {
    kind: 'note',
    titleJa: 'トキの紙の小指',
    titleEn: "Toki's Paper Finger",
    ja: '火野葦平の『石と釘』では、山伏が二組の河童を高塔山の下に閉じこめる。この曲がった紙の小指は、架空の影絵の会「ペーパームーン」のためにトキが作った絵。前の河童のカードにはさむ、創作の付録。',
    en: "In Hino Ashihei's Stone and Nail, a mountain ascetic seals two rival bands of kappa beneath Takatōyama. This crooked paper finger is Toki's fictional illustration for Paper Moon, inserted beside the earlier kappa card. It is not a detail from the older tale.",
  },
  shadow_fox_bell: {
    kind: 'yokai',
    titleJa: '包み紙の白いきつね',
    titleEn: 'A white fox in wrapping paper',
    ja: '小倉三鈴の土鈴の一つは、地元の歌舞伎「小笠原騒動」の白い狐をかたどっている。トキが残りの包み紙で切った狐は、紙月の創作。',
    en: 'One of the Kokura Misuzu clay bells depicts the white fox from the local kabuki play Ogasawara Sōdō. Toki’s fox cut from leftover wrapping paper is fictional, made for Paper Moon.',
  },
  shadow_hakata_clay: {
    kind: 'note',
    titleJa: '夕食の布と博多人形',
    titleEn: 'Supper cloth and painted clay',
    ja: '博多人形は、素焼きのあとで色をつける。色の前に、白い下地を塗ることもある。アヤの絵はがきと夕食の布の絵は、この物語のための創作。',
    en: "Hakata dolls are painted after unglazed firing. A white ground may be applied before the colour. Aya's postcard and the supper-cloth illustration are fiction made for this story.",
  },
  shadow_minoh_sketch: {
    kind: 'yokai',
    titleJa: '旅の絵帳の天狗',
    titleEn: 'Tengu in the Touring Sketchbook',
    ja: '箕面では、十月の祭りに竹を持つ天狗が出る。この絵は、ペーパームーン一座の作り話。大阪の稽古部屋で開いた旅の絵帳の一枚。',
    en: 'At an October festival in Minoh, a tengu carries bamboo. This illustration is fiction from Paper Moon’s touring sketchbook, opened indoors in an Osaka rehearsal room.',
  },
  shadow_roof_stencil: {
    kind: 'yokai',
    titleJa: '工房の屋根の型紙',
    titleEn: 'The Workshop Roof Stencil',
    ja: '名古屋城の屋根の鯱は、水を呼び、火を防ぐと考えられていた。雨糸工房の型紙は、この物語の中の作り物。',
    en: "Nagoya Castle's roof creatures were believed to summon water against fire. Rainthread Workshop's stencil is fictional.",
  },
  shadow_pond: {
    kind: 'yokai',
    titleJa: '本所の置いてけ堀',
    titleEn: 'The Honjo pond tale',
    ja: '本所の「置いてけ堀」の話では、魚をつった人に、魚を置いていけという声がする。空のかごは、紙月の旅でトキが描き足した架空の絵。',
    en: 'In Honjo’s Leave-it-behind Moat tale, anglers hear a demand to leave their catch. Toki’s empty basket is a fictional addition from Paper Moon’s trip.',
  },
  shadow_last_bow: {
    kind: 'note',
    titleJa: '最後のおじぎ',
    titleEn: 'The Last Bow',
    ja: '【創作】ペーパームーンでは、最後のおじぎに紙人形を使う前に、持ち主に聞く。アヤの開いた手の上へ、原画が戻る。この物語の一座だけの決まりで、土地の伝承ではない。',
    en: "Fiction: Paper Moon asks the owner before using the cut-paper figure for the final bow. The master returns to Aya's open palm. This is a private custom of the fictional troupe, not a local tradition.",
  },
};
