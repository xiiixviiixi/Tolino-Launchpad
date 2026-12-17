.class public Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;
.super Ljava/lang/Object;
.source "DropDownBoxView.java"

# interfaces
.implements Lde/telekom/epub/ui/pageable/EpdViewPagerView;


# instance fields
.field private v:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;III)V
    .locals 3

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "layout_inflater"

    .line 17
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b0119

    const/4 v2, 0x0

    .line 18
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->v:Landroid/view/View;

    const v1, 0x7f080663

    .line 20
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->v:Landroid/view/View;

    const v0, 0x7f08021b

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->v:Landroid/view/View;

    const p3, 0x7f080297

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 38
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->v:Landroid/view/View;

    return-object v0
.end method

.method public getViewHeight()I
    .locals 3

    .line 32
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->v:Landroid/view/View;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->measure(II)V

    .line 33
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    return v0
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 26
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->v:Landroid/view/View;

    const v1, 0x7f080298

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 27
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
