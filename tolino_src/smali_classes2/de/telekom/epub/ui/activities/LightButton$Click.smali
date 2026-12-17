.class public final Lde/telekom/epub/ui/activities/LightButton$Click;
.super Ljava/lang/Object;
.source "LightButton.java"

.implements Landroid/view/View$OnClickListener;

.field private final host:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/LightButton$Click;->host:Landroid/app/Activity;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/LightButton$Click;->host:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LightButton;->toggle(Landroid/app/Activity;)V

    :done
    return-void
.end method
