.class public final Lde/telekom/epub/ui/activities/FilesHeader;
.super Ljava/lang/Object;
.source "FilesHeader.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method private static dp(Landroid/app/Activity;F)I
    .registers 2

    .line 78
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 73
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 74
    if-nez p1, :cond_12

    const/4 p0, 0x0

    goto :goto_16

    :cond_12
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_16
    return-object p0
.end method

.method public static hide(Landroid/app/Activity;)V
    .registers 14

    .line 44
    if-nez p0, :cond_3

    return-void

    .line 46
    :cond_3
    const-string v0, "home_activity_notes_back"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 47
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_1a

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    .line 48
    :goto_1b
    const-string v2, "home_activity_main_menu_button_search_layout"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 49
    const-string v3, "files_select"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 50
    const-string v4, "files_view"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 51
    const-string v5, "files_action_cancel"

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 52
    const-string v6, "files_action_copy"

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 53
    const-string v7, "files_action_move"

    invoke-static {p0, v7}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 54
    const-string v8, "files_action_delete"

    invoke-static {p0, v8}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 55
    const-string v9, "files_paste_here"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 57
    const/16 v10, 0x8

    if-eqz v0, :cond_52

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 58
    :cond_52
    if-eqz v1, :cond_69

    .line 59
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/FilesHeader;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    .line 60
    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v12

    .line 59
    invoke-virtual {v1, p0, v0, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 62
    :cond_69
    if-eqz v2, :cond_6f

    const/4 p0, 0x0

    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    .line 63
    :cond_6f
    if-eqz v3, :cond_74

    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    .line 64
    :cond_74
    if-eqz v4, :cond_79

    invoke-virtual {v4, v10}, Landroid/view/View;->setVisibility(I)V

    .line 65
    :cond_79
    if-eqz v5, :cond_7e

    invoke-virtual {v5, v10}, Landroid/view/View;->setVisibility(I)V

    .line 66
    :cond_7e
    if-eqz v6, :cond_83

    invoke-virtual {v6, v10}, Landroid/view/View;->setVisibility(I)V

    .line 67
    :cond_83
    if-eqz v7, :cond_88

    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    .line 68
    :cond_88
    if-eqz v8, :cond_8d

    invoke-virtual {v8, v10}, Landroid/view/View;->setVisibility(I)V

    .line 69
    :cond_8d
    if-eqz v9, :cond_92

    invoke-virtual {v9, v10}, Landroid/view/View;->setVisibility(I)V

    .line 70
    :cond_92
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .registers 14

    .line 15
    if-nez p0, :cond_3

    return-void

    .line 17
    :cond_3
    const-string v0, "home_activity_notes_back"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 18
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_1a

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    .line 19
    :goto_1b
    const-string v2, "home_activity_main_menu_button_search_layout"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 20
    const-string v3, "files_select"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 21
    const-string v4, "files_view"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 22
    const-string v5, "files_action_cancel"

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 23
    const-string v6, "files_action_copy"

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 24
    const-string v7, "files_action_move"

    invoke-static {p0, v7}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 25
    const-string v8, "files_action_delete"

    invoke-static {p0, v8}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 26
    const-string v9, "files_paste_here"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 28
    const/4 v10, 0x0

    if-eqz v0, :cond_51

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 29
    :cond_51
    if-eqz v1, :cond_68

    .line 30
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/FilesHeader;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    .line 31
    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v12

    .line 30
    invoke-virtual {v1, p0, v0, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 33
    :cond_68
    const/16 p0, 0x8

    if-eqz v2, :cond_6f

    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    .line 34
    :cond_6f
    if-eqz v3, :cond_74

    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    .line 35
    :cond_74
    if-eqz v4, :cond_79

    invoke-virtual {v4, v10}, Landroid/view/View;->setVisibility(I)V

    .line 36
    :cond_79
    if-eqz v5, :cond_7e

    invoke-virtual {v5, p0}, Landroid/view/View;->setVisibility(I)V

    .line 37
    :cond_7e
    if-eqz v6, :cond_83

    invoke-virtual {v6, p0}, Landroid/view/View;->setVisibility(I)V

    .line 38
    :cond_83
    if-eqz v7, :cond_88

    invoke-virtual {v7, p0}, Landroid/view/View;->setVisibility(I)V

    .line 39
    :cond_88
    if-eqz v8, :cond_8d

    invoke-virtual {v8, p0}, Landroid/view/View;->setVisibility(I)V

    .line 40
    :cond_8d
    if-eqz v9, :cond_92

    invoke-virtual {v9, p0}, Landroid/view/View;->setVisibility(I)V

    .line 41
    :cond_92
    return-void
.end method
