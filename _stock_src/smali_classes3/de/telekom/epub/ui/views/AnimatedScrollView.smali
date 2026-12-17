.class public abstract Lde/telekom/epub/ui/views/AnimatedScrollView;
.super Landroid/view/ViewGroup;
.source "AnimatedScrollView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/AnimatedScrollView$OnCenterViewChangeListener;,
        Lde/telekom/epub/ui/views/AnimatedScrollView$AnimateScrollViewAdapter;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 85
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public abstract getCurrentScreenPosition()I
.end method

.method public abstract notifyDataSetChanged()V
.end method

.method public abstract notifyViewChanged(I)V
.end method

.method public abstract setAdapter(Lde/telekom/epub/ui/views/AnimatedScrollView$AnimateScrollViewAdapter;)V
.end method

.method public abstract setOnCenterViewChangeListener(Lde/telekom/epub/ui/views/AnimatedScrollView$OnCenterViewChangeListener;)V
.end method

.method public abstract switchToViewAt(I)Z
.end method
