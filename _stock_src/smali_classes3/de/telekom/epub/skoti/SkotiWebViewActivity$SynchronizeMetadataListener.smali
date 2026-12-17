.class Lde/telekom/epub/skoti/SkotiWebViewActivity$SynchronizeMetadataListener;
.super Ljava/lang/Object;
.source "SkotiWebViewActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/skoti/SkotiWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SynchronizeMetadataListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/skoti/SkotiWebViewActivity;Ljava/lang/String;)V
    .locals 1

    .line 132
    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p1, v0

    const-string p2, "skoti -> UNHANDLED actionIdentifier => %s"

    .line 133
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onCallFailed$0(Ljava/lang/Throwable;)V
    .locals 2

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SynchronizeMetadata Error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "skoti -> %s"

    .line 141
    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onCallFinished$1(Lde/telekom/epub/skoti/SkotiWebViewActivity;)V
    .locals 0

    .line 147
    invoke-static {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->access$000(Lde/telekom/epub/skoti/SkotiWebViewActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 138
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 139
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$SynchronizeMetadataListener$g7OMt0kn86-LSgkhS6FVXWCBsZA;

    invoke-direct {v1, p1}, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$SynchronizeMetadataListener$g7OMt0kn86-LSgkhS6FVXWCBsZA;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 147
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity$SynchronizeMetadataListener;->this$0:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$SynchronizeMetadataListener$b-14EYodk0te69nQc2hePGwfulY;

    invoke-direct {v1, v0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$SynchronizeMetadataListener$b-14EYodk0te69nQc2hePGwfulY;-><init>(Lde/telekom/epub/skoti/SkotiWebViewActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
