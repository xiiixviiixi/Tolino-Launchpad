.class public final Lde/telekom/epub/ui/activities/HeadIcons$Status;
.super Landroid/content/BroadcastReceiver;
.source "HeadIcons.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-static {}, Lde/telekom/epub/ui/activities/HeadIcons;->update()V

    return-void
.end method
