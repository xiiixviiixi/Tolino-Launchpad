.class public Lde/telekom/epub/ui/activities/CustomLauncherHelper;
.super Ljava/lang/Object;

.field private static cachedBooks:Ljava/util/List;
.field private static currentPage:I
.field public static showCloudBooks:Z
.field private static navBuilt:Z
.field private static placeholderView:Landroid/view/View;

.method public static collectExtraBookSlots(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 4

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"

    const-string v3, "home_activity_app_area_book4_cover"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_0
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_0
    check-cast v3, Lde/telekom/epub/ui/views/GridCoverImageView;
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string v3, "home_activity_app_area_book4_progress"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_1
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_1
    check-cast v3, Landroid/widget/ProgressBar;
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string v3, "home_activity_app_area_book4_finished"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_2
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_2
    invoke-interface {p3, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method public static setupAppBar(Landroid/app/Activity;)V
    .locals 6

    # Install the crash guard first and show any recovery notice.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CrashGuard;->install(Landroid/content/Context;)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CrashGuard;->showRecoveryIfNeeded(Landroid/app/Activity;)V

    # Sync the bottom nav fill with the page that is actually showing.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->syncNav(Landroid/app/Activity;)V

    # Restore the bottom nav after returning from the reader.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherNav;->show(Landroid/app/Activity;)V

    # Runs before the guard below (the rest of this method is dormant): a nav
    # tap on a stock sub page asks for a launcher page.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->applyPendingPage(Landroid/app/Activity;)V

    # Header wifi / battery icons: live state, so call it before the dormant part below.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HeadIcons;->refresh(Landroid/app/Activity;)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LightButton;->apply(Landroid/app/Activity;)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/MenuPage;->updateWifiLabel(Landroid/app/Activity;)V

    # Local/Cloud mode button in the launcher header. Also sets its click listener.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupHomeLocalCloudToggle(Landroid/app/Activity;)V

    # Hide the stock "Log in now" header button; keep its view id for stock code.
    if-eqz p0, :hide_login_done
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "home_activity_main_menu_button_login"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :hide_login_done
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :hide_login_done
    const/16 v3, 0x8
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :hide_login_done
    if-nez p0, :done

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupBottomNavFull(Landroid/app/Activity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupHeader(Landroid/app/Activity;)V

    # Legacy fullscreen: set FLAG_FULLSCREEN
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 0x400
    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    # Hide legacy library button with 0dp + gone (view id must stay)
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "id"
    const-string v4, "home_activity_app_area_library_button"
    invoke-virtual {v1, v4, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :done

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :done

    const/16 v5, 0x8
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    if-eqz v5, :done

    const/4 v3, 0x0
    iput v3, v5, Landroid/view/ViewGroup$LayoutParams;->width:I
    iput v3, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :done
    return-void
.end method



.method public static filterBooksForPage(Landroid/app/Activity;Ljava/util/List;)Ljava/util/List;
    .locals 3

    sput-object p1, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->cachedBooks:Ljava/util/List;
    if-nez p1, :cond_0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0

    :cond_0
    sget v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->currentPage:I
    if-gez v0, :cond_1
    const/4 v0, 0x0
    sput v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->currentPage:I

    :cond_1
    # keep the page inside the real page range: ceil(size / 4) - 1
    invoke-interface {p1}, Ljava/util/List;->size()I
    move-result v2
    add-int/lit8 v2, v2, 0x3
    div-int/lit8 v2, v2, 0x4
    add-int/lit8 v1, v2, -0x1
    if-gez v1, :page_min
    const/4 v1, 0x0
    :page_min
    if-le v0, v1, :cond_2
    move v0, v1
    sput v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->currentPage:I

    :cond_2
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->updateBentoDots(Landroid/app/Activity;)V

    mul-int/lit8 v0, v0, 0x4
    invoke-interface {p1}, Ljava/util/List;->size()I
    move-result v1
    if-lt v0, v1, :cond_3
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0

    :cond_3
    add-int/lit8 v2, v0, 0x4
    if-le v2, v1, :cond_4
    move v2, v1

    :cond_4
    invoke-interface {p1, v0, v2}, Ljava/util/List;->subList(II)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public static setBentoPage(Landroid/app/Activity;I)V
    .locals 1

    if-gez p1, :cond_0
    const/4 p1, 0x2

    :cond_0
    const/4 v0, 0x2
    if-le p1, v0, :cond_1
    const/4 p1, 0x0

    :cond_1
    sput p1, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->currentPage:I
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->updateBentoDots(Landroid/app/Activity;)V

    sget-object v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->cachedBooks:Ljava/util/List;
    if-eqz v0, :cond_2
    instance-of p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;
    if-eqz p1, :cond_2
    check-cast p0, Lde/telekom/epub/ui/activities/HomeActivity;
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$000(Lde/telekom/epub/ui/activities/HomeActivity;Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method public static navigateBentoPage(Landroid/app/Activity;I)V
    .locals 1

    sget v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->currentPage:I
    add-int/2addr v0, p1
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setBentoPage(Landroid/app/Activity;I)V
    return-void
.end method

.method private static updateBentoDots(Landroid/app/Activity;)V
    .locals 9

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    sget v2, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->currentPage:I

    # page count = ceil(book count / 4), at least 1 and at most 3
    const/4 v6, 0x1
    sget-object v7, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->cachedBooks:Ljava/util/List;
    if-eqz v7, :pages_done
    invoke-interface {v7}, Ljava/util/List;->size()I
    move-result v8
    add-int/lit8 v8, v8, 0x3
    div-int/lit8 v8, v8, 0x4
    if-lt v8, v6, :pages_done
    move v6, v8

    :pages_done
    const/4 v8, 0x3
    if-le v6, v8, :pages_clamped
    const/4 v6, 0x3

    :pages_clamped
    # the dot row shows only when there is more than one page
    const-string v8, "home_activity_bento_dots_row"
    const-string v5, "id"
    invoke-virtual {v0, v8, v5, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v8
    if-eqz v8, :loop_start
    invoke-virtual {p0, v8}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v8
    if-eqz v8, :loop_start
    const/4 v7, 0x1
    if-gt v6, v7, :row_show
    const/16 v7, 0x8
    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V
    goto :loop_start

    :row_show
    const/4 v7, 0x0
    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    :loop_start
    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x3
    if-ge v3, v4, :end

    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "home_activity_bento_dot_"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4

    const-string v5, "id"
    invoke-virtual {v0, v4, v5, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :next

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/TextView;
    if-eqz v5, :next
    check-cast v4, Landroid/widget/TextView;

    if-ge v3, v6, :dot_hide
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V
    if-ne v3, v2, :dot_off
    const-string v5, "\u25cf"
    goto :dot_set

    :dot_off
    const-string v5, "\u25cb"

    :dot_set
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :next

    :dot_hide
    const/16 v5, 0x8
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    :next
    add-int/lit8 v3, v3, 0x1
    goto :goto_0

    :end
    return-void
.end method

.method public static closeAppDrawer(Landroid/app/Activity;)V
    .locals 5

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"

    const-string v3, "home_activity_app_drawer_page"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_0
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_0
    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const-string v3, "home_activity_bento_dots_row"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_dots_vis
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_dots_vis
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_dots_vis
    const-string v3, "home_activity_app_area_library_button"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_lib_vis
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_lib_vis
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_lib_vis
    const-string v3, "home_activity_main_menu_button_apps"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :cond_1
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/widget/ImageView;
    if-eqz v3, :cond_1
    check-cast v2, Landroid/widget/ImageView;
    const-string v3, "ic_app_drawer"
    const-string v4, "drawable"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :cond_1
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public static showAppDrawer(Landroid/app/Activity;)V
    .locals 13

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"

    const-string v3, "home_activity_app_drawer_page"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-nez v3, :cond_0
    return-void

    :cond_0
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-nez v3, :cond_1
    return-void

    :cond_1
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I
    move-result v4
    if-nez v4, :cond_2
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->closeAppDrawer(Landroid/app/Activity;)V
    return-void

    :cond_2
    const-string v4, "home_activity_app_drawer_grid"
    invoke-virtual {v0, v4, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-nez v4, :cond_3
    return-void

    :cond_3
    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TableLayout;
    if-nez v4, :cond_4
    return-void

    :cond_4
    invoke-virtual {v4}, Landroid/widget/TableLayout;->removeAllViews()V

    new-instance v5, Ljava/util/ArrayList;
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    # Item 0: built-in BrowserActivity
    const-string v6, "ic_app_browser"
    const-string v7, "drawable"
    invoke-virtual {v0, v6, v7, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    const/4 v7, 0x0
    if-eqz v6, :cond_5
    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v7

    :cond_5
    new-instance v6, Landroid/content/Intent;
    const-class v8, Lde/telekom/epub/ui/activities/menu/BrowserActivity;
    invoke-direct {v6, p0, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v8, "Browser"
    invoke-static {p0, v8, v7, v6}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->createDrawerItem(Landroid/app/Activity;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)Landroid/view/View;
    move-result-object v6
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # Query PackageManager for non-system installed/sideloaded launcher apps only
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v6
    new-instance v7, Landroid/content/Intent;
    const-string v8, "android.intent.action.MAIN"
    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v8, "android.intent.category.LAUNCHER"
    invoke-virtual {v7, v8}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const/4 v8, 0x0
    invoke-virtual {v6, v7, v8}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v7

    if-eqz v7, :cond_9
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z
    move-result v8
    if-eqz v8, :cond_9
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Landroid/content/pm/ResolveInfo;
    iget-object v9, v8, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    if-nez v9, :cond_6
    goto :goto_0

    :cond_6
    iget-object v10, v9, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-nez v11, :cond_7
    const-string v11, "de.telekom.epub"
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-eqz v11, :cond_8

    :cond_7
    goto :goto_0

    :cond_8
    # Exclude all system apps (ApplicationInfo.FLAG_SYSTEM == 1)
    iget-object v11, v9, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iget v11, v11, Landroid/content/pm/ApplicationInfo;->flags:I
    and-int/lit8 v11, v11, 0x1
    if-eqz v11, :cond_app_ok
    goto :goto_0

    :cond_app_ok
    invoke-virtual {v8, v6}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v11
    invoke-virtual {v8, v6}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    move-result-object v8
    new-instance v12, Landroid/content/Intent;
    const-string v2, "android.intent.action.MAIN"
    invoke-direct {v12, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v2, "android.intent.category.LAUNCHER"
    invoke-virtual {v12, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    new-instance v2, Landroid/content/ComponentName;
    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    invoke-direct {v2, v10, v9}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v12, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;
    const/high16 v2, 0x10200000
    invoke-virtual {v12, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-static {p0, v11, v8, v12}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->createDrawerItem(Landroid/app/Activity;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)Landroid/view/View;
    move-result-object v8
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :goto_0

    :cond_9
    invoke-interface {v5}, Ljava/util/List;->size()I
    move-result v6
    const/4 v7, 0x0
    const/4 v8, 0x0

    :goto_1
    if-ge v7, v6, :cond_b
    rem-int/lit8 v9, v7, 0x3
    if-nez v9, :cond_a
    new-instance v8, Landroid/widget/TableRow;
    invoke-direct {v8, p0}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V
    invoke-virtual {v4, v8}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    :cond_a
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Landroid/view/View;
    invoke-virtual {v8, v9}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V
    add-int/lit8 v7, v7, 0x1
    goto :goto_1

    :cond_b
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    const-string v2, "id"
    const-string v3, "home_activity_bento_dots_row"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_dots_gone
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_dots_gone
    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_dots_gone
    const-string v3, "home_activity_app_area_library_button"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :cond_lib_gone
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :cond_lib_gone
    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_lib_gone
    const-string v3, "home_activity_main_menu_button_apps"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :cond_c
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/widget/ImageView;
    if-eqz v3, :cond_c
    check-cast v2, Landroid/widget/ImageView;
    const-string v3, "ic_app_drawer_close"
    const-string v4, "drawable"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :cond_c
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_c
    return-void
.end method

.method private static createDrawerItem(Landroid/app/Activity;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)Landroid/view/View;
    .locals 5

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v4, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41600000    # 14.0f
    mul-float/2addr v1, v4
    invoke-static {v1}, Ljava/lang/Math;->round(F)I
    move-result v1
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/widget/ImageView;
    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const/high16 v2, 0x42500000    # 52.0f
    mul-float/2addr v2, v4
    invoke-static {v2}, Ljava/lang/Math;->round(F)I
    move-result v2
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    if-eqz p2, :cond_0
    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -0x1
    const/4 v4, -0x2
    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V
    const/4 v2, 0x2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
    const/high16 v2, 0x41500000    # 13.0f
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V
    const/high16 v2, -0x1000000
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Lde/telekom/epub/ui/activities/CustomLauncherHelper$AppClickListener;
    invoke-direct {v1, p0, p3}, Lde/telekom/epub/ui/activities/CustomLauncherHelper$AppClickListener;-><init>(Landroid/app/Activity;Landroid/content/Intent;)V
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public static fixMissingCover(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 5

    if-nez p0, :cond_0
    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z
    move-result v0
    if-nez v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :cond_ret

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :cond_1

    :cond_ret
    return-void

    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :cond_2
    return-void

    :cond_2
    new-instance v1, Ljava/io/File;
    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/io/File;->exists()Z
    move-result v2
    if-nez v2, :cond_3
    return-void

    :cond_3
    invoke-static {v1}, Lde/telekom/epub/ui/utils/EpubParser;->getEpubMetaData(Ljava/io/File;)Lde/telekom/epub/business/beans/BeanEpubMetadata;
    move-result-object v2
    if-nez v2, :cond_4
    return-void

    :cond_4
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getTitle()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :cond_5
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :cond_5
    invoke-virtual {p0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setTitle(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanEpubMetadata;->getEpubCoverFilePath()Ljava/lang/String;
    move-result-object v2
    if-nez v2, :cond_6
    return-void

    :cond_6
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :cond_7
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :cond_8

    :cond_7
    move-object v3, v0

    :cond_8
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;
    move-result-object v0
    invoke-static {v3, v0}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :cond_9
    return-void

    :cond_9
    new-instance v4, Ljava/io/File;
    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual {v4}, Ljava/io/File;->exists()Z
    move-result v4
    if-nez v4, :cond_a

    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/utils/EpubParser;->storeCoverOriginalSize(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_a
    return-void

    :cond_a
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDefaultCover(Z)V
    invoke-virtual {p0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setScaledcoverUrl(Ljava/lang/String;)V
    invoke-virtual {p0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFrontcoverUrl(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static getBatteryIconRes(I)I
    .locals 1

    div-int/lit8 p0, p0, 0xa
    const v0, 0x7f0e02e8

    packed-switch p0, :pswitch_data_0
    goto :goto_0

    :pswitch_0
    const v0, 0x7f0e02e6
    goto :goto_0

    :pswitch_1
    const v0, 0x7f0e02ee
    goto :goto_0

    :pswitch_2
    const v0, 0x7f0e02ed
    goto :goto_0

    :pswitch_3
    const v0, 0x7f0e02ec
    goto :goto_0

    :pswitch_4
    const v0, 0x7f0e02eb
    goto :goto_0

    :pswitch_5
    const v0, 0x7f0e02ea
    goto :goto_0

    :pswitch_6
    const v0, 0x7f0e02e9
    goto :goto_0

    :pswitch_7
    const v0, 0x7f0e02e7
    goto :goto_0

    :pswitch_8
    const v0, 0x7f0e02e5
    goto :goto_0

    :pswitch_9
    const v0, 0x7f0e02e4

    :goto_0
    :pswitch_a
    return v0

    nop
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_a
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static initMenuBatteryAndMemory(Landroid/app/Activity;)V
    .locals 10

    if-nez p0, :cond_0
    return-void

    :cond_0
    :try_start_0
    const v0, 0x7f080225
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f080224
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;

    invoke-static {p0}, Lde/telekom/epub/ui/utils/UsbUtils;->getBatteryFillPercentage(Landroid/app/Activity;)I
    move-result v2

    if-eqz v0, :cond_1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, " %"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v1, :cond_2
    invoke-static {v2}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->getBatteryIconRes(I)I
    move-result v2
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    const v4, 0x7f09001b
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I
    move-result v3
    invoke-static {p0, v2, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    const v4, 0x7f06014d
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v3
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v4
    sget-object v5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
    invoke-static {v4, v3, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v3
    new-instance v4, Landroid/graphics/Canvas;
    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    const/4 v5, -0x1
    invoke-virtual {v4, v5}, Landroid/graphics/Canvas;->drawColor(I)V
    invoke-virtual {v4}, Landroid/graphics/Canvas;->getWidth()I
    move-result v5
    invoke-virtual {v4}, Landroid/graphics/Canvas;->getHeight()I
    move-result v6
    const/4 v7, 0x0
    invoke-virtual {v2, v7, v7, v5, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
    div-int/lit8 v5, v5, 0x2
    int-to-float v5, v5
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v6
    div-int/lit8 v6, v6, 0x2
    int-to-float v6, v6
    const/high16 v7, 0x42b40000    # 90.0f
    invoke-virtual {v4, v7, v5, v6}, Landroid/graphics/Canvas;->rotate(FFF)V
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_2
    const v0, 0x7f080245
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f080246
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f080244
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;

    const/4 v3, 0x1
    const/4 v4, 0x0

    if-eqz v0, :cond_3
    invoke-static {v3}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardTotalSpace(Z)J
    move-result-wide v5
    const v7, 0x7f0e017a
    new-array v8, v3, [Ljava/lang/Object;
    invoke-static {v5, v6}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;
    move-result-object v5
    aput-object v5, v8, v4
    invoke-virtual {p0, v7, v8}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    if-eqz v1, :cond_4
    invoke-static {v3}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardUsedSpace(Z)J
    move-result-wide v5
    const v7, 0x7f0e04ce
    new-array v8, v3, [Ljava/lang/Object;
    invoke-static {v5, v6}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;
    move-result-object v5
    aput-object v5, v8, v4
    invoke-virtual {p0, v7, v8}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    if-eqz v2, :cond_5
    invoke-static {v3}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J
    move-result-wide v5
    const v7, 0x7f0e04cd
    new-array v8, v3, [Ljava/lang/Object;
    invoke-static {v5, v6}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;
    move-result-object v5
    aput-object v5, v8, v4
    invoke-virtual {p0, v7, v8}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :cond_5
    :catch_1
    return-void
.end method

.method public static setupLibraryLocalCloudToggle(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupHomeLocalCloudToggle(Landroid/app/Activity;)V

    return-void
.end method

.method public static setupHomeLocalCloudToggle(Landroid/app/Activity;)V
    .locals 1

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CrashGuard;->install(Landroid/content/Context;)V

    const-string v0, "home_activity_main_menu_button_local_cloud"
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupLocalCloudToggle(Landroid/app/Activity;Ljava/lang/String;)V

    # Wi-Fi off: local mode, no mode button.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HeadIcons;->syncMode(Landroid/app/Activity;)V

    return-void
.end method

.method private static setupLocalCloudToggle(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 5

    if-nez p0, :cond_0
    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"
    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-nez v2, :cond_1
    return-void

    :cond_1
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-nez v2, :cond_2
    return-void

    :cond_2
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    instance-of v3, v2, Landroid/widget/ImageView;
    if-eqz v3, :cond_5

    sget-boolean v3, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showCloudBooks:Z
    if-eqz v3, :cond_3
    const-string v3, "ic_local_mode"
    goto :goto_0

    :cond_3
    const-string v3, "ic_cloud_mode"

    :goto_0
    const-string v4, "drawable"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :cond_5
    move-object v1, v2
    check-cast v1, Landroid/widget/ImageView;
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_5
    new-instance v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LocalCloudClickListener;
    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LocalCloudClickListener;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

# Refresh the visible book list after the Local/Cloud mode changes.
.method public static refreshForModeChange(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :done

    invoke-static {p0}, Lde/telekom/epub/ui/activities/HeadIcons;->syncMode(Landroid/app/Activity;)V

    instance-of v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;
    if-eqz v0, :done

    # Start the Home bento grid at page 0 with the new list.
    const/4 v1, 0x0
    sput v1, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->currentPage:I

    check-cast p0, Lde/telekom/epub/ui/activities/BasicContentActivity;
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->refreshContentList()V

    :done
    return-void
.end method

.method public static filterLibraryDeliverables(Ljava/util/List;)Ljava/util/List;
    .locals 5

    if-nez p0, :cond_0
    return-object p0

    :cond_0
    const-string v0, "TOLINO_MODE:lib in"
    invoke-interface {p0}, Ljava/util/List;->size()I
    move-result v1
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    sget-boolean v1, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showCloudBooks:Z

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    instance-of v4, v3, Lde/telekom/epub/business/beans/BeanDeliverable;
    if-nez v4, :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :goto_0

    :cond_2
    move-object v4, v3
    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;
    if-eqz v1, :cond_3
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z
    move-result v4
    if-eqz v4, :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :goto_0

    :cond_3
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z
    move-result v4
    if-eqz v4, :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :goto_0

    :cond_4
    const-string v1, "TOLINO_MODE:lib out"
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v2
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static filterAuthors(Ljava/util/List;)Ljava/util/List;
    .locals 13

    if-eqz p0, :null_ret

    const-string v0, "TOLINO_MODE:auth in"
    invoke-interface {p0}, Ljava/util/List;->size()I
    move-result v1
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->PUBLISHING_DATE:Lde/telekom/epub/utils/OrderBy;
    const/4 v2, -0x1
    const/4 v3, 0x1
    const/4 v4, 0x1
    invoke-static {v1, v2, v3, v4}, Lde/telekom/epub/business/DataFacade;->getDeliverablesBy(Lde/telekom/epub/utils/OrderBy;IZZ)Ljava/util/List;
    move-result-object v1
    invoke-static {v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->filterLibraryDeliverables(Ljava/util/List;)Ljava/util/List;
    move-result-object v1

    const/4 v2, 0x0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3

    :book_loop
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :build_list

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;
    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthors()Ljava/util/List;
    move-result-object v5

    if-eqz v5, :count_unknown
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z
    move-result v6
    if-eqz v6, :authors_loop

    :count_unknown
    add-int/lit8 v2, v2, 0x1
    goto :book_loop

    :authors_loop
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6

    :book_author_loop
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z
    move-result v7
    if-eqz v7, :book_loop

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lde/telekom/epub/business/beans/BeanAuthor;
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J
    move-result-wide v8
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v10
    invoke-virtual {v0, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v11
    if-eqz v11, :first_count

    check-cast v11, Ljava/lang/Integer;
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I
    move-result v11
    add-int/lit8 v11, v11, 0x1
    goto :store_count

    :first_count
    const/4 v11, 0x1

    :store_count
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v11
    invoke-virtual {v0, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :book_author_loop

    :build_list
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4

    :filter_loop
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :done

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lde/telekom/epub/business/beans/BeanAuthor;
    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J
    move-result-wide v6
    const-wide/16 v8, -0x2
    cmp-long v10, v6, v8
    if-nez v10, :not_unknown

    if-lez v2, :filter_loop
    invoke-virtual {v5, v2}, Lde/telekom/epub/business/beans/BeanAuthor;->setNumberOfDocuments(I)V
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :filter_loop

    :not_unknown
    const/4 v10, 0x0
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v11
    invoke-virtual {v0, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v11
    if-eqz v11, :after_own

    check-cast v11, Ljava/lang/Integer;
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I
    move-result v10

    :after_own
    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;
    move-result-object v11
    if-eqz v11, :agg_done
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v11

    :agg_loop
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z
    move-result v12
    if-eqz v12, :agg_done

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v12
    invoke-virtual {v0, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v12
    if-eqz v12, :agg_loop

    check-cast v12, Ljava/lang/Integer;
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I
    move-result v12
    add-int/2addr v10, v12
    goto :agg_loop

    :agg_done
    if-lez v10, :filter_loop
    invoke-virtual {v5, v10}, Lde/telekom/epub/business/beans/BeanAuthor;->setNumberOfDocuments(I)V
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :filter_loop

    :done
    const-string v4, "TOLINO_MODE:auth out"
    invoke-interface {v3}, Ljava/util/List;->size()I
    move-result v5
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :null_ret
    return-object p0
.end method

.method public static filterCollections(Ljava/util/List;)Ljava/util/List;
    .locals 8

    if-eqz p0, :null_ret

    const-string v0, "TOLINO_MODE:coll in"
    invoke-interface {p0}, Ljava/util/List;->size()I
    move-result v1
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1

    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lde/telekom/epub/business/beans/BeanCollections;
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J
    move-result-wide v3
    const/4 v5, 0x1
    sget-object v6, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;
    const/4 v7, -0x1
    invoke-static {v3, v4, v5, v6, v7}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Ljava/util/List;
    move-result-object v3
    invoke-static {v3}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->filterLibraryDeliverables(Ljava/util/List;)Ljava/util/List;
    move-result-object v3
    invoke-interface {v3}, Ljava/util/List;->size()I
    move-result v4
    invoke-virtual {v2, v4}, Lde/telekom/epub/business/beans/BeanCollections;->setItemCount(I)V
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-eqz v3, :loop

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :loop

    :done
    const-string v4, "TOLINO_MODE:coll out"
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v5
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :null_ret
    return-object p0
.end method

.method public static setupHeader(Landroid/app/Activity;)V
    .locals 7

    const-string v5, "NAVFIX"
    const-string v6, "header"
    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p0, :done

    # The clock is a TextClock in the layout, it binds to the system time by itself.
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"

    # Clock visible
    const-string v3, "home_activity_clock"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :done
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :done
    # Header buttons keep their stock listeners; only the clock is handled here.
    return-void
.end method



.method private static createNavButton(Landroid/app/Activity;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    const/high16 v1, 0x41400000    # 12.0f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V
    const/high16 v1, -0x1000000
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0x0
    const/4 v3, -0x1
    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v2, 0x3f800000    # 1.0f
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;
    invoke-direct {v1, p0, p2}, Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;-><init>(Landroid/app/Activity;I)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public static setupBottomNavFull(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "home_activity_bottom_nav"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done

    invoke-static {p0}, Lde/telekom/epub/ui/activities/NavItem;->setHostActivity(Landroid/app/Activity;)V

    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x1
    sput-boolean v1, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->navBuilt:Z

    :done
    return-void
.end method

.method private static showPlaceholder(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 5

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "home_activity_content_area"
    const-string v4, "id"
    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :done
    check-cast v0, Landroid/view/ViewGroup;

    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V
    const/high16 v2, 0x41a00000    # 20.0f
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V
    const/high16 v2, -0x1000000
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V
    const v2, -0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -0x1
    const/4 v4, -0x1
    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    sput-object v1, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->placeholderView:Landroid/view/View;

    :done
    return-void
.end method

.method public static setupHomeEmpty(Landroid/app/Activity;)V
    .locals 6

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    # Custom hint text.
    const-string v2, "home_empty_hint"
    const-string v3, "string"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :hint_done

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v2

    const-string v3, "home_activity_app_area_empty_text"
    const-string v4, "id"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :hint_done

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :hint_done

    check-cast v3, Landroid/widget/TextView;
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :hint_done
    # Setup now button opens the stock setup / login flow.
    const-string v3, "home_activity_app_area_empty_setup_button"
    const-string v4, "id"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :button_done

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :button_done

    new-instance v4, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;
    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :button_done
    # Hide the old bottom-right "To my books" pill.
    const-string v3, "home_activity_app_area_empty_area_library_button"
    const-string v4, "id"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :done

    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method

.method public static initAccountLoginButton(Landroid/app/Activity;)V
    .locals 7

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "account_menu_activity_login_button"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    instance-of v3, v2, Landroid/widget/Button;
    if-eqz v3, :done
    check-cast v2, Landroid/widget/Button;

    # Logged in: keep the stock button (stock listener handles logout).
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;
    move-result-object v3
    invoke-virtual {v3}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z
    move-result v3
    if-nez v3, :done

    # Stock label: "Setup now" while the app config is missing, else "Log in now".
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;
    move-result-object v3
    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z
    move-result v3

    const/4 v4, 0x0
    if-nez v3, :text_login
    const-string v5, "home_activity_activation_area_activate_button"
    goto :text_ready

    :text_login
    const-string v5, "home_activity_button_login"

    :text_ready
    const-string v3, "string"
    invoke-virtual {v0, v5, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    # VISIBLE
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    # The button carries the label, the stock text line stays hidden.
    const-string v5, "account_menu_activity_login_text"
    const-string v3, "id"
    invoke-virtual {v0, v5, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :text_hidden
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :text_hidden
    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :text_hidden
    new-instance v3, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;
    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginSetupClickListener;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    # Move the Setup now button into the launcher header, right side, just
    # left of the header icons. The header is added by ChromePage after
    # onResume, so post the move to the decor view.
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v5
    if-eqz v5, :done
    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v5
    if-eqz v5, :done

    new-instance v3, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginMove;
    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginMove;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v5, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :done
    return-void
.end method

# Moves account_menu_activity_login_button (Setup now / Log in now) from the
# account page rows into the header icon row, before the header icons.
.method public static moveLoginToHeader(Landroid/app/Activity;)V
    .locals 7

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "account_menu_activity_login_button"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done

    # The header row of the account page itself (application_main_menu_slimtop).
    const-string v4, "application_main_menu_slimtop"
    const-string v3, "id"
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0, v4, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :done
    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :done
    instance-of v5, v4, Landroid/view/ViewGroup;
    if-eqz v5, :done
    check-cast v4, Landroid/view/ViewGroup;

    # Already in the header?
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v5
    if-ne v5, v4, :not_there
    return-void

    :not_there
    instance-of v6, v5, Landroid/view/ViewGroup;
    if-eqz v6, :attach
    check-cast v5, Landroid/view/ViewGroup;
    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :attach
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    instance-of v6, v3, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v6, :add
    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v6, 0x10
    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    iput v6, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    goto :add_it

    :add
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x2
    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v6, 0x10
    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    iput v6, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    :add_it
    invoke-virtual {v4, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :done
    return-void
.end method

.method public static openMenu(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :done

    const-string v0, "TOLINO_NAV"
    const-string v1, "openMenu"
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/content/Intent;
    invoke-direct {v0}, Landroid/content/Intent;-><init>()V
    const-string v1, "com.tsswco.tolinolauncher"
    const-string v2, "de.telekom.epub.ui.activities.menu.MenuActivity"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :done
    return-void
.end method

.method public static showPage(Landroid/app/Activity;I)V
    .locals 3

    if-eqz p0, :done

    # On a stock menu sub page (settings / my account / information) the launcher
    # views do not exist: bring HomeActivity back on that page instead.
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/ChromePage;->routeFromSubPage(Landroid/app/Activity;I)Z
    move-result v0
    if-nez v0, :done

    sget-object v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->placeholderView:Landroid/view/View;
    if-eqz v0, :no_placeholder
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-eqz v2, :clear_placeholder
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :clear_placeholder
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->placeholderView:Landroid/view/View;

    :no_placeholder
    # The custom in-launcher LibraryPage was removed; the library button opens stock ContentActivity.

    packed-switch p1, :switch_data

    :page_books
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/AppsPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/MenuPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->hide()V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->closeAppDrawer(Landroid/app/Activity;)V
    const/4 v0, 0x0
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setBentoPage(Landroid/app/Activity;I)V
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    goto :done

    :page_notes
    invoke-static {}, Lde/telekom/epub/ui/activities/AppsPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/MenuPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->hide()V
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NotesPage;->show(Landroid/app/Activity;)V
    goto :done

    :page_apps
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/MenuPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/AppsPage;->isShown()Z
    move-result v0
    if-nez v0, :apps_show
    const/4 v0, 0x2
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    goto :done

    :apps_show
    invoke-static {p0}, Lde/telekom/epub/ui/activities/AppsPage;->toggleActivity(Landroid/app/Activity;)V
    goto :done

    :page_library
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/AppsPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/MenuPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->hide()V
    const/4 v0, 0x3
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    # Open the stock My books / library page.
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lde/telekom/epub/ui/activities/ContentActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "de.telekom.epub.intent.EXTRA_IS_LIBRARY_EMPTY"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    goto :done

    :page_menu
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/AppsPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->hide()V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->closeAppDrawer(Landroid/app/Activity;)V
    const/4 v0, -0x1
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/MenuPage;->show(Landroid/app/Activity;)V
    goto :done

    # Page 5: the file manager page, opened from the Menu row above Settings.
    :page_files
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/AppsPage;->hide()V
    invoke-static {}, Lde/telekom/epub/ui/activities/MenuPage;->hide()V
    const/4 v0, -0x1
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/FilesPage;->show(Landroid/app/Activity;)V
    goto :done

    :done
    return-void

    :switch_data
    .packed-switch 0x0
        :page_books
        :page_notes
        :page_apps
        :page_library
        :page_menu
        :page_files
    .end packed-switch
.end method

# True when the page view belongs to this activity instance (not a stale view
# from a destroyed activity).
.method private static isPageAttached(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 2

    const/4 v0, 0x0
    if-eqz p1, :done
    if-eqz p0, :done
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    if-ne v1, p0, :done
    const/4 v0, 0x1

    :done
    return v0
.end method

# Sets the nav fill from the overlay page attached to this HomeActivity.
# No overlay attached means the Home page is showing.
.method private static syncNav(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :done
    const/4 v0, 0x0

    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->pageView:Landroid/view/View;
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->isPageAttached(Landroid/app/Activity;Landroid/view/View;)Z
    move-result v2
    if-eqz v2, :check_menu
    const/4 v0, -0x1
    goto :apply

    :check_menu
    sget-object v1, Lde/telekom/epub/ui/activities/MenuPage;->pageView:Landroid/view/View;
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->isPageAttached(Landroid/app/Activity;Landroid/view/View;)Z
    move-result v2
    if-eqz v2, :check_notes
    const/4 v0, -0x1
    goto :apply

    :check_notes
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->pageView:Landroid/view/View;
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->isPageAttached(Landroid/app/Activity;Landroid/view/View;)Z
    move-result v2
    if-eqz v2, :check_apps
    const/4 v0, 0x1
    goto :apply

    :check_apps
    sget-object v1, Lde/telekom/epub/ui/activities/AppsPage;->pageView:Landroid/view/View;
    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->isPageAttached(Landroid/app/Activity;Landroid/view/View;)Z
    move-result v2
    if-eqz v2, :apply
    const/4 v0, 0x2

    :apply
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V

    :done
    return-void
.end method

# Swaps the bottom navigation icons to show the open page.
# page: 0 Home, 1 Notes, 2 Apps, 3 Library, anything else = no active icon.
.method public static setActiveNav(Landroid/app/Activity;I)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/activities/NavItem;->setHostActivity(Landroid/app/Activity;)V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NavItem;->setActivePage(I)V

    # Show the mode switcher only on the Home page and library pages.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HeadIcons;->syncMode(Landroid/app/Activity;)V
    return-void
.end method
