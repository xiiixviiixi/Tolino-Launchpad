.class public final Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;
.super Ljava/lang/Object;
.source "FtuLanguageHelper.java"

.field private static locales:[Ljava/util/Locale;

.field private static selectedIndex:I

.field private static button:Landroid/widget/TextView;

.field private static nextView:Landroid/view/View;

.field private static dropPopup:Landroid/widget/ListPopupWindow;

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static wire(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    .locals 5

    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->ensureLocales()V

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "ftu_language_button"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2

    if-eqz v2, :no_lang_id

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->findViewById(I)Landroid/view/View;
    move-result-object v2

    instance-of v3, v2, Landroid/widget/TextView;
    if-eqz v3, :no_lang_view

    check-cast v2, Landroid/widget/TextView;
    sput-object v2, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->button:Landroid/widget/TextView;

    new-instance v3, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$LangClick;
    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$LangClick;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->updateButton()V

    :no_lang_view
    :no_lang_id

    const-string v2, "ftu_language_next"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2

    if-eqz v2, :no_next_id

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->findViewById(I)Landroid/view/View;
    move-result-object v2

    if-eqz v2, :no_next_view

    sput-object v2, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->nextView:Landroid/view/View;

    new-instance v3, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$NextClick;
    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$NextClick;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    :no_next_view
    :no_next_id
    return-void
.end method

.method public static ensureLocales()V
    .locals 5

    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->locales:[Ljava/util/Locale;
    if-nez v0, :done

    const/4 v0, 0x6
    new-array v0, v0, [Ljava/util/Locale;

    const-string v1, "en"
    const-string v2, ""
    invoke-static {v1, v2}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v3
    const/4 v4, 0x0
    aput-object v3, v0, v4

    const-string v1, "de"
    invoke-static {v1, v2}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v3
    const/4 v4, 0x1
    aput-object v3, v0, v4

    const-string v1, "es"
    invoke-static {v1, v2}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v3
    const/4 v4, 0x2
    aput-object v3, v0, v4

    const-string v1, "fr"
    invoke-static {v1, v2}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v3
    const/4 v4, 0x3
    aput-object v3, v0, v4

    const-string v1, "it"
    invoke-static {v1, v2}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v3
    const/4 v4, 0x4
    aput-object v3, v0, v4

    const-string v1, "nl"
    invoke-static {v1, v2}, Lde/telekom/epub/utils/LocaleUtils;->getMatchingLocale(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v3
    const/4 v4, 0x5
    aput-object v3, v0, v4

    sput-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->locales:[Ljava/util/Locale;

    :done
    return-void
.end method

.method public static getLanguageName(Ljava/util/Locale;)Ljava/lang/String;
    .locals 4

    invoke-virtual {p0, p0}, Ljava/util/Locale;->getDisplayLanguage(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :done

    const/4 v1, 0x0
    const/4 v2, 0x1
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1, p0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0

    :done
    return-object v0
.end method

.method public static updateButton()V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->button:Landroid/widget/TextView;
    if-eqz v0, :done

    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->ensureLocales()V

    sget v1, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->selectedIndex:I
    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->locales:[Ljava/util/Locale;
    aget-object v0, v0, v1
    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->getLanguageName(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1

    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->button:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :done
    return-void
.end method

.method public static showChooser(Landroid/app/Activity;)V
    .locals 9

    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->button:Landroid/widget/TextView;
    if-eqz v0, :done

    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->ensureLocales()V

    sget-object v1, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->locales:[Ljava/util/Locale;
    array-length v2, v1
    new-array v3, v2, [Ljava/lang/Object;
    const/4 v4, 0x0

    :loop_start
    if-ge v4, v2, :loop_done

    aget-object v5, v1, v4
    invoke-static {v5}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->getLanguageName(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v5
    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1
    goto :loop_start

    :loop_done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2

    const-string v4, "ftu_language_dropdown_item"
    const-string v5, "layout"
    invoke-virtual {v1, v4, v5, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4

    const-string v5, "ftu_language_dropdown_text"
    const-string v6, "id"
    invoke-virtual {v1, v5, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5

    if-eqz v4, :done
    if-eqz v5, :done

    new-instance v6, Landroid/widget/ArrayAdapter;
    invoke-direct {v6, p0, v4, v5, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;II[Ljava/lang/Object;)V

    new-instance v7, Landroid/widget/ListPopupWindow;
    invoke-direct {v7, p0}, Landroid/widget/ListPopupWindow;-><init>(Landroid/content/Context;)V
    invoke-virtual {v7, v6}, Landroid/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V
    invoke-virtual {v7, v0}, Landroid/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I
    move-result v1
    invoke-virtual {v7, v1}, Landroid/widget/ListPopupWindow;->setWidth(I)V
    const/4 v1, 0x1
    invoke-virtual {v7, v1}, Landroid/widget/ListPopupWindow;->setModal(Z)V

    new-instance v8, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$DropClick;
    invoke-direct {v8}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$DropClick;-><init>()V
    invoke-virtual {v7, v8}, Landroid/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    sput-object v7, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->dropPopup:Landroid/widget/ListPopupWindow;
    invoke-virtual {v7}, Landroid/widget/ListPopupWindow;->show()V

    :done
    return-void
.end method

.method public static dismissDropdown()V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->dropPopup:Landroid/widget/ListPopupWindow;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/widget/ListPopupWindow;->dismiss()V
    const/4 v1, 0x0
    sput-object v1, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->dropPopup:Landroid/widget/ListPopupWindow;

    :done
    return-void
.end method

.method public static onPick(Landroid/app/Activity;I)V
    .locals 1

    if-ltz p1, :ignore

    const/4 v0, 0x6
    if-ge p1, v0, :ignore

    sput p1, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->selectedIndex:I
    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->updateButton()V

    :ignore
    return-void
.end method

.method public static onNext(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    .locals 6

    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->nextView:Landroid/view/View;
    if-eqz v0, :after_disable

    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    :after_disable

    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->dismissDropdown()V
    const/4 v1, 0x0
    sput-object v1, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->button:Landroid/widget/TextView;
    sput-object v1, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->nextView:Landroid/view/View;

    invoke-static {}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->ensureLocales()V

    sget v1, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->selectedIndex:I
    sget-object v2, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->locales:[Ljava/util/Locale;
    aget-object v1, v2, v1

    invoke-static {v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->updateLanguage(Ljava/util/Locale;)V

    new-instance v2, Landroid/os/Handler;
    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    new-instance v3, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$SleepRunnable;
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct {v3, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper$SleepRunnable;-><init>(Landroid/content/Context;)V

    const-wide/16 v4, 0x1f40
    invoke-virtual/range {v2 .. v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    move-result v0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->access$200(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)Z
    move-result v0

    if-nez v0, :go_next

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z
    move-result v0

    if-nez v0, :go_next

    const/4 v0, 0x1
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->access$302(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;Z)Z

    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->showProgressDialog(ZZ)V
    return-void

    :go_next
    invoke-static {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->access$400(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    return-void
.end method
