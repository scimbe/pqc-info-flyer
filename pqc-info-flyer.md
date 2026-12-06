---
title: "KI-gestützte Kryptoanalyse: Lage und Ziele bis Mitte 2027"
author: "Prof. Dr. Martin Becke, HAW Hamburg -- mit Unterstützung von Claude (Anthropic)"
date: "Stichtag 6.12.2026"
lang: de-DE
status: "**Nur zur Information -- noch nicht reviewed.** Szenario-Annahmen, keine bestätigten Angriffsdaten. Ziel: das Wesentliche auf einer DIN-A4-Seite; S. 2: Schutzziele, S. 3: Konsequenzen, S. 4: Quellen. Aktuell: [github.com/scimbe/pqc-info-flyer](https://github.com/scimbe/pqc-info-flyer)"
---

## Sachstand am Stichtag

- OpenAI und Anthropic melden unabhängig gefundene Schwächen in der Mathematik einiger Kryptoverfahren des Internets; die NIST-PQC-Standards seien nicht betroffen. Kein Angriffsverfahren ist veröffentlicht, kein Algorithmus benannt, Rechenaufwand unbekannt; US-Behörden sehen keine unmittelbare, breite Bedrohung. Beide migrieren eigene Systeme bis Mitte 2027.
- Indiz, nicht bestätigt: Die NSA-Inventarliste nimmt nur P-384 und P-521 von den elliptischen Kurven aus. Fachleute schließen auf geschwächte 256-Bit-Kurven (P-256, X25519, Ed25519).
- „AI is advancing quickly, and American labs are not the only research labs.“ Dass die meldenden US-Labore kontrolliert handeln, ist plausibel (Behördenmeldung, beschränkter Zugang, Eigeninteresse am Geschäft). Für andere Akteure gilt das nicht zwingend.
- IETF-Fachdiskussion (TLS-Liste, 5./6.12., keine Publikation): ML-KEM-768 mit X448 statt X25519 beantragt; neue Pflichtalgorithmen und eine Abkündigung von TLS 1.2 vorgeschlagen. B. Westerbaan (Cloudflare): „Our focus should be on authentication.“

## Annahmen zum Angriffsverfahren

- **Szenario A:** morgen öffentlich und mit üblichen Mitteln berechenbar: viele Angreifer.
- **Szenario B:** nur mit sehr großen Rechenressourcen berechenbar: wenige, meist staatliche Akteure; lohnend für langlebige Schlüssel (CA, Firmware, DNSSEC) und Mitschnitte.

## 1 · Schlüsselaustausch -- teilweise abgefedert

X25519MLKEM768 (RFC 10024) ist Standard in Chrome, Firefox, Safari 26, OpenSSL 3.5; über zwei Drittel des Cloudflare-Browserverkehrs nutzen es. Fällt X25519, trägt ML-KEM allein. Das schützt vor passivem Mitschneiden, nicht vor Man-in-the-Middle per gefälschter Signatur (Punkt 3).

**Ziel Mitte 2027:** Hybrid auf allen TLS-Endpunkten, auch auf Origin-Servern und intern.

## 2 · Exponierte Systeme -- Legacy, VPN, SSH, Mitschnitte

Klassisch geschützte Mitschnitte sind rückwirkend nicht zu retten; laut NSA wird bereits gesammelt. WireGuard beruht auf X25519 (der Entwickler rät zum 256-Bit-PSK, v2 ist in Arbeit). TLS 1.2 hat keinen standardisierten PQ-Schlüsselaustausch; OpenSSH ist seit Version 9.0 hybrid.

**Ziel Mitte 2027:** Inventar fertig (EU: Ende 2026); SSH nur hybrid; WireGuard mit PSK; Legacy befristet hinter PQ-fähigen Gateways; klassisch übertragene Geheimnisse rotiert.

## 3 · Signaturen -- der kritische Pfad

WebPKI, Certificate Transparency, DNSSEC (Algorithmus 13 = P-256), Code- und Firmware-Signaturen sind klassisch; mindestens 27,5 % der neuen TLS-Zertifikate (November 2026) hängen an P-256-CAs. RPKI (RSA-2048) wäre bei der 256-Bit-Lesart nicht direkt betroffen. Vergangene Sitzungen sind nicht betroffen, der Ersatz hat aber den längsten Vorlauf; fest verbaute Vertrauensanker brauchen neue Hardware. Patch-Paradoxon: Solange kein Angriffsverfahren praktikabel ist, verteilt der Update-Kanal PQ-Anker noch sicher. Dieses Fenster ist die Frist.

**Ziel Mitte 2027:** P-256-CA-Ketten vor dem 15.03.2027 ersetzt; Serverschlüssel übergangsweise RSA-3072 oder P-384; PQ-Vertrauensanker (ML-DSA oder hashbasiert, doppelt signiert) ausgerollt; SSH-Schlüssel ssh-mldsa44-ed25519; Merkle Tree Certificates (MTC) vorbereitet.

**Fristen:** Q3 2027 Chrome: Root-Store nur für MTC · Ende 2030 EU: Hochrisiko-Systeme migriert · Ende 2030/2031 USA (EO 14412, Hochwert-Systeme): PQ-Schlüsseleinigung bzw. PQ-Signaturen.

<!-- neue-seite -->

## Was bedeutet das für Vertraulichkeit, Integrität und Identität?

Die drei Schutzziele hängen an unterschiedlichen Bausteinen. Die NSA-Inventarliste nennt nur Public-Key-Verfahren; eine Entwarnung für symmetrische Verfahren ist das nicht. KI-gestützte Kryptoanalyse zielt auch auf AES: Im Juli 2026 beschleunigte Anthropic einen Angriff auf AES-128 mit 7 statt 10 Runden um das 200- bis 800-Fache, das volle AES ist nicht betroffen. Für Hashfunktionen spricht, dass laut Statement die NIST-PQC-Standards nicht betroffen sind, darunter das rein hashbasierte SLH-DSA. Langfristig gelten AES-256 und SHA-384/512 (CNSA 2.0).

| Schutzziel | Baustein | Folge, wenn die Mathematik bricht | Rückwirkend? |
|:-----------------|:---------------------------|:------------------------------------|:--------------------|
| Vertraulichkeit | Schlüsselaustausch (z. B. X25519), danach AES | Mitgeschnittene Sitzungen werden lesbar | Ja |
| Integrität | Signaturen auf Updates, Firmware, DNS, Routen | Manipulierte Software und Daten gelten als echt | Nein; Beweiskraft alter Signaturen sinkt |
| Identität | Zertifikate und Schlüssel von CAs, Servern, Geräten, Personen | Angreifer geben sich als Website, Server oder Person aus | Nein |

### Vertraulichkeit -- was gesagt wurde, bleibt es geheim?

Bricht der klassische Schlüsselaustausch, genügt ein Mitschnitt, und auch Jahre alte Aufzeichnungen werden lesbar. Forward Secrecy hilft dagegen nicht: Sie verhindert nur, dass ein später gestohlener Schlüssel alte Sitzungen öffnet. Hybrider Schlüsselaustausch hält, solange ML-KEM hält. Szenario A erlaubt die Auswertung in der Breite, Szenario B die gezielte Auswertung wertvoller Mitschnitte.

### Integrität -- ist es unverändert?

Ob ein Update, ein DNS-Eintrag oder eine Routing-Freigabe unverändert vom Absender stammt, belegt eine Signatur. Wer Signaturen fälschen kann, schleust manipulierte Software oder Antworten als echt ein. Innerhalb einer Sitzung sichern symmetrische Prüfwerte (AEAD) die Daten, allerdings nur, wenn die Gegenstelle die richtige ist. Alte Signaturen werden nicht falsch, verlieren aber Beweiskraft, sobald Fälschungen nicht mehr unterscheidbar sind. Archive brauchen daher rechtzeitig neue Zeitstempel (Seite 3, Punkt 7).

### Identität -- ist das Gegenüber, wer es vorgibt?

Zertifikate belegen, wer am anderen Ende ist. Öffentliche Schlüssel sind absichtlich öffentlich; bricht das zugrunde liegende Problem, lässt sich im ungünstigsten Fall daraus der private Schlüssel berechnen. Dann kann sich ein Angreifer als Website, Update-Server oder SSH-Nutzer ausgeben und den Schlüsselaustausch selbst führen. Damit fällt auch die Vertraulichkeit, trotz Hybrid. In Szenario B lohnt der Aufwand vor allem bei langlebigen Wurzel-, CA- und Herstellerschlüsseln: Eine Berechnung wirkt auf alles, was diesem Schlüssel vertraut.

### Folgerung

Unwiderruflich rückwirkend trifft es nur die Vertraulichkeit. Integrität und Identität fallen erst, wenn Fälschungen praktikabel werden, dann aber umfassend. Die Identität ist dabei die Voraussetzung der beiden anderen Ziele. Hybride Schlüsselaustausche schließen die Mitschnitt-Lücke; der Tausch von Signaturschlüsseln und Vertrauensankern muss beginnen, solange die Update-Kanäle noch vertrauenswürdig sind.

### Prüffragen für die eigene Organisation

- Welche Daten müssen über Jahre vertraulich bleiben, und laufen sie bereits über hybride Verbindungen?
- Welche Signaturschlüssel und Vertrauensanker sind langlebig oder fest in Hardware verbaut?
- Wo hängen Zertifikatsketten an P-256-CA-Schlüsseln (Chrome-Frist: 15.03.2027)?

<!-- neue-seite -->

## Konsequenzen: Was jetzt zu tun ist

1. **Inventar zuerst, Verantwortliche benennen.** Ohne Kryptoinventar (Verfahren, Schlüssel, Lebensdauer, Hersteller, Abhängigkeiten) und klare Zuständigkeit ist keine Migration planbar. EU-Frist für Inventar und erste Schritte: Ende 2026.
2. **Aktuelle Systeme auf die neuen Standards umstellen, hybrid statt rein.** Schlüsselaustausch mit ML-KEM (FIPS 203) plus klassischem Partner, bei hohem Schutzbedarf mit P-384 statt X25519; Signaturen mit ML-DSA (FIPS 204) oder hashbasiert (SLH-DSA, LMS/XMSS). Wo PQ-Signaturen noch fehlen, übergangsweise RSA-3072 oder P-384. Dauerhaft entscheidend ist Krypto-Agilität: Verfahren müssen per Konfiguration austauschbar sein, denn die nächste Schwäche kann jedes Verfahren treffen, auch die neuen.
3. **Legacy-Systeme erfassen, ersetzen oder befristet kapseln.** Ein PQ-fähiger Tunnel (IPsec/IKEv2 oder TLS 1.3 mit ML-KEM, WireGuard mit PSK) schützt nur die Strecke zwischen den Tunnelenden vor Mitschnitten. Signaturen, Firmware und gespeicherte Daten des Altsystems bleiben klassisch, und die Strecke bis zum Tunnelende muss lokal geschützt sein. Der Tunnel ist daher eine Brücke mit Enddatum, ergänzt um Segmentierung und die Erkennung schwacher Kryptografie im Netz.
4. **Altdaten und altes Schlüsselmaterial bewerten.** Gefährdet sind Daten, deren Schlüssel klassisch verpackt oder ausgetauscht wurden (z. B. PGP, S/MIME, Backups mit Public-Key-Verschlüsselung); rein symmetrisch mit AES-256 verschlüsselte Bestände nennt keine Quelle als betroffen; AES-128-Bestände mit langer Vertraulichkeit vorsorglich auf AES-256 heben. Eigene Bestände mit neuem Datenschlüssel und PQ-fähiger Verpackung umschlüsseln, danach alte Schlüssel und Kopien einschließlich Backups vernichten; Aufbewahrungspflichten beachten. Beim Umverpacken die bekannten Fallstricke von AES Key Wrap meiden, etwa einen gemeinsamen Schlüssel für KW und KWP. Grenze: **Was bereits übertragen oder bei Dritten gespeichert ist, lässt sich nicht zurückholen und gilt als potenziell offengelegt.**
5. **Geheimnisse rotieren.** Passwörter, API-Tokens und Langzeitschlüssel ersetzen, die je über rein klassisch geschützte Kanäle liefen.
6. **Vertrauensanker vorziehen.** PQ-Wurzel- und Herstellerschlüssel jetzt über die noch vertrauenswürdigen Update-Kanäle verteilen, Firmware doppelt signieren, P-256-CA-Ketten vor dem 15.03.2027 ersetzen, nicht aktualisierbare Hardware-Anker in den Austausch einplanen.
7. **Beweiskraft signierter Archive erhalten.** Rechtzeitig nachsignieren oder neu zeitstempeln (z. B. nach BSI TR-03125, TR-ESOR).
8. **Beschaffung und Lieferkette.** Nur noch Produkte mit PQ-Fähigkeit und austauschbarer Kryptografie beschaffen; Dienstleister nach ihrem PQ-Stand fragen (NSA-Fragenkatalog vom 4.11.2026).
9. **Notfallplan für Szenario A.** Vorab festlegen, was am Tag einer Veröffentlichung geschieht: Schlüssel sperren und rotieren, Übergangsverfahren aktivieren, nicht migrierte Altsysteme trennen.

**Reihenfolge bis Mitte 2027:** 1 sofort; 2, 3 und 6 parallel, weil Vertrauensanker den längsten Vorlauf haben; 4, 5 und 7 laufend; 8 und 9 sofort festlegen.

**Abhängigkeit vom Szenario:** In Szenario A entscheidet das Tempo bei allen Punkten. In Szenario B haben langlebige Vertrauensanker (6) und lange vertrauliche Altdaten (4) Vorrang, weil sich der hohe Rechenaufwand dort am meisten lohnt.

<!-- neue-seite -->

## Wesentliche Quellen

Abgerufen am 6. Dezember 2026. Beiträge aus Mailinglisten sind Fachdiskussion, keine Publikation. Die vollständige Liste steht in `QUELLEN.md` im Repository.

### Statements und Behörden

- OpenAI und Anthropic: Joint statement on recent advances in cryptography, 5.12.2026. <https://openai.com/index/joint-statement-recent-advances-cryptography/>
- ONCD, NSA, CISA: Joint Statement on Recent Advances in Cryptographic and Cybersecurity Capabilities, 2.12.2026. <https://www.whitehouse.gov/wp-content/uploads/2026/12/Encryption-Statement.pdf>
- Executive Order 14412: Securing the Nation Against Advanced Cryptographic Attacks, 22.6.2026. <https://www.whitehouse.gov/presidential-actions/2026/06/securing-the-nation-against-advanced-cryptographic-attacks/>
- NSA: CNSA 2.0 and Quantum Computing FAQ (AES-256, SHA-384/512, LMS/XMSS). <https://media.defense.gov/2022/Sep/07/2003071836/-1/-1/1/CSI_CNSA_2.0_FAQ_.PDF>
- NIS Cooperation Group: Coordinated Implementation Roadmap for the Transition to Post-Quantum Cryptography (EU), 2025. <https://digital-strategy.ec.europa.eu/en/library/coordinated-implementation-roadmap-transition-post-quantum-cryptography>
- BSI: Quantentechnologien und Post-Quanten-Kryptografie (Empfehlung zum hybriden Einsatz). <https://bsi.bund.de/EN/Themen/Unternehmen-und-Organisationen/Informationen-und-Empfehlungen/Quantentechnologien-und-Post-Quanten-Kryptografie/quantentechnologien-und-post-quanten-kryptografie.html>
- NSA: Cybersecurity Advisories & Guidance, u. a. „Post-quantum questions to ask your vendors“ (4.11.2026). <https://www.nsa.gov/Cybersecurity/Cybersecurity-Advisories-Guidance/>

### Technik und Umsetzung

- Chrome Security: Keeping HTTPS Connections Safe in Chrome, 3.12.2026. <https://blog.google/security/keeping-https-connections-safe-in-chrome/>
- Chrome Security: Cultivating a robust and efficient quantum-safe HTTPS, 27.2.2026. <https://security.googleblog.com/2026/02/cultivating-robust-and-efficient.html>
- RFC 10024: Post-Quantum Traditional (PQ/T) Hybrid Key Agreement Mechanisms for TLS 1.3, August 2026. <https://datatracker.ietf.org/doc/html/rfc10024>
- OpenSSH 10.6, Release-Ankündigung, 6.10.2026. <https://openwall.com/lists/oss-security/2026/10/06/2>
- J. A. Donenfeld: Post Quantum WireGuard, WireGuard v2, WireGuard-Mailingliste, 2.12.2026. <https://lists.zx2c4.com/pipermail/wireguard/2026-December/009817.html>

### Einordnung und Fachdiskussion (keine Publikationen)

- Anthropic: Discovering cryptographic weaknesses with Claude (HAWK, AES-128 mit 7 Runden), 28.7.2026. <https://www.anthropic.com/research/discovering-cryptographic-weaknesses>
- IRTF CFRG, J. Mattsson: Revisiting AES Key Wrap, 3.12.2026. <https://mailarchive.ietf.org/arch/msg/cfrg/ex-JiT9NJ5PJgufYS6W6baYoPr8/>
- F. Valsorda: Lesart der NSA-Empfehlung zu 256-Bit-Kurven, 3.12.2026. <https://words.filippo.io/nsa-advisory/>
- IETF TLS, J. Mattsson: MLKEM768X448 code point requested, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/a3qAbXYHfMbbuLJJWQSW4Z-2X0o/>
- IETF TLS, J. Mattsson: Updating the TLS Mandatory-to-Implement Algorithms, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/f9iMm3O_dVw9C_aYXBIKaKpPDdA/>
- IETF TLS, E. Nygren: Revisiting explicit TLS 1.2 deprecation, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/1qp5sUqdDd6HfEWcfEHMxtv4sDE/>
- IETF TLS, B. Westerbaan: Antwort im X448-Thread, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/ypx3HWVY2cLzq7YpmPWLXZCvpTs/>
