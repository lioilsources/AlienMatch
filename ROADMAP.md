# ROADMAP — AlienMatch

Seznamka beze slov: symetrická tvář, stickery na zdi, matching podle nálady; Flutter + Go + Postgres (aliens.ol1n.com)

Rozdíl mezi plánem a skutečným stavem k **31. 12. 2026**, ověřeno proti hlavní větvi repa. Co z repa ověřit nejde, je označené „neověřeno“.

## Stav

- Stav: aktivní
- Poslední commit 2026-12-29
- Sdílené balíčky: telemetrie, žádost o hodnocení; chybí Ol1n Pass

## Zbývá

- [ ] Fáze 2: auth (magic-link/Apple/Google), profily + media (MinIO), mood-worker (Whisper + VL), matching job, wave → match (`docs/STAV.md` „Zbývá"; část mohla být hotová – neověřeno)
- [ ] Fáze 3: Průlet na pozadí, kalibrace vah `w_self/w_vl`, moderace, IAP (`docs/STAV.md`)
- [ ] Chybí klíč `ALIENMATCH_GATEWAY_KEY` + nastavení gateway/broker URL na produkci (`docs/STAV.md`)
- [ ] GPS G1: výběr na mapě (MapLibre), hvězdy a souhvězdí na radaru (`docs/GPS.md`)
- [ ] GPS G2–G3: beacony, check-in v podniku, běh BLE na pozadí, test na dvou telefonech, baterie (`docs/GPS.md`)
- [ ] GPS G4 + katalog jako open data (ODbL), další kraje (`docs/GPS.md`)
- [ ] Varianta vyhodnocení check-inu na L40S: jen plán (`docs/PLAN-l40s.md`)

## Údržba

Po milníku odškrtni hotové, doplň nové a oprav datum. Podrobnosti patří do plánů, tady je jen výtah.
