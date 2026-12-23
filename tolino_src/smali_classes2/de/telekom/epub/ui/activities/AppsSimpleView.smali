.class public final Lde/telekom/epub/ui/activities/AppsSimpleView;
.super Ljava/lang/Object;
.source "AppsSimpleView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;,
        Lde/telekom/epub/ui/activities/AppsSimpleView$Click;
    }
.end annotation


# static fields
.field private static final COLUMNS:I = 0x4

.field private static final PAGE_FILES:I = 0x5

.field private static final SECTION_APPS:Ljava/lang/String; = "Apps"

.field private static final SECTION_GAMES:Ljava/lang/String; = "Games"

.field private static final SECTION_READING:Ljava/lang/String; = "Reading"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    return-void
.end method

.method private static addBuiltIn(Landroid/content/Context;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 260
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 261
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 262
    invoke-static {p0, p5}, Lde/telekom/epub/ui/activities/AppsSimpleView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 263
    new-instance p4, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    invoke-direct {p4, p2, p3, p0, v0}, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    return-void
.end method

.method public static build(Landroid/content/Context;)Landroid/view/View;
    .registers 17

    .line 86
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 87
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 88
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 90
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 92
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 93
    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v0, v5}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 94
    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v0, v7}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v5}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v6, v7, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 95
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v2, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 99
    invoke-static {v0, v5}, Lde/telekom/epub/ui/activities/AppsSimpleView;->collectApps(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 101
    const-string v7, "Reading"

    const-string v8, "Games"

    const-string v9, "Apps"

    filled-new-array {v9, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    .line 102
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_4a
    const/4 v10, 0x3

    if-ge v9, v10, :cond_145

    .line 103
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 104
    const/4 v12, 0x0

    :goto_53
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v12, v13, :cond_75

    .line 105
    aget-object v13, v7, v9

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    iget-object v14, v14, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->section:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_72

    .line 106
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    :cond_72
    add-int/lit8 v12, v12, 0x1

    goto :goto_53

    .line 109
    :cond_75
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_7e

    const/4 v15, 0x1

    goto/16 :goto_140

    .line 111
    :cond_7e
    const/4 v12, 0x1

    :goto_7f
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v12, v13, :cond_b7

    .line 112
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    .line 113
    add-int/lit8 v14, v12, -0x1

    .line 114
    :goto_8d
    if-ltz v14, :cond_ae

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    iget-object v15, v15, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->label:Ljava/lang/String;

    iget-object v3, v13, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->label:Ljava/lang/String;

    invoke-virtual {v15, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_ae

    .line 115
    add-int/lit8 v3, v14, 0x1

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    invoke-virtual {v11, v3, v15}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 116
    add-int/lit8 v14, v14, -0x1

    const/4 v3, 0x1

    goto :goto_8d

    .line 118
    :cond_ae
    add-int/lit8 v14, v14, 0x1

    invoke-virtual {v11, v14, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 111
    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x1

    goto :goto_7f

    .line 121
    :cond_b7
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 122
    aget-object v12, v7, v9

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    const/high16 v12, 0x41b00000    # 22.0f

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 124
    const/high16 v12, -0x1000000

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 125
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 126
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 128
    const/high16 v12, 0x41c00000    # 24.0f

    invoke-static {v0, v12}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 129
    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v0, v12}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 130
    invoke-virtual {v4, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    nop

    .line 133
    const/4 v3, 0x0

    const/4 v10, 0x0

    :goto_e9
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    if-ge v10, v12, :cond_11d

    .line 134
    rem-int/lit8 v12, v10, 0x4

    if-nez v12, :cond_108

    .line 135
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 137
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    :cond_108
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    invoke-static {v0, v12}, Lde/telekom/epub/ui/activities/AppsSimpleView;->buildCell(Landroid/content/Context;Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;)Landroid/view/View;

    move-result-object v12

    .line 142
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v8, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 144
    invoke-virtual {v3, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    add-int/lit8 v10, v10, 0x1

    goto :goto_e9

    .line 146
    :cond_11d
    if-eqz v3, :cond_13f

    .line 147
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x4

    rem-int/2addr v10, v11

    .line 148
    if-eqz v10, :cond_13d

    .line 149
    nop

    :goto_128
    if-ge v10, v11, :cond_13b

    .line 150
    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 151
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, 0x1

    invoke-direct {v14, v8, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    add-int/lit8 v10, v10, 0x1

    goto :goto_128

    :cond_13b
    const/4 v15, 0x1

    goto :goto_140

    .line 148
    :cond_13d
    const/4 v15, 0x1

    goto :goto_140

    .line 146
    :cond_13f
    const/4 v15, 0x1

    .line 102
    :goto_140
    add-int/lit8 v9, v9, 0x1

    const/4 v3, 0x1

    goto/16 :goto_4a

    .line 156
    :cond_145
    return-object v1
.end method

.method private static buildCell(Landroid/content/Context;Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;)Landroid/view/View;
    .registers 10

    .line 160
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 161
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 162
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 163
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 164
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 165
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 166
    new-instance v2, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;

    iget-object v3, p1, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->intent:Landroid/content/Intent;

    iget v5, p1, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->launcherPage:I

    invoke-direct {v2, p0, v3, v5}, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;-><init>(Landroid/content/Context;Landroid/content/Intent;I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 169
    iget-object v3, p1, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 170
    const v3, 0x3f666666    # 0.9f

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 171
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 172
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v5, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "app_icon_tile_bg"

    invoke-virtual {v3, v7, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 173
    if-eqz v3, :cond_61

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 174
    :cond_61
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 175
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 176
    const/high16 v3, 0x42600000    # 56.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 177
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 178
    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 179
    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 182
    iget-object p1, p1, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->label:Ljava/lang/String;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 184
    const/high16 p1, -0x1000000

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 185
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 186
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 187
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 188
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 190
    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/AppsSimpleView;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 191
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    return-object v0
.end method

.method private static collectApps(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;",
            ">;)V"
        }
    .end annotation

    .line 196
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v9, "android.intent.category.LAUNCHER"

    const-string v10, "android.intent.action.MAIN"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    .line 198
    const-string v3, "Apps"

    const-string v4, "Browser"

    const-string v5, "de.telekom.epub.ui.activities.menu.BrowserActivity"

    const-string v6, "ic_app_browser"

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v6}, Lde/telekom/epub/ui/activities/AppsSimpleView;->addBuiltIn(Landroid/content/Context;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    new-instance v0, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    const-string v13, "Apps"

    const-string v14, "Files"

    const-string v1, "ic_app_files"

    invoke-static {v7, v1}, Lde/telekom/epub/ui/activities/AppsSimpleView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v15

    new-instance v16, Landroid/content/Intent;

    invoke-direct/range {v16 .. v16}, Landroid/content/Intent;-><init>()V

    const/16 v17, 0x5

    move-object v12, v0

    invoke-direct/range {v12 .. v17}, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;I)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 202
    const-string v3, "Reading"

    const-string v4, "News"

    const-string v5, "de.telekom.epub.ui.news.NewsFeedActivity"

    const-string v6, "ic_news_launchpad"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lde/telekom/epub/ui/activities/AppsSimpleView;->addBuiltIn(Landroid/content/Context;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    const-string v3, "Apps"

    const-string v4, "Calculator"

    const-string v5, "de.telekom.epub.ui.calc.CalcActivity"

    const-string v6, "ic_calc_launchpad"

    invoke-static/range {v1 .. v6}, Lde/telekom/epub/ui/activities/AppsSimpleView;->addBuiltIn(Landroid/content/Context;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    const-string v3, "Games"

    const-string v4, "Chess"

    const-string v5, "de.telekom.epub.ui.chess.ChessActivity"

    const-string v6, "ic_chess_launchpad"

    invoke-static/range {v1 .. v6}, Lde/telekom/epub/ui/activities/AppsSimpleView;->addBuiltIn(Landroid/content/Context;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    const-string v3, "Games"

    const-string v4, "2048"

    const-string v5, "de.telekom.epub.ui.game2048.Game2048Activity"

    const-string v6, "ic_game2048_launchpad"

    invoke-static/range {v1 .. v6}, Lde/telekom/epub/ui/activities/AppsSimpleView;->addBuiltIn(Landroid/content/Context;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    const-string v3, "Reading"

    const-string v4, "Manga"

    const-string v5, "de.telekom.epub.ui.manga.MangaActivity"

    const-string v6, "ic_app_manga"

    invoke-static/range {v1 .. v6}, Lde/telekom/epub/ui/activities/AppsSimpleView;->addBuiltIn(Landroid/content/Context;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 214
    nop

    .line 216
    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_75
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 217
    invoke-virtual {v0, v9}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 218
    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0
    :try_end_81
    .catchall {:try_start_75 .. :try_end_81} :catchall_82

    .line 220
    goto :goto_84

    .line 219
    :catchall_82
    move-exception v0

    move-object v0, v3

    .line 221
    :goto_84
    if-nez v0, :cond_87

    return-void

    .line 223
    :cond_87
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 224
    nop

    :goto_8d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_149

    .line 225
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 226
    if-nez v5, :cond_9d

    move-object v6, v3

    goto :goto_9f

    :cond_9d
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 227
    :goto_9f
    if-eqz v6, :cond_145

    iget-object v12, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-nez v12, :cond_a7

    goto/16 :goto_145

    .line 228
    :cond_a7
    iget-object v12, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 229
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b1

    goto/16 :goto_145

    .line 230
    :cond_b1
    const-string v13, "de.telekom.epub"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_bb

    goto/16 :goto_145

    .line 231
    :cond_bb
    const-string v13, "tolino.crashreporter"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c5

    goto/16 :goto_145

    .line 232
    :cond_c5
    const-string v13, "com.ntx.msg"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_cf

    goto/16 :goto_145

    .line 233
    :cond_cf
    const-string v13, "ntx.PowerEnhance"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_d9

    goto/16 :goto_145

    .line 234
    :cond_d9
    const-string v13, "git.shin.rakuyomi_bridge.headless"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_e2

    goto :goto_145

    .line 235
    :cond_e2
    invoke-interface {v4, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_e9

    goto :goto_145

    .line 237
    :cond_e9
    invoke-virtual {v5, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v13

    .line 238
    invoke-virtual {v5, v1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 239
    nop

    .line 240
    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    .line 241
    const-string v15, "com.android.settings"

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    const-string v16, "Apps"

    if-eqz v15, :cond_10c

    .line 242
    const-string v14, "ic_app_settings"

    invoke-static {v7, v14}, Lde/telekom/epub/ui/activities/AppsSimpleView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    .line 243
    if-eqz v14, :cond_122

    move-object v5, v14

    goto :goto_122

    .line 244
    :cond_10c
    const-string v15, "koreader"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_122

    .line 245
    const-string v14, "ic_app_koreader"

    invoke-static {v7, v14}, Lde/telekom/epub/ui/activities/AppsSimpleView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    .line 246
    if-eqz v14, :cond_11d

    move-object v5, v14

    .line 247
    :cond_11d
    const-string v16, "Reading"

    move-object/from16 v14, v16

    goto :goto_124

    .line 244
    :cond_122
    :goto_122
    move-object/from16 v14, v16

    .line 250
    :goto_124
    new-instance v15, Landroid/content/Intent;

    invoke-direct {v15, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 251
    invoke-virtual {v15, v9}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 252
    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v15, v12, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 253
    const/high16 v6, 0x10200000

    invoke-virtual {v15, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 254
    new-instance v6, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;

    if-nez v13, :cond_13b

    goto :goto_13f

    :cond_13b
    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_13f
    invoke-direct {v6, v14, v12, v5, v15}, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    :cond_145
    :goto_145
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_8d

    .line 256
    :cond_149
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 276
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 277
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 268
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 269
    if-eqz p1, :cond_19

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p0

    .line 271
    :cond_19
    goto :goto_1b

    .line 270
    :catchall_1a
    move-exception p0

    .line 272
    :goto_1b
    const/4 p0, 0x0

    return-object p0
.end method
