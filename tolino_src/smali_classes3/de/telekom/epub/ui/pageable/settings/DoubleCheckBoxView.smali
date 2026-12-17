.class public Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;
.super Ljava/lang/Object;
.source "DoubleCheckBoxView.java"

# interfaces
.implements Lde/telekom/epub/ui/pageable/EpdViewPagerView;


# instance fields
.field private v:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/widget/CompoundButton$OnCheckedChangeListener;IZLandroid/widget/CompoundButton$OnCheckedChangeListener;IZ)V
    .locals 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "layout_inflater"

    .line 22
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b0118

    const/4 v2, 0x0

    .line 23
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    const v1, 0x7f080663

    .line 25
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    const v0, 0x7f080173

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p1, p4}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 27
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    const p4, 0x7f080172

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p1, p7}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 29
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    const p4, 0x7f080170

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CompoundButton;

    .line 30
    invoke-virtual {p2, p5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 31
    invoke-virtual {p2, p3}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 33
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    const p3, 0x7f080171

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CompoundButton;

    .line 34
    invoke-virtual {p2, p8}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 35
    invoke-virtual {p2, p6}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 36
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result p2

    .line 37
    iget-object p3, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    const p4, 0x7f080451

    const p5, 0x7f080450

    if-eqz p2, :cond_0

    const p6, 0x7f080451

    goto :goto_0

    :cond_0
    const p6, 0x7f080450

    :goto_0
    invoke-virtual {p3, p6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    new-instance p6, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView$1;

    invoke-direct {p6, p0, p1}, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView$1;-><init>(Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;Landroid/content/Context;)V

    invoke-virtual {p3, p6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    iget-object p1, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 p3, 0x8

    const/4 p5, 0x0

    if-eqz p2, :cond_1

    const/16 p6, 0x8

    goto :goto_1

    :cond_1
    const/4 p6, 0x0

    :goto_1
    invoke-virtual {p1, p6}, Landroid/view/View;->setVisibility(I)V

    .line 45
    iget-object p1, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    invoke-virtual {p1, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_2

    const/4 p3, 0x0

    :cond_2
    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    return-object v0
.end method

.method public getViewHeight()I
    .locals 3

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->measure(II)V

    .line 51
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    return v0
.end method
