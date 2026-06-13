#!/usr/bin/env python3
"""Generate Akreli project PowerPoint presentation."""

from pathlib import Path

from pptx import Presentation
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN
from pptx.util import Inches, Pt

OUTPUT = Path(__file__).resolve().parent.parent / "PRESENTATION_AKRELI.pptx"

BLUE = RGBColor(0x25, 0x63, 0xEB)
DARK = RGBColor(0x1E, 0x29, 0x3B)
GRAY = RGBColor(0x64, 0x74, 0x8B)
WHITE = RGBColor(0xFF, 0xFF, 0xFF)
GREEN = RGBColor(0x16, 0xA3, 0x4A)


def set_title(shape, text, size=32, color=DARK, bold=True):
    shape.text = text
    p = shape.text_frame.paragraphs[0]
    p.font.size = Pt(size)
    p.font.bold = bold
    p.font.color.rgb = color
    p.alignment = PP_ALIGN.LEFT


def add_bullets(text_frame, items, size=18, color=DARK, level=0):
    text_frame.clear()
    for i, item in enumerate(items):
        p = text_frame.paragraphs[0] if i == 0 else text_frame.add_paragraph()
        p.text = item
        p.level = level
        p.font.size = Pt(size)
        p.font.color.rgb = color
        p.space_after = Pt(8)


def add_title_slide(prs, title, subtitle):
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    bg = slide.shapes.add_shape(1, 0, 0, prs.slide_width, prs.slide_height)
    bg.fill.solid()
    bg.fill.fore_color.rgb = BLUE
    bg.line.fill.background()

    box = slide.shapes.add_textbox(Inches(0.8), Inches(2.2), Inches(8.5), Inches(1.2))
    set_title(box, title, size=40, color=WHITE)

    sub = slide.shapes.add_textbox(Inches(0.8), Inches(3.5), Inches(8.5), Inches(1.5))
    tf = sub.text_frame
    tf.text = subtitle
    p = tf.paragraphs[0]
    p.font.size = Pt(20)
    p.font.color.rgb = WHITE

    foot = slide.shapes.add_textbox(Inches(0.8), Inches(5.8), Inches(8.5), Inches(0.8))
    foot.text_frame.text = "Développement Mobile — Flutter | RSS"
    foot.text_frame.paragraphs[0].font.size = Pt(14)
    foot.text_frame.paragraphs[0].font.color.rgb = WHITE


def add_section_slide(prs, title):
    slide = prs.slides.add_slide(prs.slide_layouts[6])
    bg = slide.shapes.add_shape(1, 0, 0, prs.slide_width, prs.slide_height)
    bg.fill.solid()
    bg.fill.fore_color.rgb = DARK
    bg.line.fill.background()

    box = slide.shapes.add_textbox(Inches(0.8), Inches(2.8), Inches(8.5), Inches(1))
    set_title(box, title, size=36, color=WHITE)


def add_content_slide(prs, title, bullets, subtitle=None):
    slide = prs.slides.add_slide(prs.slide_layouts[6])

    bar = slide.shapes.add_shape(1, 0, 0, prs.slide_width, Inches(1.1))
    bar.fill.solid()
    bar.fill.fore_color.rgb = BLUE
    bar.line.fill.background()

    tbox = slide.shapes.add_textbox(Inches(0.6), Inches(0.25), Inches(8.8), Inches(0.7))
    set_title(tbox, title, size=26, color=WHITE)

    y = 1.4
    if subtitle:
        sbox = slide.shapes.add_textbox(Inches(0.7), Inches(y), Inches(8.6), Inches(0.5))
        sbox.text_frame.text = subtitle
        sbox.text_frame.paragraphs[0].font.size = Pt(14)
        sbox.text_frame.paragraphs[0].font.color.rgb = GRAY
        y += 0.45

    body = slide.shapes.add_textbox(Inches(0.7), Inches(y), Inches(8.6), Inches(5.5))
    add_bullets(body.text_frame, bullets, size=17)
    return slide


def add_table_slide(prs, title, headers, rows):
    slide = prs.slides.add_slide(prs.slide_layouts[6])

    bar = slide.shapes.add_shape(1, 0, 0, prs.slide_width, Inches(1.1))
    bar.fill.solid()
    bar.fill.fore_color.rgb = BLUE
    bar.line.fill.background()

    tbox = slide.shapes.add_textbox(Inches(0.6), Inches(0.25), Inches(8.8), Inches(0.7))
    set_title(tbox, title, size=24, color=WHITE)

    cols = len(headers)
    table_shape = slide.shapes.add_table(
        len(rows) + 1, cols, Inches(0.4), Inches(1.4), Inches(9.2), Inches(0.45 * (len(rows) + 1))
    ).table

    for c, h in enumerate(headers):
        cell = table_shape.cell(0, c)
        cell.text = h
        for p in cell.text_frame.paragraphs:
            p.font.bold = True
            p.font.size = Pt(11)
            p.font.color.rgb = WHITE
        cell.fill.solid()
        cell.fill.fore_color.rgb = BLUE

    for r, row in enumerate(rows, start=1):
        for c, val in enumerate(row):
            cell = table_shape.cell(r, c)
            cell.text = val
            for p in cell.text_frame.paragraphs:
                p.font.size = Pt(10)
                p.font.color.rgb = DARK
            if c == 2 and "✓" in val:
                for p in cell.text_frame.paragraphs:
                    p.font.color.rgb = GREEN


def build():
    prs = Presentation()
    prs.slide_width = Inches(10)
    prs.slide_height = Inches(7.5)

    add_title_slide(
        prs,
        "AKRELI",
        "Application mobile de réservation de voitures\nFlutter • Provider • SQLite • API • i18n",
    )

    add_content_slide(
        prs,
        "Contexte & problématique",
        [
            "Aujourd'hui, louer une voiture implique souvent : appels, attente, prix peu clairs.",
            "Les réservations, paiements et reçus sont dispersés entre plusieurs canaux.",
            "Akreli centralise tout le parcours dans une seule application mobile.",
            "Objectif : transparence des prix, gain de temps et suivi professionnel.",
        ],
    )

    add_section_slide(prs, "Cahier des charges")

    add_table_slide(
        prs,
        "Conformité au cahier des charges",
        ["Exigence", "Réalisation dans Akreli", "Statut"],
        [
            ["1. Travail en groupe", "Projet réalisé en équipe avec répartition des tâches", "✓"],
            ["2. Fonctionnalités interactives", "Formulaires, navigation, CRUD voitures/réservations", "✓"],
            ["3. Gestion d'état Provider", "6 providers : Auth, Booking, Car, Favorites, Locale, Theme", "✓"],
            ["4. Architecture MVC", "models / services / providers / screens / widgets", "✓"],
            ["5. Base de données + API", "SQLite (sqflite) + RemoteApiService simulée", "✓"],
            ["6. Internationalisation", "Français et Arabe (RTL) via AppLocalizations", "✓"],
            ["7. Qualité du code", "Structure claire, analyze & tests Flutter", "✓"],
            ["8. Présentation finale", "Démo live + ce support PowerPoint", "✓"],
            ["9. Originalité", "Contexte mauritanien : MRU, Bankili, Nouakchott", "✓"],
        ],
    )

    add_section_slide(prs, "Architecture & technologies")

    add_content_slide(
        prs,
        "Architecture MVC",
        [
            "Modèle (Model) : Car, Booking, UserProfile — structures de données typées.",
            "Vue (View) : screens/ et widgets/ — interface Material 3.",
            "Contrôleur (Controller) : providers/ — logique métier et état réactif.",
            "Services : database_service, remote_api_service, payment_service…",
            "Séparation nette : l'UI ne manipule pas directement SQLite ou HTTP.",
        ],
        subtitle="Organisation du dossier lib/",
    )

    add_content_slide(
        prs,
        "Gestion d'état — Provider",
        [
            "AuthProvider — connexion, inscription, token, profil utilisateur.",
            "CarProvider — catalogue, recherche, filtres, ajout admin.",
            "BookingProvider — réservations, sync API, annulation, rappels.",
            "FavoritesProvider — favoris persistés localement.",
            "LocaleProvider — langue FR/AR sauvegardée (SharedPreferences).",
            "ThemeProvider — mode clair/sombre persisté.",
        ],
    )

    add_content_slide(
        prs,
        "Stockage & API",
        [
            "SQLite (sqflite) : persistance des réservations après fermeture de l'app.",
            "SharedPreferences : session, langue, thème, données API simulées.",
            "RemoteApiService : authentification simulée + token + sync réservations.",
            "PaymentService : paiement Bankili simulé avec validation.",
            "Structure prête pour remplacer par Firebase ou une API REST réelle.",
        ],
    )

    add_section_slide(prs, "Fonctionnalités")

    add_content_slide(
        prs,
        "Fonctionnalités interactives",
        [
            "Authentification : connexion / inscription avec validation de formulaires.",
            "Accueil : recherche, filtres catégorie, budget, zone, favoris.",
            "Détail voiture : dates, calcul automatique du prix, paiement Bankili.",
            "Mes réservations : statuts, annulation, reçu, marquer comme terminée.",
            "Admin : ajouter une voiture (photo, marque, prix) + disponibilité.",
            "Profil : nom, téléphone, langue, mode sombre, déconnexion.",
            "Statistiques : voitures, réservations, revenus, synchronisation.",
        ],
    )

    add_content_slide(
        prs,
        "Internationalisation (i18n)",
        [
            "Deux langues : Français (FR) et Arabe (AR).",
            "Fichier central : lib/l10n/app_localizations.dart (~120 clés).",
            "Tous les écrans branchés : auth, accueil, réservations, admin, stats…",
            "Changement de langue depuis le profil (segmented button FR/AR).",
            "Support RTL automatique pour l'arabe via Flutter localizations.",
        ],
    )

    add_section_slide(prs, "Répartition du travail")

    add_table_slide(
        prs,
        "Répartition des tâches par membre",
        ["Membre", "Rôle principal", "Livrables"],
        [
            ["Membre 1", "Architecture & Auth", "MVC, AuthProvider, UserService, AuthScreen"],
            ["Membre 2", "Catalogue & UI", "HomeScreen, CarCard, filtres, favoris"],
            ["Membre 3", "Réservations & SQLite", "BookingProvider, DatabaseService, BookingsScreen"],
            ["Membre 4", "API & Paiement", "RemoteApiService, PaymentService, sync"],
            ["Membre 5", "Admin & i18n", "AdminScreen, AppLocalizations FR/AR, profil"],
            ["Tous", "Tests & présentation", "flutter test, démo, documentation"],
        ],
    )

    add_content_slide(
        prs,
        "Répartition technique (fichiers)",
        [
            "8 écrans : auth, home, car_details, bookings, favorites, profile, admin, stats.",
            "6 providers + 9 services métier.",
            "3 modèles de données + 3 widgets réutilisables.",
            "33 fichiers Dart dans lib/ — code modulaire et maintenable.",
        ],
        subtitle="À personnaliser avec les noms réels des membres du groupe",
    )

    add_section_slide(prs, "Déploiement Web")

    add_content_slide(
        prs,
        "Déploiement Web — possible ?",
        [
            "Oui, Flutter supporte le déploiement web : flutter build web.",
            "L'interface Material 3 s'adapte au navigateur (responsive).",
            "Limitations actuelles : sqflite ne fonctionne pas sur web (utiliser IndexedDB ou API).",
            "Firebase/Firestore est déjà préparé dans le projet (firebase_options.dart).",
            "Pour un déploiement web complet : migrer le stockage vers Firestore ou une API REST.",
            "Hébergement possible : Firebase Hosting, GitHub Pages, Netlify.",
        ],
        subtitle="Réponse à la question : « Est-ce possible de déployer en web ? »",
    )

    add_content_slide(
        prs,
        "Plan de démonstration (5 min)",
        [
            "1. Connexion — compte démo : ahmed@example.com / 123456 (30 s)",
            "2. Recherche & filtres — catégorie, budget, zone (45 s)",
            "3. Détail voiture — dates, prix calculé, paiement Bankili (1 min)",
            "4. Mes réservations — historique, reçu, annulation (45 s)",
            "5. Changement de langue FR → AR depuis le profil (30 s)",
            "6. Espace admin — ajouter une voiture (30 s)",
            "7. Statistiques — tableau de bord (30 s)",
        ],
    )

    add_content_slide(
        prs,
        "Tests & qualité",
        [
            "flutter analyze — aucune erreur sur lib/.",
            "flutter test — tests widget (accueil, recherche).",
            "Compte démo pour la soutenance sans configuration serveur.",
            "Code commenté et structuré selon les bonnes pratiques Flutter.",
            "README.md + PRESENTATION_.md pour la documentation.",
        ],
    )

    add_content_slide(
        prs,
        "Perspectives d'évolution",
        [
            "Remplacer l'API simulée par Firebase Auth + Firestore.",
            "Intégrer les vrais endpoints Bankili pour le paiement mobile.",
            "Notifications push pour les rappels de prise en charge.",
            "Déploiement web avec backend cloud (Firestore).",
            "Rôles administrateur côté serveur.",
        ],
    )

    add_title_slide(
        prs,
        "Merci pour votre attention",
        "Questions ?\n\nAkreli — Réserver une voiture en quelques clics.",
    )

    prs.save(OUTPUT)
    print(f"Présentation générée : {OUTPUT}")


if __name__ == "__main__":
    build()
