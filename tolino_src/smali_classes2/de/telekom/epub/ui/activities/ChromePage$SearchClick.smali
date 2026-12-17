.class public final Lde/telekom/epub/ui/activities/ChromePage$SearchClick;
.super Ljava/lang/Object;
.source "ChromePage.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ChromePage$SearchClick;->activity:Landroid/app/Activity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ChromePage$SearchClick;->activity:Landroid/app/Activity;
    if-eqz v0, :done

    new-instance v1, Landroid/content/Intent;
    const-class v2, Lde/telekom/epub/ui/activities/SearchActivity;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :done
    return-void
.end method
