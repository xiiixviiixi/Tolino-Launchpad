.class public Lde/telekom/epub/ui/views/ScrollDisabledWebView;
.super Lde/telekom/epub/ui/views/TolinoWebView;
.source "ScrollDisabledWebView.java"


# instance fields
.field private isScrollingEnabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/TolinoWebView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    .line 28
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setScrollingEnabled(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    .line 42
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setScrollingEnabled(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    .line 58
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setScrollingEnabled(Z)V

    return-void
.end method


# virtual methods
.method public flingScroll(II)V
    .locals 1

    .line 67
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    if-eqz v0, :cond_0

    .line 68
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView;->flingScroll(II)V

    :cond_0
    return-void
.end method

.method public isScrollingEnabled()Z
    .locals 1

    .line 79
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    return v0
.end method

.method protected onScrollChanged(IIII)V
    .locals 1

    .line 88
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    if-eqz v0, :cond_0

    .line 89
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView;->onScrollChanged(IIII)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    if-eqz p2, :cond_2

    :cond_1
    const/4 p1, 0x0

    .line 91
    invoke-super {p0, p1, p1}, Lde/telekom/epub/ui/views/TolinoWebView;->scrollTo(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method public scrollBy(II)V
    .locals 1

    .line 101
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    if-eqz v0, :cond_0

    .line 102
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView;->scrollBy(II)V

    :cond_0
    return-void
.end method

.method public scrollTo(II)V
    .locals 1

    .line 112
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    if-eqz v0, :cond_0

    .line 113
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView;->scrollTo(II)V

    :cond_0
    return-void
.end method

.method public setScrollingEnabled(Z)V
    .locals 1

    .line 125
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->isScrollingEnabled:Z

    if-nez p1, :cond_0

    const/4 v0, 0x0

    .line 127
    invoke-super {p0, v0, v0}, Lde/telekom/epub/ui/views/TolinoWebView;->scrollTo(II)V

    .line 129
    :cond_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setHorizontalScrollBarEnabled(Z)V

    .line 130
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVerticalScrollBarEnabled(Z)V

    return-void
.end method
