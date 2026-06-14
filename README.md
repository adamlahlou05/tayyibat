# Tayyibat — application Android (FR / العربية)

Application **informative** et **hors-ligne** autour du programme alimentaire
*Nidam / Nizam Al-Tayyibat*. Elle permet de consulter le statut des aliments
**selon le document fourni** : autorisé, interdit, fréquence de consommation, etc.

> ⚕️ **Avertissement** : application uniquement informative. Elle ne remplace pas
> un médecin ni un professionnel de santé, ne donne aucun diagnostic et ne doit
> jamais servir à arrêter un traitement. Le programme Al-Tayyibat est controversé.
> Voir l'écran « Avertissement santé » dans l'application.

---

## 1. Fonctionnalités (V1)

- 📵 Aucun compte, aucune connexion, aucune publicité — **100 % hors-ligne**.
- 🌍 Bilingue **français / arabe** avec écriture **droite-à-gauche** propre.
- 🔎 Recherche tolérante (accents, majuscules, fautes simples, synonymes, FR + AR).
- 🗂️ 20 catégories, 107 aliments, filtres par statut.
- 🧾 Fiche détaillée par aliment : statut, description, recommandation, alternatives,
  source, niveau de confiance, alerte médicale si nécessaire.
- ⭐ Favoris locaux + 🕘 historique local (consultations & recherches).
- 🎨 Design moderne (vert nature + miel), **mode clair et sombre**.
- 📱 Responsive téléphone & tablette Android.

## 2. Technologies

| Élément | Choix |
|---|---|
| Framework | **Flutter** (Material 3) |
| État | **Riverpod** |
| Navigation | **go_router** |
| Stockage local | **shared_preferences** (favoris, historique, langue, thème) |
| Base alimentaire | **JSON** embarqué dans `assets/data/` |
| Build APK | **GitHub Actions** (cloud, rien à installer) |

## 3. Structure du projet

```
nidam-tayyibat-app/
├─ .github/workflows/build-apk.yml   # compile l'APK dans le cloud
├─ assets/data/
│  ├─ categories.json                # 20 catégories
│  └─ foods.json                     # 107 aliments
├─ assets/images/foods/              # (vide) pour tes futures photos
├─ tools/generate_data.py           # régénère les JSON depuis le document
├─ lib/
│  ├─ main.dart, app.dart
│  ├─ core/        # thème, couleurs, i18n, utils, routeur
│  ├─ data/        # modèles + repository
│  ├─ providers/   # Riverpod (langue, thème, favoris, historique)
│  ├─ features/    # un dossier par écran
│  └─ widgets/     # cartes, badges, vignettes
└─ pubspec.yaml
```

> Le dossier `android/` n'est **pas** versionné : il est recréé automatiquement
> par GitHub Actions lors du build (`flutter create`).

---

## 4. Générer l'APK dans le cloud (recommandé, rien à installer)

Tu n'as besoin que d'un **compte GitHub** (gratuit) et de **Git**.

### Étape A — Installer Git (une seule fois)
1. Télécharge Git pour Windows : https://git-scm.com/download/win
2. Installe-le en laissant les options par défaut.

### Étape B — Créer un dépôt GitHub
1. Crée un compte sur https://github.com
2. Clique sur **New repository**, nomme-le par exemple `tayyibat`, laisse-le
   **Public** ou **Private**, puis **Create repository**.

### Étape C — Envoyer le projet sur GitHub
Ouvre **PowerShell** dans le dossier du projet et lance (remplace `TON-PSEUDO`) :

```powershell
cd "C:\Users\AdamLahlou\Documents\DOC perso temporaire\nidam-tayyibat-app"
git init
git add .
git commit -m "Tayyibat v1"
git branch -M main
git remote add origin https://github.com/TON-PSEUDO/tayyibat.git
git push -u origin main
```

### Étape D — Récupérer l'APK
1. Sur GitHub, ouvre ton dépôt → onglet **Actions**.
2. Le workflow **« Build APK Tayyibat »** se lance tout seul (~5–8 min).
3. Quand il est ✅ vert, clique dessus → section **Artifacts** →
   télécharge **`tayyibat-apk`** (un fichier `.zip`).
4. Décompresse-le : tu obtiens **`app-release.apk`**.

> Tu peux aussi relancer le build à la main : Actions → *Build APK Tayyibat* →
> **Run workflow**.

---

## 5. Installer l'APK sur ton téléphone Android

1. Transfère `app-release.apk` sur ton téléphone (câble USB, Google Drive,
   e-mail à toi-même, etc.).
2. Sur le téléphone, ouvre le fichier avec le gestionnaire de fichiers.
3. Android demandera d'**autoriser l'installation depuis cette source** :
   accepte (Paramètres → « Installer des applications inconnues »).
4. Installe, puis ouvre **Tayyibat**. Au premier lancement, choisis la langue.

> Aucune connexion Internet n'est nécessaire pour utiliser l'application.

### Dépannage : « Application non installée »

Cette erreur vient presque toujours de la **signature de l'APK**, pas du téléphone.

- **Cause principale** : un APK déjà installé (ou tenté) avec une signature
  différente. Désormais la CI signe **tous** les builds avec une **clé stable**
  (`ci/debug.keystore`, créée au premier build). Mais le tout premier APK
  « stable » a une signature différente des anciens essais.
  👉 **Désinstalle d'abord toute version précédente de Tayyibat**, puis installe
  le nouvel APK. Ensuite, toutes les mises à jour s'installeront sans souci.
- **Play Protect** : si un message « Application potentiellement dangereuse »
  apparaît, choisis **« Installer quand même »**.
- **Sources inconnues** : autorise l'app qui ouvre l'APK (gestionnaire de
  fichiers / navigateur) à installer des applications inconnues.
- **Téléchargement** : vérifie que l'APK est **complètement** téléchargé puis
  bien **extrait du .zip** (on installe `app-release.apk`, pas le `.zip`).

---

## 6. Modifier la base alimentaire

Tout est dans **`assets/data/foods.json`** (et `categories.json`).
Deux façons de faire :

### Option 1 — éditer directement le JSON
Ajoute un objet dans `foods.json` en respectant les champs :

```json
{
  "id": "mon_aliment",
  "nom_fr": "Mon aliment",
  "nom_ar": "طعامي",
  "synonymes_fr": ["synonyme"],
  "synonymes_ar": ["مرادف"],
  "categorie": "fruits_allowed",
  "statut": "weekly",
  "autorisation_document": "allowed",
  "description_fr": "Selon le document : ...",
  "description_ar": "حسب الوثيقة: ...",
  "recommandation_fr": "...",
  "recommandation_ar": "...",
  "alternatives_ids": ["raisin"],
  "image": "mon_aliment.png",
  "source": "Document utilisateur",
  "niveau_confiance": "document",
  "medical_warning": false,
  "date_mise_a_jour": "2026-06-14"
}
```

- `categorie` doit exister dans `categories.json`.
- `statut` : `essential`, `daily`, `weekly`, `occasional`, `forbidden`,
  `caution` ou `unknown`.
- `alternatives_ids` : des `id` d'autres aliments existants.

### Option 2 — régénérer depuis le script (recommandé)
Ajoute/édite ta ligne dans la liste `FOODS` de **`tools/generate_data.py`**,
puis relance :

```powershell
py tools/generate_data.py
```

Le script vérifie automatiquement les catégories et alternatives manquantes,
puis réécrit `foods.json` et `categories.json`.

Pousse ensuite tes changements (`git add . ; git commit -m "maj base" ; git push`)
pour reconstruire un nouvel APK.

---

## 7. Ajouter / remplacer une image d'aliment

Par défaut, l'app affiche une **icône générée par catégorie** (toujours jolie,
zéro fichier à fournir). Pour utiliser de **vraies photos** :

1. Mets tes images dans `assets/images/foods/` (PNG carrés, ~512×512,
   noms simples sans accent : `cerise.png`, `poulet.png`, …).
2. Ajoute un fichier `default_food.png` (image par défaut).
3. Dans `pubspec.yaml`, décommente / ajoute le dossier sous `assets:` :
   ```yaml
   flutter:
     assets:
       - assets/data/categories.json
       - assets/data/foods.json
       - assets/images/foods/
   ```
4. Dans `lib/widgets/food_image.dart`, passe la constante :
   ```dart
   const bool kUseRealPhotos = true;
   ```
5. Vérifie que le champ `image` de chaque aliment correspond au nom du fichier.

Si une image manque, l'app retombe automatiquement sur l'icône de catégorie.

---

## 8. Avertissement médical (rappel)

Cette application présente le contenu d'un document. Elle ne constitue pas un
avis médical. Toute personne avec une maladie chronique, un traitement, un
diabète, des problèmes cardiaques/rénaux/digestifs, une grossesse ou une
situation particulière doit consulter un professionnel de santé avant tout
changement alimentaire. **Ne jamais arrêter un traitement sans avis médical.**

---

## 9. Roadmap V2 (architecture déjà prévue)

- 📷 Scanner code-barres (nécessite une base produits en ligne).
- 🧠 Reconnaissance photo d'aliment (nécessite une IA / cloud).
- ✏️ Ajout & modification d'aliments dans l'app.
- 📤 Import / export JSON de la base.
- 🛒 Liste de courses, planning repas, notifications.
- ☁️ Sauvegarde cloud optionnelle.
- 🟢 Publication sur Google Play Store (icône, package, politique de
  confidentialité minimale, sans tracking).

---

## 10. Lancer en local (optionnel, si tu installes Flutter plus tard)

```powershell
flutter pub get
flutter run            # sur un téléphone branché ou un émulateur
flutter build apk --release
```

L'APK sera dans `build/app/outputs/flutter-apk/app-release.apk`.
