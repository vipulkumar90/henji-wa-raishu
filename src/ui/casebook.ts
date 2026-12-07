// Ids granted by `# yokai:` and `# note:` tags. Later chapters append their ids here.
export const yokaiIds = [
  'summit_kappa',
  'kokura_bells',
  'painted_clay',
  'castle_shachi',
  'okiteke_hori',
] as const;

export const noteIds = [
  'wakato_bridge',
  'naosu',
  'dotonbori',
  'kitchen_street',
  'harbour',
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
};
