# Sensor Logger Android 1.72 — language selection and device-locale fallback

**Target:** original Android 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** Hermes v99 pseudo-source from the original 1.72 bundle.  
**Evidence class:** static module/StateProvider/UI reconstruction. No OS-locale-change or device-language fixture was run.

## 1. Result

The initial UI language is selected from the device's first Expo Localization locale, with one explicit Chinese-region normalization. The i18n instance is configured with English as its default/fallback language.

A saved in-app language preference overrides the device-derived locale in the root App component. The device-derived locale is **not** written into the persisted state as a language preference by the getter or initial i18n setup. Thus:

- **No saved preference:** use the first device locale; if it is unsupported by Sensor Logger's translation catalogue, the Settings selector reports English and i18next falls back to English.
- **Saved supported preference:** the root App applies that code to i18n.locale.
- **Settings selection:** writes the chosen language code to the persisted language setting.
- **Restore Settings:** deliberately clears the saved language and calls setLocaleToDevice(), returning language selection to the current device locale.

The getter has no hardcoded English fallback. English fallback occurs in the i18n configuration and the localeUsed() selector, which are separate mechanisms.

## 2. Supported language catalogue

The supported code-to-label map is constructed in the language/i18n module (HBC module **1319**, around **532662**):

| Code | Display label |
|---|---|
| en | English |
| es | Español |
| zh | 简体中文 |
| zh-TW | 繁體中文 |
| ja | 日本語 |
| de | Deutsch |
| fr | Français |
| pt | Português |
| ko | 한국어 |
| hi | हिन्दी |
| vi | Tiếng Việt |
| tr | Türkçe |
| id | Bahasa Indonesia |

These values are the UI catalogue. A device locale such as en-US or es-MX is not automatically considered one of these keys just because its base language is supported; the source compares the locale code as returned/normalized against the exact supported-map key.

**Anchor:** supportedLanguages declaration **532662–532663**.

## 3. i18n module initialization from the device

The language module constructs an i18n instance using the translation resources for the 13 supported keys and the imported i18n constructor (HBC **532662–532697**).

It then reads the first entry returned by Expo Localization's getLocales():

1. getLocales()[0]
2. Read languageCode and regionCode.
3. If languageCode === "zh" and the region is TW, HK or MO, set i18n.locale = "zh-TW".
4. Otherwise set i18n.locale = languageCode.
5. Set i18n.defaultLocale = "en" and i18n.enableFallback = true.

This initialization is performed in the language module itself, not by the Settings screen and not by a later state getter.

**Anchors:** language and region selection **532698–532720**; English default and fallback enablement **532721–532724**.

### Expo Localization wrapper

The localization dependency is wrapped by the app's module **1547**, whose exports include getLocales and getCalendars (HBC **564858–565119**). Its native module is ExpoLocalization (HBC **565171–565180**). The i18n language module imports the locale helper and calls it during its own initialization.

The language module also exports a setLocaleToDevice() function. It repeats the same first-locale and Chinese-region mapping. It is not the normal state getter and should not be mistaken for a persisted-setting default.

**Anchors:** module 1547 export/dependency list **564858–564882**; native module acquisition **565171–565180**; setLocaleToDevice implementation **532408–532441**.

## 4. Persisted preference and root-App override

The StateProvider selector getLanguage(state) returns state.language directly; it does not supply "en", the device locale or another fallback. setLanguage(state, language) patches the language property.

- Getter: HBC **574305–574319**.
- Setter: HBC **574320–574329**.

The root App's AppView obtains the store state and calls getLanguage(state) (HBC **221312–221349**). It compares the result with null using JavaScript's loose inequality:

- If the preference is nullish (null or undefined), it does not assign i18n.locale; the device-derived locale already configured by the language module remains active.
- If a non-null preference exists, the root App assigns that value to i18n.locale (HBC **221350–221354**).

This creates a clear precedence order: **saved explicit language preference > device locale > English i18n fallback**. The first device locale is not automatically persisted as state.language.

**Source interpretation:** the comparison is language != null, not a truthiness check. Do not treat an empty string, unsupported language key or malformed saved value as equivalent to no preference without checking the downstream i18n behavior.

## 5. Unsupported locales and the Settings selector

The exported localeUsed() helper (HBC **532391–532407**) returns:

~~~javascript
if (i18n.locale in supportedLanguages) {
  return i18n.locale;
}
return "en";
~~~

The Settings languageSetting control (HBC **1186374–1186430**) uses this result to determine the selected option:

- It creates the option list from Object.values(supportedLanguages).
- It selects supportedLanguages[localeUsed()].
- When the user selects a display label, it finds the matching key in supportedLanguages and calls setLanguage(state, key).

The UI therefore presents English as the selected option when the current i18n locale is not an exact supported key. The i18n instance also has defaultLocale = "en" and enableFallback = true, so the translation engine has an English fallback for missing translation resources.

**Anchors:** localeUsed **532391–532407**; language Setting options/selected state/handler **1186380–1186430**.

## 6. Restore Settings behavior — separate from normal startup

The setLocaleToDevice() call near HBC **1177819–1177821** is inside the Settings screen's **Restore** action, not the ordinary startup state loader.

The restore transformation:
- copies the imported settings object,
- normalizes sensorState and its source-specific data,
- sets the language field to undefined,
- calls setLocaleToDevice(),
- resets a set of other local preferences to undefined/default-getter state before passing the transformed object through the Settings restore handler.

This is why the restore path returns to the device locale rather than preserving the previous explicit language selection. Do not cite **1177820** as proof that the app chooses device language during every normal app startup; normal module initialization is at **532698–532724**.

**Anchors:** Restore button and transformation callback **1177680–1177884**, including language reset and device-locale call **1177817–1177821**.

## 7. Rebuild requirements

1. Keep the durable language preference nullable/absent. Do not insert the current device locale into persisted settings unless the rebuild intentionally changes this behavior.
2. Initialize the i18n locale from the device's first locale, with the original Chinese region mapping for TW/HK/MO.
3. Configure English as the translation fallback. Keep the translation catalogue codes separate from full BCP-47 device locale strings.
4. Apply a saved non-null user preference over the device locale when the app reads store state.
5. Use the supported-language catalogue for the Settings selector. Unsupported current locale should display English through localeUsed().
6. When selecting a language, persist its supported code, not the display label.
7. Preserve Restore Settings' explicit language reset/device-locale behavior if that restore feature is retained.
8. Test empty locale arrays, missing languageCode, unsupported language codes, region variants, explicit saved preference, malformed saved values and OS locale changes separately. Static code shows the first-item lookup but does not establish all native-library guarantees.

## 8. OS locale-change listener audit and validation

Expo Localization's wrapper module exposes a useLocales() hook that subscribes to onLocaleSettingsChanged and removes the subscription on unmount (HBC **564893–564970**). The 1.72 Hermes bundle contains the hook definition and addLocaleListener wrapper, but no other use-site of useLocales or addLocaleListener was found in the recovered bundle. The root App also has no recovered locale-listener registration. Therefore the visible JS does not automatically observe an OS locale change while the app remains alive; its locale is initialized when the language module is loaded, and it can be reset by the explicit Restore Settings call. This is a static call-site-census conclusion, not a device observation.

- [ ] Verify first-install selection on supported and unsupported Android locales.
- [ ] Verify Chinese region mapping for TW/HK/MO and non-special Chinese regions.
- [ ] Verify a saved explicit language overrides device locale on launch.
- [ ] Verify changing language persists the code and survives process restart.
- [ ] Verify unsupported saved language values and empty/missing preference behavior.
- [ ] Verify Restore Settings resets to device locale and clears the saved language.
- [x] Static caller audit for OS locale changes: the bundle defines useLocales/addLocaleListener but has no recovered JS consumer; root App does not register a locale listener. Runtime confirmation after an OS language change remains open.

**Static conclusion:** the 13-language catalogue, Expo device-locale import, first-locale selection, Chinese-region mapping, English fallback configuration, nullish saved-preference override, Settings selection/persistence and Restore Settings reset are traced. OS locale-change behavior and live device selection remain runtime/UI validation.
