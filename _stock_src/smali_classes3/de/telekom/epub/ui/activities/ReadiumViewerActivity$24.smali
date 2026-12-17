.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$24;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 1387
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$24;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1390
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$24;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 1391
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$24;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 1392
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$24;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onViewerSettingsChange(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    return-void
.end method
