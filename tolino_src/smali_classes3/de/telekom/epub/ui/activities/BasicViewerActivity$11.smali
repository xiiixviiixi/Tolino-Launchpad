.class Lde/telekom/epub/ui/activities/BasicViewerActivity$11;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 2281
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$11;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public showLightSettings()V
    .locals 1

    .line 2289
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$11;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showInBookLightDialog()V

    return-void
.end method

.method public toggleLight()V
    .locals 2

    .line 2284
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$11;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->toggleLightState(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showLightToggleDialog(Landroid/content/Context;Z)V

    return-void
.end method
