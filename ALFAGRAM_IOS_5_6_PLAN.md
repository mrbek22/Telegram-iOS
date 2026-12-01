# AlfaGram iOS — 5.6 tozalash rejasi (2026-12-01)

Holat: 13.2 (36594) ikki marta Guideline 5.6 ("features intentionally hidden") bilan rad etildi.
Namuna: Novagram (App Store'da jonli) — bahsli narsalar yo'q, qolgan hammasi sukut bo'yicha O'CHIQ,
nusxa olish taqiqlangan chatlarda saqlash taklif qilinmaydi, do'kon tavsifi yumshoq.
User qarori: shu reja bo'yicha. FAQAT iOS; Android o'zgarmaydi. Masofaviy kalit YO'Q (doimiy kod).

## 1. Qoladi, sukut bo'yicha O'CHIQ (`TelegramCore/Sources/AlfaGram/AlfaSettings.swift:54-63`)
- Ghost (online/typing/read) — o'chiq (allaqachon).
- Hidden chats — qoladi; sozlamalarda ko'rinadigan "Yashirin chatlar" qatori (PIN so'raydi). Sarlavha long-press ham qolishi mumkin, lekin "Haqida"da yozilgan.
- Chat lock — qoladi.
- Keep deleted messages — default OFF.
- Save stories — switch bilan, default OFF.
- Edit history — ON qoladi (Novagram'da ham ON).
- Multi-account — qoladi.
- `stealthStoriesOnV2` / `unrestrictedSaveOnV2` migratsiyalari — O'CHIRILADI (`AlfaSettings.swift:130-137, 214-221`).

## 2. iOS'dan OLIB TASHLANADI (kod va UI)
- Unrestricted save / noforwards bypass: `Utils/PeerUtils.swift:274`, `Utils/MessageUtils.swift:540`, `TelegramEngine/Data/PeersData.swift:2395`, `GalleryUI/Sources/GalleryController.swift:306,363,882`, `TelegramUI/Sources/ChatControllerContentData.swift:971`, `ChatHistoryListNode.swift:2210`, `StoryItemContentComponent.swift:359,779,974,1153`.
- View-once Save tugmasi + skrinshot xabarini bostirish: `GalleryUI/Sources/SecretMediaPreviewController.swift:465,573,648`.
- Keep self-destructing / view-once media: `MarkMessageContentAsConsumedInteractively.swift:211,237`, `ManagedAutoremoveMessageOperations.swift:85`, `AlfaMessages.swift:126`.
- Anonymous story viewing: `Stories.swift:2127,2147`; Telegram'ning "View Anonymously" itemini qaytarish (`StoryItemSetContainerComponent.swift:6840,7599`, `ChatListController.swift:3719`).
- Tracking logs (online history, typed-not-sent, profile changes): `AlfaLogs.swift`, UI `AlfaLogControllers.swift`, menyular `PeerInfoScreenPerformButtonAction.swift:580,593`, Contacts → Profile changes.
- Ad block: `AdMessages.swift:495`.
- Hidden accounts + "Add Account" long-press: `PeerInfoSettingsItems.swift:150-153`, `AlfaChatLock.swift:121-159`, `AccountUtils.swift:11-18`, `PeerInfoSettingsTabActions.swift:46`. Pause account qoladi.
- Export chat: copy-protected chatlarda o'chirish (`ChatControllerAlfaExport.swift`).

## 3. Telegram qoldiqlari (upstream) tozalanadi
- Debug menyu: 10-tap Settings tab (`TabBarController.swift:176-190` → `TelegramRootController.swift:241-246`), login sarlavhasi 10-tap (`AuthorizationSequencePhoneEntryControllerNode.swift:510,706-723`), `settings/enable_log` deeplink (`OpenResolvedUrl.swift:1094-1104`), `debug/crash_reports` (`OpenUrl.swift:469`).
- Premium/Stars/Gift xarid UI: `AccountContext/Sources/Premium.swift:283-290` — premium/stars/gift purchase blocked = true doimiy; InAppPurchaseManager yaratilmasin.
- `sandboxReceipt` branch (`AppDelegate.swift:709`) — o'chirish.
- `ios_update_url` self-update (`AppDelegate.swift:3308-3365`, `AccountContext.swift:440`) — o'chirish.
- `--ui-test` / `--delete-test-account` (`AppDelegate.swift:719,1052`) — `#if DEBUG`.
- Ko'rinadigan server-feature: wallet, news tab, ton stake game — doimiy o'chiq.
- Bot token login: robot belgisiga matn yorlig'i ("Bot bilan kirish").

## 4. Matnlar
- "AlfaGram haqida" (`SettingsUI/Sources/AlfaGram/AlfaAboutController.swift`) va onboarding (`AlfaOnboarding.swift:21-32`) — yangi ro'yxat, ziddiyatlarsiz.
- `ALFAGRAM.md` 7-band ("AlfaConfig bilan masofadan o'chiramiz") — o'chirish.
- Do'kon tavsifi (en-US, ru) — Novagram uslubida: chat qulfi, ghost (read receipts), tarjima/alifbo, tahrir tarixi, ko'p akkaunt, o'zbekcha interfeys. Bahsli so'zlar yo'q.
- Review notes — qisqa: nima olib tashlandi, qolganlar qayerda, hammasi default OFF, "Telegram standart server konfiguratsiyasidan boshqa masofaviy sozlama yo'q" (aniq gap).

## 5. Build
- Push'dan oldin unused binding/var tekshiruvi (warnings-as-errors).
- CI `upload=true`, TestFlight'da user sinaydi, keyin yuborish (user ruxsati bilan).
