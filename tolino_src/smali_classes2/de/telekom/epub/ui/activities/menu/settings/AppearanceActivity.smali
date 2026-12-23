.class public Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "AppearanceActivity.java"


# instance fields
.field private descs:[Ljava/lang/String;

.field private list:Landroid/widget/LinearLayout;

.field private names:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;)V
    .registers 1

    .line 18
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->build()V

    return-void
.end method

.method private build()V
    .registers 24

    .line 70
    move-object/from16 v0, p0

    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->list:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_150

    iget-object v2, v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->names:[Ljava/lang/String;

    if-nez v2, :cond_c

    goto/16 :goto_150

    .line 71
    :cond_c
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 72
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/activities/HomeLayouts;->mode(Landroid/content/Context;)I

    move-result v1

    .line 73
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "layout"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "appearance_row"

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 74
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "appearance_mark"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "id"

    invoke-virtual {v3, v4, v7, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 75
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v6, "appearance_preview"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 76
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const-string v8, "appearance_name"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v8, v7, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 77
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const-string v9, "appearance_desc"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v7, v10}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 78
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const-string v10, "appearance_check"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v7, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    .line 79
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const-string v11, "appearance_divider"

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v11, v7, v12}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 80
    if-nez v2, :cond_7c

    return-void

    .line 81
    :cond_7c
    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_7e
    iget-object v13, v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->names:[Ljava/lang/String;

    array-length v13, v13

    if-ge v12, v13, :cond_14f

    .line 82
    nop

    .line 83
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v13

    iget-object v14, v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v2, v14, v11}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v13

    .line 84
    if-ne v12, v1, :cond_92

    const/4 v15, 0x1

    goto :goto_93

    :cond_92
    const/4 v15, 0x0

    .line 85
    :goto_93
    nop

    .line 86
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v5, v7, v14}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 87
    if-eqz v11, :cond_a9

    .line 88
    invoke-virtual {v13, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .line 89
    if-eqz v11, :cond_a9

    goto :goto_aa

    .line 91
    :cond_a9
    move-object v11, v13

    :goto_aa
    invoke-virtual {v13, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    .line 92
    invoke-virtual {v13, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v16

    move/from16 v17, v1

    move-object/from16 v1, v16

    check-cast v1, Lde/telekom/epub/ui/activities/LayoutPreview;

    .line 93
    invoke-virtual {v13, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v16

    move/from16 v18, v2

    move-object/from16 v2, v16

    check-cast v2, Landroid/widget/TextView;

    .line 94
    invoke-virtual {v13, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v16

    move/from16 v19, v3

    move-object/from16 v3, v16

    check-cast v3, Landroid/widget/TextView;

    .line 95
    invoke-virtual {v13, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v16

    move/from16 v20, v4

    move-object/from16 v4, v16

    check-cast v4, Landroid/widget/ImageView;

    .line 96
    move-object/from16 v16, v5

    invoke-virtual {v13, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 97
    const/16 v21, 0x4

    if-eqz v14, :cond_eb

    move/from16 v22, v6

    if-eqz v15, :cond_e6

    const/4 v6, 0x0

    goto :goto_e7

    :cond_e6
    const/4 v6, 0x4

    :goto_e7
    invoke-virtual {v14, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_ed

    :cond_eb
    move/from16 v22, v6

    .line 98
    :goto_ed
    if-eqz v1, :cond_f2

    invoke-virtual {v1, v12}, Lde/telekom/epub/ui/activities/LayoutPreview;->setMode(I)V

    .line 99
    :cond_f2
    if-eqz v2, :cond_ff

    .line 100
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->names:[Ljava/lang/String;

    aget-object v1, v1, v12

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    const/4 v1, 0x0

    invoke-virtual {v2, v1, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 103
    :cond_ff
    if-eqz v3, :cond_110

    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->descs:[Ljava/lang/String;

    if-eqz v1, :cond_10b

    array-length v2, v1

    if-ge v12, v2, :cond_10b

    aget-object v1, v1, v12

    goto :goto_10d

    :cond_10b
    const-string v1, ""

    :goto_10d
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    :cond_110
    if-eqz v4, :cond_11a

    if-eqz v15, :cond_116

    const/4 v1, 0x0

    goto :goto_117

    :cond_116
    const/4 v1, 0x4

    :goto_117
    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 105
    :cond_11a
    if-eqz v5, :cond_12a

    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->names:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne v12, v1, :cond_126

    const/16 v1, 0x8

    goto :goto_127

    :cond_126
    const/4 v1, 0x0

    :goto_127
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    .line 106
    :cond_12a
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->list:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$2;

    invoke-direct {v1, v0, v12}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;I)V

    invoke-virtual {v11, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v5, v16

    move/from16 v1, v17

    move/from16 v2, v18

    move/from16 v3, v19

    move/from16 v4, v20

    move/from16 v6, v22

    const/4 v11, 0x0

    goto/16 :goto_7e

    .line 115
    :cond_14f
    return-void

    .line 70
    :cond_150
    :goto_150
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .registers 5

    .line 25
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "appearance_root"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 39
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "layout"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appearance_activity"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 41
    if-nez p1, :cond_19

    .line 42
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->finish()V

    .line 43
    return-void

    .line 45
    :cond_19
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->setContentView(I)V

    .line 47
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "application_main_menu_slimtop_area_lable"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p1, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 48
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 49
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "appearance_title"

    invoke-virtual {v0, v4, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 50
    if-eqz p1, :cond_4d

    if-eqz v0, :cond_4d

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    :cond_4d
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "application_main_menu_slimtop_button_back"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 53
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 54
    if-eqz p1, :cond_69

    .line 55
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    :cond_69
    nop

    .line 61
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "appearance_list"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 60
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->list:Landroid/widget/LinearLayout;

    .line 62
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "home_layout_names"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "array"

    invoke-virtual {p1, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 63
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "home_layout_descs"

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 64
    if-eqz p1, :cond_aa

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->names:[Ljava/lang/String;

    .line 65
    :cond_aa
    if-eqz v0, :cond_b6

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->descs:[Ljava/lang/String;

    .line 66
    :cond_b6
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->build()V

    .line 67
    return-void
.end method

.method protected onProgressDialogCancel()V
    .registers 1

    .line 29
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .registers 1

    .line 32
    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .registers 1

    .line 35
    return-void
.end method
