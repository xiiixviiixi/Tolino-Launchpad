.class public final Lde/telekom/epub/ui/activities/AppsPage;
.super Ljava/lang/Object;
.source "AppsPage.java"

.field public static pageView:Landroid/view/View;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static isShown()Z
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/AppsPage;->pageView:Landroid/view/View;
    if-eqz v0, :shown
    const/4 v0, 0x0
    return v0

    :shown
    const/4 v0, 0x1
    return v0
.end method

.method public static hide()V
    .locals 3

    sget-object v0, Lde/telekom/epub/ui/activities/AppsPage;->pageView:Landroid/view/View;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-eqz v2, :cleared
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cleared
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/AppsPage;->pageView:Landroid/view/View;

    :done
    return-void
.end method

.method public static toggle(Landroid/view/View;)V
    .locals 2

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    instance-of v1, v0, Landroid/app/Activity;
    if-eqz v1, :done
    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AppsPage;->toggleActivity(Landroid/app/Activity;)V

    :done
    return-void
.end method

.method public static toggleActivity(Landroid/app/Activity;)V
    .locals 6

    if-eqz p0, :done

    sget-object v0, Lde/telekom/epub/ui/activities/AppsPage;->pageView:Landroid/view/View;
    if-eqz v0, :build

    invoke-static {}, Lde/telekom/epub/ui/activities/AppsPage;->hide()V
    const/4 v0, 0x0
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    return-void

    :build
    # Container: the FrameLayout between the header and the bottom nav
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "home_activity_content_area"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-eqz v3, :done
    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {p0}, Lde/telekom/epub/ui/activities/AppsPage;->build(Landroid/content/Context;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :done

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -0x1
    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sput-object v3, Lde/telekom/epub/ui/activities/AppsPage;->pageView:Landroid/view/View;
    const/4 v0, 0x2
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V

    :done
    return-void
.end method

.method private static build(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    invoke-static {p0}, Lde/telekom/epub/ui/activities/AppsSimpleView;->build(Landroid/content/Context;)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private static buildLegacy(Landroid/content/Context;)Landroid/view/View;
    .locals 15

    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    const v1, -0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v4, v3, Landroid/util/DisplayMetrics;->density:F
    const/high16 v3, 0x41800000    # 16.0f
    mul-float v3, v3, v4
    invoke-static {v3}, Ljava/lang/Math;->round(F)I
    move-result v3
    const/high16 v5, 0x41200000    # 10.0f
    mul-float v5, v5, v4
    invoke-static {v5}, Ljava/lang/Math;->round(F)I
    move-result v5
    invoke-virtual {v1, v3, v5, v3, v5}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2

    new-instance v3, Landroid/content/Intent;
    const-string v4, "android.intent.action.MAIN"
    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v4, "android.intent.category.LAUNCHER"
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const/4 v4, 0x0
    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v3

    if-eqz v3, :scan_done

    invoke-interface {v3}, Ljava/util/List;->size()I
    move-result v4

    const/4 v5, 0x0

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/AppsPage;->browserRow(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    move-result-object v6

    :loop
    if-ge v5, v4, :scan_done

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Landroid/content/pm/ResolveInfo;
    iget-object v8, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    if-eqz v8, :next

    iget-object v9, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v10
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :next

    # hide the apps that should not show on this page
    const-string v10, "de.telekom.epub"
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :next

    const-string v10, "tolino.crashreporter"
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :next

    const-string v10, "com.ntx.msg"
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :next

    const-string v10, "ntx.PowerEnhance"
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :next

    const-string v10, "git.shin.rakuyomi_bridge.headless"
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-nez v10, :next

    # New row at the start and after every four cells
    if-eqz v6, :new_row

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v10
    const/4 v11, 0x3
    if-lt v10, v11, :have_row

    :new_row
    new-instance v6, Landroid/widget/LinearLayout;
    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v10, 0x0
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v10, 0x40400000    # 3.0f
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setWeightSum(F)V
    const/16 v10, 0x0
    const/16 v11, 0x8
    invoke-virtual {v6, v10, v11, v10, v11}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :have_row
    new-instance v11, Landroid/content/Intent;
    const-string v10, "android.intent.action.MAIN"
    invoke-direct {v11, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v10, "android.intent.category.LAUNCHER"
    invoke-virtual {v11, v10}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    new-instance v10, Landroid/content/ComponentName;
    iget-object v12, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    invoke-direct {v10, v9, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v11, v10}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;
    const/high16 v10, 0x10200000
    invoke-virtual {v11, v10}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v7, v2}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v12
    invoke-virtual {v7, v2}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    move-result-object v13

    invoke-static {p0, v9, v13}, Lde/telekom/epub/ui/activities/AppsPage;->iconFor(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v13

    invoke-static {p0, v12, v13, v11}, Lde/telekom/epub/ui/activities/AppsPage;->cell(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)Landroid/view/View;
    move-result-object v12

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, 0x0
    const/4 v9, -0x2
    const/high16 v8, 0x3f800000
    invoke-direct {v14, v10, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/4 v10, 0x5
    const/4 v11, 0x0
    invoke-virtual {v14, v10, v11, v10, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v12, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v6, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :next
    add-int/lit8 v5, v5, 0x1
    goto :loop

    :scan_done
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    return-object v0
.end method

.method private static browserRow(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 8

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v2, 0x40400000    # 3.0f
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setWeightSum(F)V
    const/16 v2, 0x0
    const/16 v3, 0x8
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3

    const/4 v4, 0x0
    const-string v5, "ic_app_browser"
    const-string v6, "drawable"
    invoke-virtual {v2, v5, v6, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    if-eqz v5, :icon_done
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v4

    :icon_done
    new-instance v5, Landroid/content/Intent;
    const-class v6, Lde/telekom/epub/ui/activities/menu/BrowserActivity;
    invoke-direct {v5, p0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v6, "Browser"
    invoke-static {p0, v6, v4, v5}, Lde/telekom/epub/ui/activities/AppsPage;->cell(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)Landroid/view/View;
    move-result-object v4

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, 0x0
    const/4 v5, -0x2
    const/high16 v2, 0x3f800000    # 1.0f
    invoke-direct {v6, v7, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/4 v5, 0x5
    invoke-virtual {v6, v5, v7, v5, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/AppsPage;->drawerNews(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    return-object v1
.end method

.method private static drawerNews(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 9

    const/4 v0, 0x0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "ic_news_launchpad"
    const-string v4, "drawable"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :icon_done
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0

    :icon_done
    new-instance v3, Landroid/content/Intent;
    const-class v4, Lde/telekom/epub/ui/news/NewsFeedActivity;
    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "News"
    invoke-static {p0, v4, v0, v3}, Lde/telekom/epub/ui/activities/AppsPage;->cell(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)Landroid/view/View;
    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, 0x0
    const/4 v7, -0x2
    const/high16 v8, 0x3f800000    # 1.0f
    invoke-direct {v5, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/4 v0, 0x5
    invoke-virtual {v5, v0, v6, v0, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static iconFor(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 4

    const/4 v0, 0x0
    if-eqz p1, :fallback

    const-string v1, "com.android.settings"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_koreader

    const-string v0, "ic_app_settings"
    goto :have_name

    :check_koreader
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    const-string v2, "koreader"
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :fallback

    const-string v0, "ic_app_koreader"

    :have_name
    if-eqz v0, :fallback


    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "drawable"
    invoke-virtual {v1, v0, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :fallback

    :try_start_0
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    if-eqz v0, :fallback
    return-object v0

    :catch_0
    move-exception v0

    :fallback
    return-object p2
.end method

.method private static cell(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)Landroid/view/View;
    .locals 5

    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    const-string v2, "app_drawer_card"
    const-string v1, "drawable"
    invoke-virtual {v3, v2, v1, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :card_bg_done
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    :card_bg_done
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V
    const/16 v1, 0x8
    const/16 v2, 0x10
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v0, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v1, Lde/telekom/epub/ui/activities/AppsPage$Launcher;
    invoke-direct {v1}, Lde/telekom/epub/ui/activities/AppsPage$Launcher;-><init>()V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/ImageView;
    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v3, 0x50
    const/16 v4, 0x50
    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v2, 0x41600000
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V
    const/high16 v2, -0x1000000
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0
.end method
