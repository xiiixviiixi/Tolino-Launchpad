.class public final Lde/telekom/epub/ui/activities/AppsCardView;
.super Ljava/lang/Object;
.source "AppsCardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;,
        Lde/telekom/epub/ui/activities/AppsCardView$PagesView;,
        Lde/telekom/epub/ui/activities/AppsCardView$PageState;
    }
.end annotation


# static fields
.field private static final APPS_PER_PAGE:I = 0x8

.field private static final CARD_MIN_HEIGHT_DP:I = 0x82

.field private static final COLUMNS:I = 0x2


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;F)I
    .registers 2

    .line 23
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Landroid/content/Context;Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;)Landroid/view/View;
    .registers 2

    .line 23
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/AppsCardView;->card(Landroid/content/Context;Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;",
            ">;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            "Landroid/content/Intent;",
            ")V"
        }
    .end annotation

    .line 325
    new-instance v0, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;-><init>(Lde/telekom/epub/ui/activities/AppsCardView$1;)V

    .line 326
    const-string v1, ""

    if-nez p1, :cond_b

    move-object p1, v1

    :cond_b
    iput-object p1, v0, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;->label:Ljava/lang/CharSequence;

    .line 327
    if-nez p2, :cond_10

    move-object p2, v1

    :cond_10
    iput-object p2, v0, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;->subtitle:Ljava/lang/String;

    .line 328
    iput-object p3, v0, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;->icon:Landroid/graphics/drawable/Drawable;

    .line 329
    iput-object p4, v0, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;->intent:Landroid/content/Intent;

    .line 330
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 331
    return-void
.end method

.method public static build(Landroid/content/Context;)Landroid/view/View;
    .registers 13

    .line 157
    new-instance v0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;-><init>(Landroid/content/Context;)V

    .line 158
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->setBackgroundColor(I)V

    .line 159
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 160
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p0, v4}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v2, v4}, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->setPadding(IIII)V

    .line 162
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 163
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 164
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 165
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 168
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 169
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 172
    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 173
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v3, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 175
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 178
    const-string v9, "Apps"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    const/high16 v9, 0x41d00000    # 26.0f

    const/4 v10, 0x2

    invoke-virtual {v8, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 180
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 181
    const/high16 v9, -0x1000000

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    invoke-virtual {v8}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v11

    invoke-virtual {v11, v3}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 183
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 189
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 190
    const-string v8, "PAGE 1 / 1"

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v4, v10, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 192
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 193
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 194
    invoke-virtual {v4}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-virtual {v8, v3}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 195
    const/16 v3, 0x11

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 196
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 197
    const-string v3, "app_page_pill"

    const-string v8, "drawable"

    invoke-static {p0, v3, v8}, Lde/telekom/epub/ui/activities/AppsCardView;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 198
    if-eqz v3, :cond_af

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 199
    :cond_af
    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {p0, v8}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v8}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v3, v9, v6, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 200
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setClickable(Z)V

    .line 201
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->addView(Landroid/view/View;)V

    .line 206
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 207
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->addView(Landroid/view/View;)V

    .line 213
    new-instance v1, Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    invoke-direct {v1, p0, v2, v4}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 214
    iget-object v2, v1, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->apps:Ljava/util/ArrayList;

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->collectApps(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 216
    new-instance p0, Lde/telekom/epub/ui/activities/AppsCardView$1;

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/AppsCardView$1;-><init>(Lde/telekom/epub/ui/activities/AppsCardView$PageState;)V

    iput-object p0, v0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->onNext:Ljava/lang/Runnable;

    .line 222
    new-instance p0, Lde/telekom/epub/ui/activities/AppsCardView$2;

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/AppsCardView$2;-><init>(Lde/telekom/epub/ui/activities/AppsCardView$PageState;)V

    iput-object p0, v0, Lde/telekom/epub/ui/activities/AppsCardView$PagesView;->onPrev:Ljava/lang/Runnable;

    .line 228
    new-instance p0, Lde/telekom/epub/ui/activities/AppsCardView$3;

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/AppsCardView$3;-><init>(Lde/telekom/epub/ui/activities/AppsCardView$PageState;)V

    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->showPage()V

    .line 239
    return-object v0
.end method

.method private static card(Landroid/content/Context;Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;)Landroid/view/View;
    .registers 13

    .line 334
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 335
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 336
    const/high16 v2, 0x43020000    # 130.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 337
    const-string v2, "app_card_bg"

    const-string v3, "drawable"

    invoke-static {p0, v2, v3}, Lde/telekom/epub/ui/activities/AppsCardView;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 338
    if-eqz v2, :cond_1f

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 339
    :cond_1f
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 340
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {p0, v7}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 339
    invoke-virtual {v0, v4, v6, v8, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 341
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 342
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 343
    new-instance v4, Lde/telekom/epub/ui/activities/AppsCardView$4;

    invoke-direct {v4, p1}, Lde/telekom/epub/ui/activities/AppsCardView$4;-><init>(Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 353
    iget-object v5, p1, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 354
    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 355
    const-string v5, "app_icon_tile_bg"

    invoke-static {p0, v5, v3}, Lde/telekom/epub/ui/activities/AppsCardView;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 356
    if-eqz v3, :cond_60

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 357
    :cond_60
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 358
    invoke-virtual {v4, v3, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 359
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42400000    # 48.0f

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v5}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 362
    iget-object v4, p1, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;->label:Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    const/high16 v4, 0x41980000    # 19.0f

    const/4 v5, 0x2

    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 364
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 365
    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 366
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 367
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 368
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 369
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 372
    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 373
    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 375
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 376
    iget-object p1, p1, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;->subtitle:Ljava/lang/String;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 377
    invoke-virtual {v2, v5, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 378
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 379
    invoke-virtual {v2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 380
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 381
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 382
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 385
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/AppsCardView;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 386
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 387
    return-object v0
.end method

.method private static collectApps(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;",
            ">;)V"
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 245
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 246
    const-string v2, "de.telekom.epub.ui.activities.menu.BrowserActivity"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 247
    nop

    .line 248
    const-string v2, "ic_app_browser"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 247
    const-string v3, "Browser"

    const-string v4, "Web & Links"

    invoke-static {p1, v3, v4, v2, v1}, Lde/telekom/epub/ui/activities/AppsCardView;->addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    .line 250
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 251
    const-string v2, "de.telekom.epub.ui.news.NewsFeedActivity"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 252
    nop

    .line 253
    const-string v2, "ic_news_launchpad"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 252
    const-string v3, "News"

    const-string v4, "Kagi Daily Feeds"

    invoke-static {p1, v3, v4, v2, v1}, Lde/telekom/epub/ui/activities/AppsCardView;->addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    .line 255
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 256
    const-string v2, "de.telekom.epub.ui.calc.CalcActivity"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 257
    nop

    .line 258
    const-string v2, "ic_calc_launchpad"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 257
    const-string v3, "Calculator"

    const-string v4, "BigDecimal Math"

    invoke-static {p1, v3, v4, v2, v1}, Lde/telekom/epub/ui/activities/AppsCardView;->addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    .line 260
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 261
    const-string v2, "de.telekom.epub.ui.chess.ChessActivity"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 262
    nop

    .line 263
    const-string v2, "ic_chess_launchpad"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 262
    const-string v3, "Chess"

    const-string v4, "Offline E-Ink Chess"

    invoke-static {p1, v3, v4, v2, v1}, Lde/telekom/epub/ui/activities/AppsCardView;->addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    .line 265
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 266
    const-string v2, "de.telekom.epub.ui.game2048.Game2048Activity"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 267
    nop

    .line 268
    const-string v2, "ic_game2048_launchpad"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 267
    const-string v3, "2048"

    const-string v4, "Offline E-Ink Puzzle"

    invoke-static {p1, v3, v4, v2, v1}, Lde/telekom/epub/ui/activities/AppsCardView;->addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    .line 270
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 271
    const-string v2, "de.telekom.epub.ui.manga.MangaActivity"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 272
    nop

    .line 273
    const-string v2, "ic_app_manga"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 272
    const-string v3, "Manga"

    const-string v4, "Comic Library"

    invoke-static {p1, v3, v4, v2, v1}, Lde/telekom/epub/ui/activities/AppsCardView;->addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    .line 275
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 276
    const-string v2, "de.telekom.epub.ui.zlib.ZlibActivity"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 277
    nop

    .line 278
    const-string v2, "ic_app_zlib"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 277
    const-string v3, "Z-Library"

    const-string v4, "Book Downloads"

    invoke-static {p1, v3, v4, v2, v1}, Lde/telekom/epub/ui/activities/AppsCardView;->addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    .line 280
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 281
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 282
    const-string v4, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 283
    nop

    .line 285
    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_bf
    invoke-virtual {v1, v2, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2
    :try_end_c3
    .catchall {:try_start_bf .. :try_end_c3} :catchall_c4

    .line 286
    goto :goto_c6

    :catchall_c4
    move-exception v2

    move-object v2, v6

    .line 287
    :goto_c6
    if-nez v2, :cond_c9

    return-void

    .line 289
    :cond_c9
    nop

    :goto_ca
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_168

    .line 290
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/ResolveInfo;

    .line 291
    if-nez v7, :cond_da

    move-object v8, v6

    goto :goto_dc

    :cond_da
    iget-object v8, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 292
    :goto_dc
    if-eqz v8, :cond_164

    iget-object v9, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-nez v9, :cond_e4

    goto/16 :goto_164

    .line 293
    :cond_e4
    iget-object v9, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 294
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_164

    .line 295
    const-string v10, "de.telekom.epub"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_164

    .line 296
    const-string v10, "tolino.crashreporter"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_164

    .line 297
    const-string v10, "com.ntx.msg"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_164

    .line 298
    const-string v10, "ntx.PowerEnhance"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_164

    .line 299
    const-string v10, "git.shin.rakuyomi_bridge.headless"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_115

    .line 300
    goto :goto_164

    .line 302
    :cond_115
    invoke-virtual {v7, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 303
    invoke-virtual {v7, v1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 304
    nop

    .line 305
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 306
    const-string v12, "com.android.settings"

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_139

    .line 307
    const-string v11, "ic_app_settings"

    invoke-static {p0, v11}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    .line 308
    if-eqz v11, :cond_135

    move-object v7, v11

    .line 309
    :cond_135
    nop

    .line 310
    const-string v11, "System & Wi-Fi"

    goto :goto_14f

    :cond_139
    const-string v12, "koreader"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_14d

    .line 311
    const-string v11, "ic_app_koreader"

    invoke-static {p0, v11}, Lde/telekom/epub/ui/activities/AppsCardView;->loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    .line 312
    if-eqz v11, :cond_14a

    move-object v7, v11

    .line 313
    :cond_14a
    const-string v11, "E-Book Reader"

    goto :goto_14f

    .line 310
    :cond_14d
    const-string v11, "Installed App"

    .line 315
    :goto_14f
    new-instance v12, Landroid/content/Intent;

    invoke-direct {v12, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 316
    invoke-virtual {v12, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 317
    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v12, v9, v8}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 318
    const/high16 v8, 0x10200000

    invoke-virtual {v12, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 319
    invoke-static {p1, v10, v11, v7, v12}, Lde/telekom/epub/ui/activities/AppsCardView;->addEntry(Ljava/util/ArrayList;Ljava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V

    .line 289
    :cond_164
    :goto_164
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_ca

    .line 321
    :cond_168
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .registers 2

    .line 409
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static loadDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 391
    const-string v0, "drawable"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/activities/AppsCardView;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 392
    const/4 v0, 0x0

    if-nez p1, :cond_a

    return-object v0

    .line 394
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_13

    return-object p0

    .line 395
    :catchall_13
    move-exception p0

    .line 396
    return-object v0
.end method

.method private static res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 402
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return p0

    .line 403
    :catchall_d
    move-exception p0

    .line 404
    const/4 p0, 0x0

    return p0
.end method
