/// Tous les textes de l'interface, en francais et en arabe.
///
/// Chaque libelle est defini une seule fois avec ses deux langues via _( ).
/// Pour traduire/ajuster un texte : modifie ici, c'est tout.
class AppStrings {
  final String lang; // 'fr' ou 'ar'
  const AppStrings(this.lang);

  bool get isAr => lang == 'ar';
  String _(String fr, String ar) => isAr ? ar : fr;

  // --- Generique ---
  String get appName => 'Tayyibat';
  String get homeTitle => _('Nidam Al-Tayyibat', 'نظام الطيبات');
  String get tagline =>
      _('Aliments selon le document', 'الأطعمة حسب الوثيقة');

  // --- Navigation ---
  String get home => _('Accueil', 'الرئيسية');
  String get categories => _('Catégories', 'الفئات');
  String get search => _('Recherche', 'بحث');
  String get favorites => _('Favoris', 'المفضلة');
  String get settings => _('Réglages', 'الإعدادات');
  String get history => _('Historique', 'السجل');

  // --- Accueil ---
  String get searchHint => _('Rechercher un aliment…', 'ابحث عن طعام…');
  String get healthBannerShort =>
      _('Informatif — ne remplace pas un médecin.', 'معلوماتي — لا يغني عن الطبيب.');
  String get shortcutAllowed => _('Autorisés', 'المسموح');
  String get shortcutForbidden => _('Interdits', 'الممنوع');
  String get seeAll => _('Voir tout', 'عرض الكل');
  String get quickAccess => _('Accès rapide', 'وصول سريع');
  String get rulesTitle =>
      _('Les 6 règles du document', 'القواعد الست في الوثيقة');

  String foodsCount(int n) =>
      isAr ? '$n عنصر' : '$n aliment${n > 1 ? 's' : ''}';

  // --- Filtres ---
  String get filterAll => _('Tous', 'الكل');
  String get filterAllowed => _('Autorisés', 'المسموح');
  String get filterOccasional => _('Occasionnels', 'أحياناً');
  String get filterForbidden => _('Interdits', 'الممنوع');
  String get filterCaution => _('À vérifier', 'يحتاج تحقق');

  // --- Recherche ---
  String get searchPrompt =>
      _('Tapez pour rechercher un aliment.', 'اكتب للبحث عن طعام.');
  String get notFound => _(
        'Aliment non renseigné dans la base. À vérifier.',
        'الطعام غير مذكور في القاعدة. يحتاج تحقق.',
      );
  String get recentSearches => _('Dernières recherches', 'آخر عمليات البحث');

  // --- Fiche aliment ---
  String get categoryLabel => _('Catégorie', 'الفئة');
  String get statusLabel => _('Statut', 'الحالة');
  String get confidenceLabel => _('Niveau de confiance', 'مستوى الثقة');
  String get confidenceValue => _('Selon le document', 'حسب الوثيقة');
  String get descriptionTitle => _('Description', 'الوصف');
  String get recommendationTitle => _('Recommandation', 'التوصية');
  String get alternativesTitle => _('Alternatives', 'البدائل');
  String get noAlternatives =>
      _('Aucune alternative indiquée.', 'لا توجد بدائل مذكورة.');
  String get sourceTitle => _('Source', 'المصدر');
  String get updatedTitle => _('Mis à jour le', 'آخر تحديث');
  String get addFavorite => _('Ajouter aux favoris', 'أضف إلى المفضلة');
  String get removeFavorite => _('Retirer des favoris', 'إزالة من المفضلة');
  String get docInlineNote => _(
        'Information issue du document fourni — à vérifier médicalement.',
        'معلومة من الوثيقة — يجب التحقق طبياً.',
      );
  String get medicalAlert => _(
        'Ne jamais arrêter ou modifier un traitement sans avis médical.',
        'لا توقف أو تعدّل أي علاج دون استشارة الطبيب.',
      );

  // --- Etats vides ---
  String get favoritesEmpty =>
      _('Aucun favori pour le moment.', 'لا توجد مفضلات بعد.');
  String get historyEmpty => _('Aucun historique.', 'لا يوجد سجل.');
  String get recentlyViewed =>
      _('Derniers aliments consultés', 'آخر ما تم عرضه');

  // --- Reglages ---
  String get language => _('Langue', 'اللغة');
  String get theme => _('Thème', 'المظهر');
  String get themeSystem => _('Système', 'حسب النظام');
  String get themeLight => _('Clair', 'فاتح');
  String get themeDark => _('Sombre', 'داكن');
  String get data => _('Données', 'البيانات');
  String get clearHistory => _("Effacer l'historique", 'مسح السجل');
  String get clearFavorites => _('Effacer les favoris', 'مسح المفضلة');
  String get about => _('À propos', 'حول التطبيق');
  String get disclaimer => _('Avertissement santé', 'تنبيه صحي');
  String get cancel => _('Annuler', 'إلغاء');
  String get clear => _('Effacer', 'مسح');
  String get done => _('Terminé', 'تم');
  String get clearHistoryConfirm =>
      _("Effacer tout l'historique ?", 'مسح كل السجل؟');
  String get clearFavoritesConfirm =>
      _('Effacer tous les favoris ?', 'مسح كل المفضلة؟');

  // --- Choix de langue ---
  String get chooseLanguage => _('Choisissez votre langue', 'اختر لغتك');
  String get french => 'Français';
  String get arabic => 'العربية';
  String get continueLabel => _('Continuer', 'متابعة');

  // --- Avertissement (texte complet du document) ---
  String get disclaimerBody => _(
        "Cette application est uniquement informative. Elle présente le contenu d'un document consacré au programme alimentaire appelé « Nidam / Nizam Al-Tayyibat ». Elle ne remplace pas un médecin, un nutritionniste ou un professionnel de santé.\n\n"
            "Le programme Al-Tayyibat est controversé et ne doit jamais être utilisé pour arrêter, remplacer ou réduire un traitement médical prescrit. Toute personne ayant une maladie chronique, un diabète, une maladie cardiaque, rénale, digestive, une grossesse, un traitement médical ou une situation de santé particulière doit demander l'avis d'un professionnel de santé avant tout changement alimentaire.\n\n"
            "L'application ne donne pas de diagnostic médical, ne prescrit aucun traitement et n'affirme pas qu'un aliment peut guérir une maladie.",
        "هذا التطبيق معلوماتي فقط. يعرض محتوى وثيقة حول نظام غذائي يُعرف باسم «نظام الطيبات». لا يُغني هذا التطبيق عن استشارة الطبيب أو أخصائي التغذية أو أي مختص صحي.\n\n"
            "نظام الطيبات محل جدل، ولا يجوز استخدامه لإيقاف أو استبدال أو تقليل أي علاج طبي موصوف. يجب على كل من لديه مرض مزمن، سكري، مرض قلبي، كلوي، هضمي، حمل، علاج طبي، أو حالة صحية خاصة، أن يستشير الطبيب قبل تغيير نظامه الغذائي.\n\n"
            "التطبيق لا يقدم تشخيصاً طبياً، ولا يصف علاجاً، ولا يدّعي أن أي طعام يعالج مرضاً.",
      );

  // --- A propos ---
  String get aboutPhilosophyTitle =>
      _('La philosophie du document', 'فلسفة الوثيقة');
  List<String> get aboutPhilosophy => isAr
      ? const [
          'يقوم النظام على فكرة: «الجسم مبني على التصنيع لا الاستخراج».',
          'تُعرض الصحة كحالة طبيعية للجسم.',
          'تصنّف الوثيقة الأطعمة إلى مسموح وممنوع وحسب التكرار.',
          'يركّز النظام على التكرار وكمية الاستهلاك لا على نوع الطعام فقط.',
          'تُعرض المعلومات كمحتوى وثائقي لا كحقيقة طبية مثبتة.',
        ]
      : const [
          'Le système repose sur l\'idée : « le corps est basé sur la fabrication, non l\'extraction ».',
          'La santé y est présentée comme l\'état naturel du corps.',
          'Le document classe les aliments en autorisés, interdits et selon leur fréquence.',
          'Il insiste sur la répétition et la fréquence, pas seulement sur le type d\'aliment.',
          'Les informations sont du contenu documentaire, non une vérité médicale validée.',
        ];
  String get aboutOriginTitle => _('Origine et limites', 'المصدر والحدود');
  String get aboutOrigin => _(
        "Source : document fourni par l'utilisateur (édition électronique abrégée issue d'altayebaat.com). Cette application reformule et structure ce document ; elle ne constitue pas une validation médicale.",
        'المصدر: وثيقة قدّمها المستخدم (نسخة إلكترونية مختصرة من altayebaat.com). يعيد هذا التطبيق صياغة وترتيب الوثيقة، وهو لا يمثل تصديقاً طبياً.',
      );
  String get version => _('Version', 'الإصدار');

  // --- Les 6 regles ---
  List<String> get rules => isAr
      ? const [
          'لا تأكل إلا عند الجوع الحقيقي.',
          'لا تأكل حتى الشبع الكامل.',
          'الصيام الأسبوعي والشهري حسب الوثيقة.',
          'الخل الطبيعي بعد الطعام حسب الوثيقة.',
          'الماء الدافئ على الريق حسب الوثيقة.',
          'رياضة يومية خفيفة.',
        ]
      : const [
          'Ne manger que lorsqu\'on ressent une vraie faim.',
          'Ne pas manger jusqu\'à satiété complète.',
          'Pratiquer un jeûne hebdomadaire et mensuel selon le document.',
          'Consommer du vinaigre naturel après le repas selon le document.',
          'Boire de l\'eau tiède à jeun selon le document.',
          'Pratiquer une activité physique légère quotidienne.',
        ];
}
