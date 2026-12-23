.class public final Lde/telekom/epub/ui/activities/ChromePage;
.super Ljava/lang/Object;
.source "ChromePage.java"

# Keeps the launcher header and the bottom navigation bar visible on the stock
# pages that open as separate activities (settings, my account, information and
# their sub pages). The activity content is wrapped in a vertical LinearLayout:
# header (home_activity_main_menu) / content (weight 1) / bottom nav
# (home_activity_bottom_nav).
#
# The nav items keep their own NavItem click, which calls
# CustomLauncherHelper.showPage(). showPage() asks routeFromSubPage() first: on a
# sub page it stores the page here and brings HomeActivity to the front, and
# HomeActivity calls applyPendingPage() from setupAppBar() in onResume.

.field private static pendingPage:I = -1

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# Post the wrap to the decor view so it runs after the subclass called
# setContentView() (BaseActivity.onCreate runs before that).
.method public static attachDeferred(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :done

    # Only the menu and library pages get the launcher chrome.
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/ChromePage;->isSubPage(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done

    new-instance v1, Lde/telekom/epub/ui/activities/ChromePage$Attach;
    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ChromePage$Attach;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :done
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 12

    if-eqz p0, :done

    # The content frame of the decor view (android.R.id.content).
    const v0, 0x1020002
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :done
    check-cast v0, Landroid/view/ViewGroup;

    # Exactly one child: the layout the activity set. Otherwise leave it alone.
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    const/4 v2, 0x1
    if-ne v1, v2, :done

    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done

    # Already wrapped?
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v2
    const-string v3, "tolino_chrome"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v4

    const-string v5, "home_activity_main_menu"
    const-string v6, "layout"
    invoke-virtual {v3, v5, v6, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    if-eqz v5, :done

    const-string v6, "home_activity_bottom_nav"
    const-string v7, "layout"
    invoke-virtual {v3, v6, v7, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    if-eqz v6, :done

    const-string v7, "application_head_menu_button_height"
    const-string v8, "dimen"
    invoke-virtual {v3, v7, v8, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v7
    if-eqz v7, :done
    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v7

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v8
    const/4 v9, 0x0
    invoke-virtual {v8, v5, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :done
    invoke-virtual {v8, v6, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :done

    # Hide the launcher app header on the first-time WLAN setup page only.
    # The page keeps its own header (title, back arrow and Next button).
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v10
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v10
    const-string v11, "de.telekom.epub.ui.activities.menu.settings.SettingsWifiActivity"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :header_ok
    # The setup page shows its Next button in the page header; the normal WLAN
    # settings page hides it. Use that to tell the two pages apart.
    const-string v10, "application_main_menu_slimtop_button_edit"
    const-string v11, "id"
    invoke-virtual {v3, v10, v11, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v10
    if-eqz v10, :header_ok
    invoke-virtual {p0, v10}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v10
    if-eqz v10, :header_ok
    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I
    move-result v10
    if-nez v10, :header_ok
    const/16 v10, 0x8
    invoke-virtual {v5, v10}, Landroid/view/View;->setVisibility(I)V

    :header_ok
    new-instance v8, Landroid/widget/LinearLayout;
    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v9, 0x1
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const v9, -0x1
    invoke-virtual {v8, v9}, Landroid/view/View;->setBackgroundColor(I)V

    # Header: match_parent x wrap_content.
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, -0x1
    const/4 v11, -0x2
    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v8, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Page content: match_parent x 0dp, weight 1.
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, -0x1
    const/4 v11, 0x0
    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v10, 0x3f800000
    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    invoke-virtual {v8, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Bottom nav: match_parent x header height. The menu pages do not get it.
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Lde/telekom/epub/ui/activities/ChromePage;->isMenuPage(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :nav_done

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v10, -0x1
    invoke-direct {v9, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v8, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :nav_done

    const-string v9, "tolino_chrome"
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v10, -0x1
    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Menu sub pages have no bottom nav: keep the nav unselected (like the Menu
    # page) so returning to Menu does not select Home.
    if-eqz v3, :nav_library
    const/4 v0, -0x1
    goto :nav_set

    :nav_library
    const/4 v0, 0x3

    :nav_set
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->applyPageIcons(Landroid/app/Activity;)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->applyLibraryHeaderActions(Landroid/app/Activity;)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->setupHeaderSearch(Landroid/app/Activity;)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LightButton;->apply(Landroid/app/Activity;)V
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupLibraryLocalCloudToggle(Landroid/app/Activity;)V

    :done
    return-void
.end method

# Per page header changes for the menu sub pages (new back icon) and the WLAN page.
.method private static applyPageIcons(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :done

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0

    # All menu sub pages (menu package and Illumination pages) get the new back icon.
    const-string v1, "de.telekom.epub.ui.activities.menu"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :check_light

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->replaceBack(Landroid/app/Activity;)V
    goto :after_menu

    :check_light
    const-string v1, "de.telekom.epub.ui.lightSettings"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :after_menu

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->replaceBack(Landroid/app/Activity;)V

    :after_menu
    const-string v1, "de.telekom.epub.ui.activities.menu.settings.SettingsWifiActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :done

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->wifiHeader(Landroid/app/Activity;)V

    :done
    return-void
.end method

# Same picture on the page header back button (application_main_menu_slimtop_button_back).
.method private static replaceBack(Landroid/app/Activity;)V
    .locals 8

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "application_main_menu_slimtop_button_back"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done

    # run once per page
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v3
    const-string v4, "tolino_back"
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :go
    return-void

    :go
    invoke-virtual {v2, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const-string v3, "ic_notes_back"
    const-string v4, "drawable"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v4
    instance-of v5, v4, Landroid/view/ViewGroup;
    if-eqz v5, :done
    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v5

    new-instance v6, Landroid/widget/ImageView;
    invoke-direct {v6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->setImageResource(I)V
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual {v6, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    # padding 8dp (keep the stock back icon size)
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->density:F
    const/high16 v7, 0x41000000    # 8.0f
    mul-float/2addr v3, v7
    invoke-static {v3}, Ljava/lang/Math;->round(F)I
    move-result v3
    invoke-virtual {v6, v3, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    # the picture clicks the stock back button
    new-instance v7, Lde/telekom/epub/ui/activities/ChromePage$BackClick;
    invoke-direct {v7, v2}, Lde/telekom/epub/ui/activities/ChromePage$BackClick;-><init>(Landroid/view/View;)V
    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    invoke-virtual {v4, v6, v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    const/16 v7, 0x8
    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method

# WLAN page header: the refresh text goes away, the icon button stays with the new
# refresh picture.
.method private static wifiHeader(Landroid/app/Activity;)V
    .locals 5

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "application_main_menu_slimtop_right_text_area"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :icon

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :icon

    const/16 v3, 0x8
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :icon
    const-string v2, "settings_scan_button"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done

    const-string v3, "ic_refresh"
    const-string v4, "drawable"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    instance-of v4, v2, Landroid/widget/ImageView;
    if-eqz v4, :done
    check-cast v2, Landroid/widget/ImageView;
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    # padding 8.0dp, same as the app header icons
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->density:F
    const/high16 v4, 0x41000000    # 8.0f
    mul-float/2addr v3, v4
    invoke-static {v3}, Ljava/lang/Math;->round(F)I
    move-result v3
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method

# The stock pages that keep the launcher header and the bottom nav.
# True for the menu package (settings, my account, information) and for the
# library pages behind the Library tab.
.method public static isSubPage(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0
    if-eqz p0, :done

    # The stock MenuActivity is redirected to the launcher Menu page; never wrap it.
    const-string v1, "de.telekom.epub.ui.activities.menu.MenuActivity"
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :done

    const-string v1, "de.telekom.epub.ui.activities.menu"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :true

    # Settings > Illumination
    const-string v1, "de.telekom.epub.ui.lightSettings"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :true

    const-string v1, "de.telekom.epub.ui.activities.ContentActivity"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true

    const-string v1, "de.telekom.epub.ui.activities.AuthorsActivity"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true

    const-string v1, "de.telekom.epub.ui.activities.CollectionsOverviewActivity"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true

    const-string v1, "de.telekom.epub.ui.activities.AuthorContentActivity"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true

    const-string v1, "de.telekom.epub.ui.activities.CollectionContentActivity"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true

    const-string v1, "de.telekom.epub.ui.activities.ArchiveActivity"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true

    const-string v1, "de.telekom.epub.ui.activities.SearchActivity"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :true

    goto :done

    :true
    const/4 v0, 0x1

    :done
    return v0
.end method

# True for the menu pages (settings, my account, information and their sub
# pages). They show the launcher header but no bottom navigation bar.
.method public static isMenuPage(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0
    if-eqz p0, :done

    const-string v1, "de.telekom.epub.ui.activities.menu"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :light

    const/4 v0, 0x1
    return v0

    :light
    const-string v1, "de.telekom.epub.ui.lightSettings"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :maybe_search

    const/4 v0, 0x1
    goto :done

    :maybe_search
    const-string v1, "de.telekom.epub.ui.activities.SearchActivity"
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :done

    const/4 v0, 0x1

    :done
    return v0
.end method

# Library pages keep the stock view/sort and overflow menu actions, but show them
# as icons in the launcher app header (right of its search button).
# Menu pages and Search keep only the plain app header.
.method private static applyLibraryHeaderActions(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :done

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0

    const-string v1, "de.telekom.epub.ui.activities.ContentActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :library_ok

    const-string v1, "de.telekom.epub.ui.activities.AuthorsActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :library_ok

    const-string v1, "de.telekom.epub.ui.activities.CollectionsOverviewActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :library_ok

    const-string v1, "de.telekom.epub.ui.activities.AuthorContentActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :library_ok

    const-string v1, "de.telekom.epub.ui.activities.CollectionContentActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :library_ok

    const-string v1, "de.telekom.epub.ui.activities.ArchiveActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :done

    :library_ok
    # Wire the app-header icons before the stock header row is removed.
    const-string v0, "home_activity_main_menu_button_view"
    const-string v1, "application_main_menu_button_view_mode_and_sort"
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/activities/ChromePage;->wireHeaderAction(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->wireMenuAction(Landroid/app/Activity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->removeLibraryHeaderRow(Landroid/app/Activity;)V

    :done
    return-void
.end method

# Library and menu pages: the header search icon opens SearchActivity.
# Search page: swap it for a close icon and hide the stock back arrow.
.method private static setupHeaderSearch(Landroid/app/Activity;)V
    .locals 8

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "home_activity_main_menu_button_search"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done

    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "de.telekom.epub.ui.activities.SearchActivity"
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :not_search

    # Search page: close icon and no stock back arrow.
    const-string v3, "head_search_close"
    const-string v4, "drawable"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :no_close_icon

    instance-of v4, v2, Landroid/widget/ImageView;
    if-eqz v4, :no_close_icon
    check-cast v2, Landroid/widget/ImageView;
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    :no_close_icon
    new-instance v3, Lde/telekom/epub/ui/activities/ChromePage$CloseClick;
    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/ChromePage$CloseClick;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v4, "search_activity_main_menu_button_cancel"
    const-string v5, "id"
    invoke-virtual {v0, v4, v5, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :done
    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :done
    const/16 v5, 0x8
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V
    goto :done

    :not_search
    new-instance v3, Lde/telekom/epub/ui/activities/ChromePage$SearchClick;
    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/ChromePage$SearchClick;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :done
    return-void
.end method

# Show the launcher menu icon and open the stock overflow menu from it.
.method private static wireMenuAction(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "home_activity_main_menu_button_menu"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done

    const/4 v0, 0x0
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V
    const/4 v1, 0x1
    invoke-virtual {v2, v1}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v2, v1}, Landroid/view/View;->setFocusable(Z)V
    new-instance v0, Lde/telekom/epub/ui/activities/ChromePage$MenuClick;
    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ChromePage$MenuClick;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :done
    return-void
.end method

# My books pages: remove the stock library header row from the view tree
# completely (not just hide it) and keep the tabs below it.
.method private static removeLibraryHeaderRow(Landroid/app/Activity;)V
    .locals 6

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"

    # Only pages with the tab bar have this header row.
    const-string v3, "content_main_menu_tab_layout"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-nez v3, :tab_ok
    return-void

    :tab_ok
    const-string v3, "application_head_menu_button_back"
    invoke-virtual {v0, v3, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-nez v3, :back_ok
    return-void

    :back_ok
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-nez v3, :has_back
    return-void

    :has_back
    # The parent of the back button is the whole library header row.
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v4
    instance-of v5, v4, Landroid/view/ViewGroup;
    if-nez v5, :row_ok
    return-void

    :row_ok
    check-cast v4, Landroid/view/ViewGroup;

    # Remove that row from its own parent (the header container).
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;
    move-result-object v5
    instance-of v3, v5, Landroid/view/ViewGroup;
    if-nez v3, :parent_ok
    return-void

    :parent_ok
    check-cast v5, Landroid/view/ViewGroup;
    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :done
    return-void
.end method

.method private static wireHeaderAction(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :no_new
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :no_new

    invoke-virtual {v0, p2, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :no_old
    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :no_old

    # Hide the stock button in the library header (keep its id and listener).
    const/16 v6, 0x8
    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    if-eqz v5, :lp_done
    const/4 v6, 0x0
    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->width:I
    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :lp_done
    # Show the app-header icon and forward its click to the stock button.
    const/4 v6, 0x0
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V
    const/4 v6, 0x1
    invoke-virtual {v3, v6}, Landroid/view/View;->setClickable(Z)V
    invoke-virtual {v3, v6}, Landroid/view/View;->setFocusable(Z)V
    new-instance v5, Lde/telekom/epub/ui/activities/ChromePage$BackClick;
    invoke-direct {v5, v4}, Lde/telekom/epub/ui/activities/ChromePage$BackClick;-><init>(Landroid/view/View;)V
    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :done

    :no_old
    const/16 v6, 0x8
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V
    goto :done

    :no_new
    :done
    return-void
.end method

.method public static setPendingPage(I)V
    .locals 0
    sput p0, Lde/telekom/epub/ui/activities/ChromePage;->pendingPage:I
    return-void
.end method

# The stock MenuActivity calls this. It replaces the stock menu page with the
# in-launcher Menu page (page 4) in HomeActivity.
.method public static openMenuPage(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :done

    const/4 v0, 0x4
    invoke-static {v0}, Lde/telekom/epub/ui/activities/ChromePage;->setPendingPage(I)V

    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V
    const-string v2, "de.telekom.epub.ui.activities.HomeActivity"
    invoke-virtual {v1, p0, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1

    # FLAG_ACTIVITY_CLEAR_TOP | FLAG_ACTIVITY_SINGLE_TOP
    const v2, 0x24000000
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :done
    return-void
.end method

# Called from HomeActivity.onResume (CustomLauncherHelper.setupAppBar).
.method public static applyPendingPage(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :done

    sget v0, Lde/telekom/epub/ui/activities/ChromePage;->pendingPage:I
    const/4 v1, -0x1
    if-eq v0, v1, :done

    const/4 v1, -0x1
    sput v1, Lde/telekom/epub/ui/activities/ChromePage;->pendingPage:I

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showPage(Landroid/app/Activity;I)V

    :done
    return-void
.end method

# Opens the main Library page directly, clearing any sub pages above it.
.method private static openLibraryRoot(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :done

    new-instance v0, Landroid/content/Intent;
    const-class v1, Lde/telekom/epub/ui/activities/ContentActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "de.telekom.epub.intent.EXTRA_IS_LIBRARY_EMPTY"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    const v1, 0x24000000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch
    goto :done

    :catch
    move-exception v0
    const-string v1, "TOLINO_CRASH"
    const-string v2, "ChromePage.library"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method

# Called first by CustomLauncherHelper.showPage(). Returns true when the caller
# is a menu sub page and the page switch was handed to HomeActivity instead.
.method public static routeFromSubPage(Landroid/app/Activity;I)Z
    .locals 4

    const/4 v0, 0x0
    if-eqz p0, :done

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1

    # Library tab: open the library directly, never bounce through Home first.
    const/4 v2, 0x3
    if-ne p1, v2, :not_same_library

    # Already on the main library page: stay there.
    const-string v2, "de.telekom.epub.ui.activities.ContentActivity"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :open_library
    goto :handled

    :open_library
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->openLibraryRoot(Landroid/app/Activity;)V
    goto :handled

    :not_same_library
    invoke-static {v1}, Lde/telekom/epub/ui/activities/ChromePage;->isSubPage(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :done

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ChromePage;->setPendingPage(I)V

    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V
    const-string v2, "de.telekom.epub.ui.activities.HomeActivity"
    invoke-virtual {v1, p0, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1

    # FLAG_ACTIVITY_CLEAR_TOP | FLAG_ACTIVITY_SINGLE_TOP: drop the sub pages
    # above the launcher, then resume it.
    const v2, 0x24000000
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v1

    :try_start
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch

    goto :handled

    :catch
    move-exception v1
    const-string v2, "TOLINO_CRASH"
    const-string v3, "ChromePage.route"
    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :handled
    const/4 v0, 0x1

    :done
    return v0
.end method
