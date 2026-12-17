.class public Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;
.super Ljava/lang/Object;
.source "TrippleRadioButtonView.java"

# interfaces
.implements Lde/telekom/epub/ui/pageable/EpdViewPagerView;


# instance fields
.field private v:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;IILandroid/widget/RadioGroup$OnCheckedChangeListener;IIII)V
    .locals 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "layout_inflater"

    .line 19
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0b012d

    const/4 v2, 0x0

    .line 20
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    const v1, 0x7f080663

    .line 22
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 23
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    const v0, 0x7f08021b

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 25
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    const p3, 0x7f0804c0

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    invoke-virtual {p1, p5}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p5

    invoke-virtual {p2, p5}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 26
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    const p5, 0x7f0804c1

    invoke-virtual {p2, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    invoke-virtual {p1, p6}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p6

    invoke-virtual {p2, p6}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 27
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    const p6, 0x7f0804c2

    invoke-virtual {p2, p6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    invoke-virtual {p1, p7}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    if-nez p8, :cond_0

    .line 29
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    invoke-virtual {p2, p1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_0
    if-ne p8, p1, :cond_1

    .line 31
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    invoke-virtual {p2, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    invoke-virtual {p2, p1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 33
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    invoke-virtual {p2, p6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    invoke-virtual {p2, p1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 36
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    const p2, 0x7f0804c4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    .line 37
    invoke-virtual {p1, p4}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 48
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    return-object v0
.end method

.method public getViewHeight()I
    .locals 3

    .line 42
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->measure(II)V

    .line 43
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    return v0
.end method
