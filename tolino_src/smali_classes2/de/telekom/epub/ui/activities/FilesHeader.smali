.class public final Lde/telekom/epub/ui/activities/FilesHeader;
.super Ljava/lang/Object;
.source "FilesHeader.java"


# static fields
.field private static final ID_CACHE:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/FilesHeader;->ID_CACHE:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method private static dp(Landroid/app/Activity;F)I
    .registers 2

    .line 93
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
    .registers 6

    .line 77
    sget-object v0, Lde/telekom/epub/ui/activities/FilesHeader;->ID_CACHE:Ljava/util/HashMap;

    monitor-enter v0

    .line 78
    :try_start_3
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 79
    if-nez v1, :cond_d

    const/4 v1, 0x0

    goto :goto_11

    :cond_d
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 80
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_3a

    .line 81
    if-nez v1, :cond_31

    .line 82
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 83
    if-eqz v1, :cond_31

    .line 84
    monitor-enter v0

    .line 85
    :try_start_25
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    monitor-exit v0

    goto :goto_31

    :catchall_2e
    move-exception p0

    monitor-exit v0
    :try_end_30
    .catchall {:try_start_25 .. :try_end_30} :catchall_2e

    throw p0

    .line 89
    :cond_31
    :goto_31
    if-nez v1, :cond_35

    const/4 p0, 0x0

    goto :goto_39

    :cond_35
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_39
    return-object p0

    .line 80
    :catchall_3a
    move-exception p0

    :try_start_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    throw p0
.end method

.method public static hide(Landroid/app/Activity;)V
    .registers 14

    .line 47
    if-nez p0, :cond_3

    return-void

    .line 49
    :cond_3
    const-string v0, "home_activity_notes_back"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 50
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

    .line 51
    :goto_1b
    const-string v2, "home_activity_main_menu_button_search_layout"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 52
    const-string v3, "files_select"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 53
    const-string v4, "files_view"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 54
    const-string v5, "files_action_cancel"

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 55
    const-string v6, "files_action_copy"

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 56
    const-string v7, "files_action_move"

    invoke-static {p0, v7}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 57
    const-string v8, "files_action_delete"

    invoke-static {p0, v8}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 58
    const-string v9, "files_paste_here"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 60
    const/16 v10, 0x8

    if-eqz v0, :cond_52

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 61
    :cond_52
    if-eqz v1, :cond_69

    .line 62
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/FilesHeader;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    .line 63
    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v12

    .line 62
    invoke-virtual {v1, p0, v0, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 65
    :cond_69
    if-eqz v2, :cond_6f

    const/4 p0, 0x0

    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    .line 66
    :cond_6f
    if-eqz v3, :cond_74

    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    .line 67
    :cond_74
    if-eqz v4, :cond_79

    invoke-virtual {v4, v10}, Landroid/view/View;->setVisibility(I)V

    .line 68
    :cond_79
    if-eqz v5, :cond_7e

    invoke-virtual {v5, v10}, Landroid/view/View;->setVisibility(I)V

    .line 69
    :cond_7e
    if-eqz v6, :cond_83

    invoke-virtual {v6, v10}, Landroid/view/View;->setVisibility(I)V

    .line 70
    :cond_83
    if-eqz v7, :cond_88

    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    .line 71
    :cond_88
    if-eqz v8, :cond_8d

    invoke-virtual {v8, v10}, Landroid/view/View;->setVisibility(I)V

    .line 72
    :cond_8d
    if-eqz v9, :cond_92

    invoke-virtual {v9, v10}, Landroid/view/View;->setVisibility(I)V

    .line 73
    :cond_92
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .registers 14

    .line 18
    if-nez p0, :cond_3

    return-void

    .line 20
    :cond_3
    const-string v0, "home_activity_notes_back"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 21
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

    .line 22
    :goto_1b
    const-string v2, "home_activity_main_menu_button_search_layout"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 23
    const-string v3, "files_select"

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 24
    const-string v4, "files_view"

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 25
    const-string v5, "files_action_cancel"

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 26
    const-string v6, "files_action_copy"

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 27
    const-string v7, "files_action_move"

    invoke-static {p0, v7}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 28
    const-string v8, "files_action_delete"

    invoke-static {p0, v8}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 29
    const-string v9, "files_paste_here"

    invoke-static {p0, v9}, Lde/telekom/epub/ui/activities/FilesHeader;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 31
    const/4 v10, 0x0

    if-eqz v0, :cond_51

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 32
    :cond_51
    if-eqz v1, :cond_68

    .line 33
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/FilesHeader;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    .line 34
    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v12

    .line 33
    invoke-virtual {v1, p0, v0, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 36
    :cond_68
    const/16 p0, 0x8

    if-eqz v2, :cond_6f

    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    .line 37
    :cond_6f
    if-eqz v3, :cond_74

    invoke-virtual {v3, v10}, Landroid/view/View;->setVisibility(I)V

    .line 38
    :cond_74
    if-eqz v4, :cond_79

    invoke-virtual {v4, v10}, Landroid/view/View;->setVisibility(I)V

    .line 39
    :cond_79
    if-eqz v5, :cond_7e

    invoke-virtual {v5, p0}, Landroid/view/View;->setVisibility(I)V

    .line 40
    :cond_7e
    if-eqz v6, :cond_83

    invoke-virtual {v6, p0}, Landroid/view/View;->setVisibility(I)V

    .line 41
    :cond_83
    if-eqz v7, :cond_88

    invoke-virtual {v7, p0}, Landroid/view/View;->setVisibility(I)V

    .line 42
    :cond_88
    if-eqz v8, :cond_8d

    invoke-virtual {v8, p0}, Landroid/view/View;->setVisibility(I)V

    .line 43
    :cond_8d
    if-eqz v9, :cond_92

    invoke-virtual {v9, p0}, Landroid/view/View;->setVisibility(I)V

    .line 44
    :cond_92
    return-void
.end method
