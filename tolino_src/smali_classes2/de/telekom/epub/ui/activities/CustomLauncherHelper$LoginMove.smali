.class public final Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginMove;
.super Ljava/lang/Object;
.source "CustomLauncherHelper.java"

.implements Ljava/lang/Runnable;

.field private final act:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginMove;->act:Landroid/app/Activity;

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$LoginMove;->act:Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->moveLoginToHeader(Landroid/app/Activity;)V

    return-void
.end method
