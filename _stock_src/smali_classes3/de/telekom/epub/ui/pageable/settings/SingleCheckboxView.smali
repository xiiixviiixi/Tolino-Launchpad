.class public Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;
.super Ljava/lang/Object;
.source "SingleCheckboxView.java"

# interfaces
.implements Lde/telekom/epub/ui/pageable/EpdViewPagerView;


# instance fields
.field private v:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;IILandroid/widget/CompoundButton$OnCheckedChangeListener;Z)V
    .locals 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "layout_inflater"

    .line 18
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b011a

    const/4 v2, 0x0

    .line 19
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;->v:Landroid/view/View;

    const v1, 0x7f080663

    .line 21
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;->v:Landroid/view/View;

    const v0, 0x7f08021b

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 24
    iget-object p1, p0, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;->v:Landroid/view/View;

    const p2, 0x7f080170

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CompoundButton;

    .line 25
    invoke-virtual {p1, p5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 26
    invoke-virtual {p1, p4}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 37
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;->v:Landroid/view/View;

    return-object v0
.end method

.method public getViewHeight()I
    .locals 3

    .line 31
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;->v:Landroid/view/View;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->measure(II)V

    .line 32
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    return v0
.end method
