let activeLanguage = "en";

export function load() {
  try {
    const storedLanguage = window.localStorage.getItem("cabanon.language");
    if (storedLanguage === "en" || storedLanguage === "fr") {
      activeLanguage = storedLanguage;
    }
  } catch {}

  updateDocumentLanguage();
  return activeLanguage;
}

export function current() {
  return activeLanguage;
}

export function save(language) {
  activeLanguage = language === "fr" ? "fr" : "en";

  try {
    window.localStorage.setItem("cabanon.language", activeLanguage);
  } catch {}

  updateDocumentLanguage();
}

function updateDocumentLanguage() {
  if (typeof document === "undefined") return;

  document.documentElement.lang = activeLanguage;
  document.title =
    activeLanguage === "fr"
      ? "Cabanon — Budget du foyer"
      : "Cabanon — Household budget";
}
