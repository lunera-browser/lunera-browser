// Lunera (Browser) – Name und Version. Die Version steht nur in firefox.js.
export const APP_NAME = 'Lunera';
export const APP_VERSION = globalThis.Services?.prefs.getStringPref('lunera.version', '') || '';

// Slogans fuer Registrierung und Setup, nacheinander wie getippt angezeigt.
// Je Sprache eigene Sprüche, die dort natürlich klingen (keine Übersetzungen der deutschen).
export const APP_SLOGANS_BY_LANG = {
  de: [
    'Ein bisschen Licht für jede Seite.',
    'Deine Daten bleiben bei dir.',
    'Privat surfen, ganz selbstverständlich.',
    'Das Web, aufgeräumt.',
    'Leise. Schnell. Privat.',
    'Dein Browser. Deine Regeln.',
    'Werbung bleibt draußen, du bleibst du.',
    'Weniger Lärm, mehr Web.'
  ],
  en: [
    'The web, minus the noise.',
    'Your data stays yours.',
    'The web, the way it should be.',
    'Quiet. Fast. Private.',
    'You browse. Nobody watches.',
    'Your browser. Your rules.',
    'Calm in a loud web.',
    'Ads stay out. You stay you.'
  ],
  nl: [
    'Surfen bij maanlicht.',
    'Het web, lekker opgeruimd.',
    'Jouw gegevens blijven van jou.',
    'Snel, licht en helemaal van jou.',
    'Privé surfen, gewoon standaard.'
  ],
  fr: [
    'Naviguer au clair de lune.',
    'Le web, en toute discrétion.',
    'Tes données restent chez toi.',
    'Léger, rapide, à toi.',
    'Moins de bruit, plus de web.'
  ],
  es: [
    'Navega a la luz de la luna.',
    'Tus datos, siempre contigo.',
    'Rápido, ligero y tuyo.',
    'El web, sin ruido.',
    'Privacidad sin complicaciones.'
  ],
  ja: [
    '月あかりのように、静かに。',
    'あなたのデータは、あなたのもの。',
    '軽やかに、すばやく。',
    'すっきり、心地よいウェブを。'
  ],
  pl: [
    'Surfuj w blasku księżyca.',
    'Twoje dane zostają u ciebie.',
    'Lekko, szybko, po swojemu.',
    'Internet bez zbędnego hałasu.'
  ],
  zh: [
    '在月光下畅游网络。',
    '你的数据，只属于你。',
    '轻盈、快速、随心。',
    '清爽上网，不被打扰。'
  ],
  cs: [
    'Surfuj ve svitu měsíce.',
    'Tvoje data zůstávají u tebe.',
    'Lehce, rychle, po svém.',
    'Web bez zbytečného hluku.'
  ]
};
// Rückwärtskompatibel (Android-App und ältere Stellen)
export const APP_SLOGANS = APP_SLOGANS_BY_LANG.de;
