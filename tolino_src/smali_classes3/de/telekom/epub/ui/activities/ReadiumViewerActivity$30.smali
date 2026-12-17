.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$30;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->makeViewScreenShot(Landroid/view/View;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field final synthetic val$bookIdentifier:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)V
    .locals 0

    .line 2978
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$30;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$30;->val$bookIdentifier:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2982
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$30;->val$bookIdentifier:Ljava/lang/String;

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-virtual {v1}, Lde/telekom/epub/application/Globals$ReaderEngines;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->storePageScreenShot(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method
