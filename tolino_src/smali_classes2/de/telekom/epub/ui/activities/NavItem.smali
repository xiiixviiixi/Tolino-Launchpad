.class public final Lde/telekom/epub/ui/activities/NavItem;
.super Landroid/widget/LinearLayout;
.source "NavItem.java"
.implements Landroid/view/View$OnClickListener;

# Kept for the (currently dormant) setupBottomNavFull wiring; routing uses the
# view context instead, so a missing host activity can never break navigation.
.field private static hostActivity:Landroid/app/Activity;

# Active tab, so every bar can swap its icon.
.field private static activePage:I

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    invoke-virtual {p0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NavItem;->applyIcon()V
    return-void
.end method

.method protected onFinishInflate()V
    .locals 0

    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NavItem;->applyIcon()V
    return-void
.end method

.method public static setHostActivity(Landroid/app/Activity;)V
    .locals 0
    sput-object p0, Lde/telekom/epub/ui/activities/NavItem;->hostActivity:Landroid/app/Activity;
    return-void
.end method

.method public static getActivePage()I
    .locals 1
    sget v0, Lde/telekom/epub/ui/activities/NavItem;->activePage:I
    return v0
.end method

# page: 0 Home, 1 Notes, 2 Apps, 3 Library, anything else = no active icon.
.method public static setActivePage(I)V
    .locals 6

    sput p0, Lde/telekom/epub/ui/activities/NavItem;->activePage:I

    sget-object v0, Lde/telekom/epub/ui/activities/NavItem;->hostActivity:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "home_activity_bottom_nav"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {v0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :done

    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    const/4 v2, 0x0

    :loop
    if-ge v2, v1, :done
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    instance-of v4, v3, Lde/telekom/epub/ui/activities/NavItem;
    if-eqz v4, :next
    check-cast v3, Lde/telekom/epub/ui/activities/NavItem;
    invoke-direct {v3}, Lde/telekom/epub/ui/activities/NavItem;->applyIcon()V
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop

    :done
    return-void
.end method

.method private applyIcon()V
    .locals 8

    invoke-virtual {p0}, Landroid/view/View;->getId()I
    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2

    const-string v3, "nav_bookshelf"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-ne v0, v3, :check_notes
    const/4 v5, 0x0
    const-string v6, "nav_home"
    const-string v7, "nav_home_active"
    goto :have_icon

    :check_notes
    const-string v3, "nav_notes"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-ne v0, v3, :check_apps
    const/4 v5, 0x1
    const-string v6, "nav_notes"
    const-string v7, "nav_notes_active"
    goto :have_icon

    :check_apps
    const-string v3, "nav_apps"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-ne v0, v3, :check_library
    const/4 v5, 0x2
    const-string v6, "nav_apps"
    const-string v7, "nav_apps_active"
    goto :have_icon

    :check_library
    const-string v3, "nav_library"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-ne v0, v3, :done
    const/4 v5, 0x3
    const-string v6, "nav_library"
    const-string v7, "nav_library_active"

    :have_icon
    sget v0, Lde/telekom/epub/ui/activities/NavItem;->activePage:I
    if-ne v0, v5, :use_normal
    move-object v6, v7

    :use_normal
    const-string v3, "drawable"
    invoke-virtual {v1, v6, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :done

    const/4 v3, 0x0
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :done
    instance-of v4, v3, Landroid/widget/ImageView;
    if-eqz v4, :done
    check-cast v3, Landroid/widget/ImageView;
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :done
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6

    invoke-virtual {p0}, Landroid/view/View;->getId()I
    move-result v1

    # Resolve the nav ids by name; the numeric values shift on rebuild.
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3

    const/4 v0, -0x1

    const-string v4, "nav_bookshelf"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-ne v1, v4, :b1
    const/4 v0, 0x0
    goto :route

    :b1
    const-string v4, "nav_notes"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-ne v1, v4, :b2
    const/4 v0, 0x1
    goto :route

    :b2
    const-string v4, "nav_apps"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-ne v1, v4, :b3
    const/4 v0, 0x2
    goto :route

    :b3
    const-string v4, "nav_library"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-ne v1, v4, :b4
    const/4 v0, 0x3
    goto :route

    :b4
    const-string v4, "nav_menu"
    const-string v5, "id"
    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-ne v1, v4, :route
    const/4 v0, 0x4

    :route
    if-ltz v0, :done

    invoke-static {v0}, Lde/telekom/epub/ui/activities/NavItem;->setActivePage(I)V

    const-string v4, "TOLINO_NAV"
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    instance-of v2, v1, Landroid/app/Activity;
    if-eqz v2, :done
    check-cast v1, Landroid/app/Activity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showPage(Landroid/app/Activity;I)V

    :done
    return-void
.end method
