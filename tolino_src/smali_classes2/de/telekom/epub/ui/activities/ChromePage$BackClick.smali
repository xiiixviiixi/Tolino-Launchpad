.class public final Lde/telekom/epub/ui/activities/ChromePage$BackClick;
.super Ljava/lang/Object;
.source "ChromePage.java"

.implements Landroid/view/View$OnClickListener;

.field private final target:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ChromePage$BackClick;->target:Landroid/view/View;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ChromePage$BackClick;->target:Landroid/view/View;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :done
    return-void
.end method
