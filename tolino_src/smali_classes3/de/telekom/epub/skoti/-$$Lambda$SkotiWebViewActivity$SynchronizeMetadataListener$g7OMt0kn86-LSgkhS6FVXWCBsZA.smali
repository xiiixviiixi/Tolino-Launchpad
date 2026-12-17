.class public final synthetic Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$SynchronizeMetadataListener$g7OMt0kn86-LSgkhS6FVXWCBsZA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$SynchronizeMetadataListener$g7OMt0kn86-LSgkhS6FVXWCBsZA;->f$0:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$SynchronizeMetadataListener$g7OMt0kn86-LSgkhS6FVXWCBsZA;->f$0:Ljava/lang/Throwable;

    invoke-static {v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity$SynchronizeMetadataListener;->lambda$onCallFailed$0(Ljava/lang/Throwable;)V

    return-void
.end method
