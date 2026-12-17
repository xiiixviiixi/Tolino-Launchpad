.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->openPageRequest(Ljava/lang/Runnable;)V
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

    .line 1258
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1261
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->hideProgressDialog()V

    .line 1262
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openBook(Lorg/readium/sdk/android/Package;Lorg/readium/sdk/android/launcher/model/ViewerSettings;Lorg/readium/sdk/android/launcher/model/OpenPageRequest;)V

    return-void
.end method
