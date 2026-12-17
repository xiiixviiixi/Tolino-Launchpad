.class Lde/telekom/epub/ui/activities/EpubViewerActivity$3;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;->makeViewScreenShot(Landroid/view/View;Ljava/lang/String;Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

.field final synthetic val$bookIdentifier:Ljava/lang/String;

.field final synthetic val$onFinishedMakeScreenshotListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;)V
    .locals 0

    .line 1504
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$3;->val$bookIdentifier:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$3;->val$onFinishedMakeScreenshotListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1507
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$3;->val$bookIdentifier:Ljava/lang/String;

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-virtual {v1}, Lde/telekom/epub/application/Globals$ReaderEngines;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->storePageScreenShot(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 1508
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$3;->val$onFinishedMakeScreenshotListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;

    if-eqz v0, :cond_0

    .line 1509
    invoke-interface {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;->onFinishedMakeScreenshot()V

    :cond_0
    return-void
.end method
