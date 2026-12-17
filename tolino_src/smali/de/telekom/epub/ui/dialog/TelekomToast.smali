.class public Lde/telekom/epub/ui/dialog/TelekomToast;
.super Landroid/widget/Toast;
.source "TelekomToast.java"


# static fields
.field public static final LENGTH_LONG:I = 0x1

.field public static final LENGTH_SHORT:I


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 196
    invoke-direct {p0, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static makeText(Landroid/content/Context;II)Lde/telekom/epub/ui/dialog/TelekomToast;
    .locals 3

    .line 129
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomToast;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomToast;-><init>(Landroid/content/Context;)V

    const-string v1, "layout_inflater"

    .line 131
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b013b

    const/4 v2, 0x0

    .line 132
    invoke-virtual {p0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    const v1, 0x7f08064d

    .line 134
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 135
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(I)V

    .line 137
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomToast;->setView(Landroid/view/View;)V

    .line 138
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomToast;->setDuration(I)V

    return-object v0
.end method

.method public static makeText(Landroid/content/Context;IIII)Lde/telekom/epub/ui/dialog/TelekomToast;
    .locals 3

    .line 160
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomToast;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomToast;-><init>(Landroid/content/Context;)V

    const-string v1, "layout_inflater"

    .line 162
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b013b

    const/4 v2, 0x0

    .line 163
    invoke-virtual {p0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    const v1, 0x7f08064d

    .line 165
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 166
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(I)V

    .line 168
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomToast;->setView(Landroid/view/View;)V

    .line 169
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomToast;->setDuration(I)V

    const/4 p0, 0x0

    const/4 p1, -0x1

    if-ne p3, p1, :cond_0

    const/4 p2, 0x1

    const/4 p3, 0x0

    goto :goto_0

    :cond_0
    const/4 p2, 0x3

    :goto_0
    if-ne p4, p1, :cond_1

    const/16 p1, 0x10

    const/4 p4, 0x0

    goto :goto_1

    :cond_1
    const/16 p1, 0x30

    :goto_1
    or-int p0, p2, p1

    .line 189
    invoke-virtual {v0, p0, p3, p4}, Lde/telekom/epub/ui/dialog/TelekomToast;->setGravity(III)V

    return-object v0
.end method

.method public static makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Lde/telekom/epub/ui/dialog/TelekomToast;
    .locals 3

    .line 45
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomToast;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomToast;-><init>(Landroid/content/Context;)V

    const-string v1, "layout_inflater"

    .line 47
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b013b

    const/4 v2, 0x0

    .line 48
    invoke-virtual {p0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    const v1, 0x7f08064d

    .line 50
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 51
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomToast;->setView(Landroid/view/View;)V

    .line 54
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomToast;->setDuration(I)V

    return-object v0
.end method

.method public static makeText(Landroid/content/Context;Ljava/lang/CharSequence;IIII)Lde/telekom/epub/ui/dialog/TelekomToast;
    .locals 3

    .line 77
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomToast;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomToast;-><init>(Landroid/content/Context;)V

    const-string v1, "layout_inflater"

    .line 79
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b013b

    const/4 v2, 0x0

    .line 80
    invoke-virtual {p0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    const v1, 0x7f08064d

    .line 82
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 83
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    if-eq p5, p1, :cond_0

    .line 86
    invoke-virtual {v1, p5}, Landroid/widget/TextView;->setWidth(I)V

    .line 89
    :cond_0
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/dialog/TelekomToast;->setView(Landroid/view/View;)V

    .line 90
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomToast;->setDuration(I)V

    const/4 p0, 0x0

    if-ne p3, p1, :cond_1

    const/4 p2, 0x1

    const/4 p3, 0x0

    goto :goto_0

    :cond_1
    const/4 p2, 0x3

    :goto_0
    if-ne p4, p1, :cond_2

    const/16 p1, 0x10

    const/4 p4, 0x0

    goto :goto_1

    :cond_2
    const/16 p1, 0x30

    :goto_1
    or-int p0, p2, p1

    .line 110
    invoke-virtual {v0, p0, p3, p4}, Lde/telekom/epub/ui/dialog/TelekomToast;->setGravity(III)V

    return-object v0
.end method

.method public static showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;
    .locals 10

    .line 202
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602d0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 204
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0602d1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 206
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600d8

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    move-object v4, p0

    move-object v5, p1

    .line 207
    invoke-static/range {v4 .. v9}, Lde/telekom/epub/ui/dialog/TelekomToast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;IIII)Lde/telekom/epub/ui/dialog/TelekomToast;

    move-result-object p0

    .line 208
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomToast;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 209
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomToast;->show()V

    return-object p0
.end method
