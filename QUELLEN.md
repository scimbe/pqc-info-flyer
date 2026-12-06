# Vollständige Quellenliste

Stand: 6. Dezember 2026 (Abrufdatum aller Links). Der Flyer nennt auf Seite 2 nur die
wesentlichen Quellen; diese Liste enthält zusätzlich die Belege für einzelne Zahlen und Details.

Kennzeichnung: **P** = Primärquelle, **S** = Sekundärquelle (Bericht über eine Primärquelle),
**D** = Fachdiskussion (Mailingliste oder Blog), keine Publikation.

## Auslöser und Behörden

| Kennz. | Quelle | Stützt im Flyer |
|---|---|---|
| P | OpenAI und Anthropic: Joint statement on recent advances in cryptography, 5.12.2026. <https://openai.com/index/joint-statement-recent-advances-cryptography/> | Schwächen in der Mathematik; NIST-PQC-Standards nicht betroffen; Methoden nicht veröffentlicht; Zitat zu US-Laboren; eigene Migration im 1. Halbjahr 2027 |
| P | Amazon, Anthropic, Apple, Cloudflare, Google, Microsoft, OpenAI, Oracle: Joint statement on transition to post-quantum cryptography, 2.12.2026. <https://openai.com/index/joint-statement-post-quantum-cryptography/> | Unterstützung der US-Empfehlung zur schnellen PQC-Migration |
| P | ONCD, NSA, CISA: Joint Statement on Recent Advances in Cryptographic and Cybersecurity Capabilities, 2.12.2026. <https://www.whitehouse.gov/wp-content/uploads/2026/12/Encryption-Statement.pdf> | Keine unmittelbare und breite Bedrohung; keine Algorithmen benannt |
| S | SecureWorld: Post-Quantum Cryptography: Decoding the NSA's AI Warning, 3.12.2026. <https://www.secureworld.io/industry-news/post-quantum-cryptography-nsa-ai-warning> | Vollständige Inventarliste (DSA, Kurven außer P-384/P-521, EdDSA, veraltete DH-Gruppen, Pairing-basierte Verfahren); RSA und symmetrische Verfahren stehen nicht darauf (Seite 2) |
| S | NSA-Advisory „Immediate Actions to Push Toward Post-Quantum“ (PP-26-4956), 2.12.2026, berichtet u. a. von CSO Online: <https://www.csoonline.com/article/4256210/nsa-urges-immediate-post-quantum-shift-after-ai-labs-report-cryptography-breakthroughs.html> und The Next Web: <https://thenextweb.com/news/nsa-encryption-guidance-elliptic-curves-rsa-bitcoin>. Übersicht der NSA-Veröffentlichungen: <https://www.nsa.gov/Cybersecurity/Cybersecurity-Advisories-Guidance/> | Inventarliste (Kurven außer P-384/P-521, EdDSA); RSA-3072/P-384 für Vertrauensanker; „Gegner sammeln bereits“ |
| P | Executive Order 14412, 22.6.2026. <https://www.whitehouse.gov/presidential-actions/2026/06/securing-the-nation-against-advanced-cryptographic-attacks/> | Fristen 31.12.2030 (PQ-Schlüsseleinigung) und 31.12.2031 (PQ-Signaturen) für Hochwert-Systeme |
| P | NIS Cooperation Group: Coordinated Implementation Roadmap for the Transition to Post-Quantum Cryptography, 2025. <https://digital-strategy.ec.europa.eu/en/library/coordinated-implementation-roadmap-transition-post-quantum-cryptography> | EU: erste Schritte und Inventar bis Ende 2026, Hochrisiko-Systeme bis Ende 2030 |
| S | it-daily: BSI-Leitlinie zur nationalen Umsetzung der EU-Roadmap. <https://www.it-daily.net/shortnews/post-quanten-kryptografie-leitlinie> | Deutschland: Hochrisiko bis Ende 2030, Rest weitgehend bis 2035; klare Verantwortlichkeiten und verbindliche Fristen |
| P | BSI: Quantentechnologien und Post-Quanten-Kryptografie. <https://bsi.bund.de/EN/Themen/Unternehmen-und-Organisationen/Informationen-und-Empfehlungen/Quantentechnologien-und-Post-Quanten-Kryptografie/quantentechnologien-und-post-quanten-kryptografie.html> | PQ-Verfahren möglichst hybrid mit klassischen Verfahren einsetzen (Seite 3, Punkt 2) |
| P | BSI: Technische Richtlinie TR-03125 (TR-ESOR), Beweiswerterhaltung kryptographisch signierter Dokumente, über bsi.bund.de | Nachsignatur und neue Zeitstempel für signierte Archive (Seite 3, Punkt 7) |
| P | NSA: Cybersecurity Advisories & Guidance, u. a. „CSI: Post-quantum questions to ask your vendors“, 4.11.2026. <https://www.nsa.gov/Cybersecurity/Cybersecurity-Advisories-Guidance/> | Fragen an Hersteller und Dienstleister (Seite 3, Punkt 8) |
| S | Quantum Computing Report: Bericht zum NSA-Advisory PP-26-4956 mit den sechs Prioritäten. <https://quantumcomputingreport.com/nsa-advises-immediate-acceleration-of-post-quantum-cryptography-transition-ahead-of-2027-cnsa-2-0-procurement-mandate/amp/> | Nicht aktualisierbare Systeme isolieren und schwache Kryptografie im Netz erkennen (Seite 3, Punkt 3) |
| S | unite.ai: Bericht zum BSI-Aufruf vom 3.12.2026. <https://www.unite.ai/?p=547408> | Kein standardisierter PQ-Schlüsselaustausch für TLS 1.2 (BSI-Einschätzung) |

## Einordnung der Indizien

| Kennz. | Quelle | Stützt im Flyer |
|---|---|---|
| D | F. Valsorda: Lesart der NSA-Empfehlung, 3.12.2026. <https://words.filippo.io/nsa-advisory/> | 256-Bit-Kurven (P-256, X25519, Ed25519) wahrscheinlich geschwächt; Interpretation, nicht bestätigt |
| D | S. Bellovin: The NSA's New Advisory on Encryption Algorithms, 3.12.2026. <https://www.cs.columbia.edu/~smb/blog/2026-12/2026-12-03.html> | Zweite fachliche Lesart in dieselbe Richtung |
| P | Anthropic: Discovering cryptographic weaknesses with Claude, 28.7.2026. <https://www.anthropic.com/research/discovering-cryptographic-weaknesses> | KI-gestützte Kryptoanalyse auch gegen AES: Angriff auf AES-128 mit 7 von 10 Runden 200- bis 800-fach beschleunigt, volles AES nicht betroffen (Seite 2) |
| S | The Hacker News: Bericht zum Anthropic-Post vom 28.7.2026. <https://www.thehackernews.com/2026/07/claude-ai-just-cracked-post-quantum.html> | Einordnung: reduzierte Rundenzahl, unpraktikable Zahl gewählter Klartexte, keine Änderung an Produktivsoftware nötig |
| P | NSA: CNSA 2.0 and Quantum Computing FAQ. <https://media.defense.gov/2022/Sep/07/2003071836/-1/-1/1/CSI_CNSA_2.0_FAQ_.PDF> | AES-256, SHA-384/512 sowie LMS/XMSS für Firmware-Signaturen (Seite 2 und 3) |
| S | Neoteo: Einordnung der Gitter-Papiere von Anthropic (30.11.2026) und der CIRG-Bewertung. <https://www.neoteo.com/en/anthropics-post-quantum-encryption-result-explained> | Abgrenzung: theoretisches Ergebnis, kein praktischer Angriff auf ML-KEM/ML-DSA |

## Technik und Umsetzung

| Kennz. | Quelle | Stützt im Flyer |
|---|---|---|
| P | Chrome Security: Keeping HTTPS Connections Safe in Chrome, 3.12.2026. <https://blog.google/security/keeping-https-connections-safe-in-chrome/> | Kein Vertrauen mehr in P-256-CA-Schlüssel ab 15.03.2027 |
| P | Chrome Security: Cultivating a robust and efficient quantum-safe HTTPS, 27.2.2026. <https://security.googleblog.com/2026/02/cultivating-robust-and-efficient.html> | Merkle Tree Certificates; Root-Store nur für MTC ab Q3 2027 |
| S | SQ Magazine (Zahl von ctlogs.dev). <https://sqmagazine.co.uk/chrome-distrust-p-256-ca-keys-march-2027/> | Mindestens 27,5 % der im November 2026 ausgestellten TLS-Zertifikate an P-256-CAs |
| P | RFC 10024: PQ/T Hybrid Key Agreement Mechanisms for TLS 1.3, August 2026. <https://datatracker.ietf.org/doc/html/rfc10024> | X25519MLKEM768, SecP256r1MLKEM768, SecP384r1MLKEM1024 |
| P | Cloudflare: The White House's post-quantum executive order is an important milestone, 2026. <https://blog.cloudflare.com/post-quantum-eo-2026> | Über zwei Drittel des Browserverkehrs zu Cloudflare mit PQ-Verschlüsselung |
| S | HackerNoon: X25519MLKEM768 explained (u. a. Zahlen von F5 Labs, 22.9.2026). <https://hackernoon.com/x25519mlkem768-explained-how-the-web-is-preparing-for-quantum-attacks> | Standard in Chrome, Firefox, Safari 26, OpenSSL 3.5; Hybrid schützt nur die Vertraulichkeit |
| P | OpenSSH 10.6, Release-Ankündigung, 6.10.2026. <https://openwall.com/lists/oss-security/2026/10/06/2> | ssh-mldsa44-ed25519 aktiviert |
| P | J. A. Donenfeld: Post Quantum WireGuard, WireGuard v2, ongoing AI discoveries, 2.12.2026. <https://lists.zx2c4.com/pipermail/wireguard/2026-December/009817.html> | 256-Bit-PSK als Sofortmaßnahme, WireGuard v2 in Arbeit |
| P | IANA: DNSSEC Algorithm Numbers. <https://www.iana.org/assignments/dns-sec-alg-numbers/dns-sec-alg-numbers.xhtml> | Algorithmus 13 (ECDSA P-256) als empfohlenes Signierverfahren |
| P | IANA: Proposal for a Root KSK Algorithm Rollover, 2026. <https://www.iana.org/news/2026/proposed-root-ksk-algorithm-rollover-consultation> | Geplanter Wechsel der Root-Zone auf ECDSA ab 2027 |
| P | draft-yoshikawa-sidrops-pqc-rpki (Internet-Draft, 2026). <https://datatracker.ietf.org/doc/draft-yoshikawa-sidrops-pqc-rpki/> | RPKI-Profil beruht auf RSA mit SHA-256 |

## IETF-Fachdiskussion vom 5. und 6. Dezember 2026 (keine Publikationen)

| Kennz. | Quelle | Inhalt |
|---|---|---|
| D | J. Mattsson: MLKEM768X448 code point requested, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/a3qAbXYHfMbbuLJJWQSW4Z-2X0o/> | Hybrid ML-KEM-768 mit X448; Begründung: X25519 klassisch wohl unter 128 Bit (Einzelstimme) |
| D | B. Westerbaan: Antwort im selben Thread, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/ypx3HWVY2cLzq7YpmPWLXZCvpTs/> | Fokus auf Authentisierung |
| D | J. Mattsson: Updating the TLS Mandatory-to-Implement Algorithms, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/f9iMm3O_dVw9C_aYXBIKaKpPDdA/> | Neue Pflichtalgorithmen auf Basis von ML-KEM/ML-DSA |
| D | E. Nygren: Revisiting explicit TLS 1.2 deprecation, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/1qp5sUqdDd6HfEWcfEHMxtv4sDE/> | Ausdrückliche Abkündigung von TLS 1.2 |
| D | D. J. Bernstein: Beschwerde an die IESG zu draft-ietf-tls-mlkem und draft-ietf-tls-mldsa, 5.12.2026. <https://mailarchive.ietf.org/arch/msg/tls/ieNuUp-cZUN2VGWKaG54mCSw2bU/> | Einwand gegen reine PQ-Verfahren ohne klassische Komponente |
| D | IRTF CFRG, J. Mattsson: Revisiting AES Key Wrap (Preprint eprint 2026/2636), 3.12.2026. <https://mailarchive.ietf.org/arch/msg/cfrg/ex-JiT9NJ5PJgufYS6W6baYoPr8/> | Keine praktischen Angriffe auf AES-KW/KWP, aber Fallstricke in der Nutzung, z. B. gemeinsamer Schlüssel für KW und KWP (Seite 3, Punkt 4) |
| D | IRTF CFRG, N. Sullivan: Assessing the new lattice cryptanalysis result and next steps, 1.12.2026. <https://mailarchive.ietf.org/arch/msg/cfrg/jH4kiu2Jaz9KFMCz3y-ygEdKm7E/> | Nächste Schritte der CFRG nach den Gitter-Papieren (Kontext) |
