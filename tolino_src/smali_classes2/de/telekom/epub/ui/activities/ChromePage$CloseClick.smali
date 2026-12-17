.class public final Lde/telekom/epub/ui/activities/ChromePage$CloseClick;
.super Ljava/lang/Object;
.source "ChromePage.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ChromePage$CloseClick;->activity:Landroid/app/Activity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ChromePage$CloseClick;->activity:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :done
    return-void
.end method
