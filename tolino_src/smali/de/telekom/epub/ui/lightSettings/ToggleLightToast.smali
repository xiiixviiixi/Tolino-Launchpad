.class public Lde/telekom/epub/ui/lightSettings/ToggleLightToast;
.super Landroid/widget/Toast;
.source "ToggleLightToast.java"


# instance fields
.field private final rootView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 21
    invoke-direct {p0, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 22
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->setDuration(I)V

    .line 23
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0b013e

    const/4 v3, 0x0

    .line 24
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->rootView:Landroid/view/View;

    .line 25
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->setView(Landroid/view/View;)V

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f060113

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    const/16 v1, 0x31

    invoke-virtual {p0, v1, v0, p1}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->setGravity(III)V

    return-void
.end method


# virtual methods
.method public isShown()Z
    .locals 1

    .line 41
    invoke-virtual {p0}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    return v0
.end method

.method public show(Z)V
    .locals 4

    const/4 v0, 0x0

    const v1, 0x7f08066c

    const/16 v2, 0x8

    const v3, 0x7f08066d

    if-eqz p1, :cond_0

    .line 31
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->rootView:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 32
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->rootView:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 34
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->rootView:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 35
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->rootView:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 37
    :goto_0
    invoke-super {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
