.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$20;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->addSelection(Landroid/util/Pair;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field final synthetic val$openPageRequest:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lorg/readium/sdk/android/launcher/model/OpenPageRequest;)V
    .locals 0

    .line 1154
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$20;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$20;->val$openPageRequest:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1157
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$20;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$20;->val$openPageRequest:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->getIdref()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$20;->val$openPageRequest:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->getElementCfi()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x539

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->addHighlight(Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method
