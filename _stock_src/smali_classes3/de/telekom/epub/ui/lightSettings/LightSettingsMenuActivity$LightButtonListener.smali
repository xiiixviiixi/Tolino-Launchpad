.class public Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;
.super Ljava/lang/Object;
.source "LightSettingsMenuActivity.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LightButtonListener"
.end annotation


# instance fields
.field mParent:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;->mParent:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 81
    invoke-static {p3}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->detectLightGesture(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 82
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;->mParent:Landroid/app/Activity;

    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;->mParent:Landroid/app/Activity;

    const-class v0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-direct {p2, p3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
