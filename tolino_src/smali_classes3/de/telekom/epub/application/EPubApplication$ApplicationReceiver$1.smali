.class Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$1;
.super Ljava/lang/Object;
.source "EPubApplication.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverScreenOn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;)V
    .locals 0

    .line 240
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$1;->this$1:Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "sync ApplicationReceiver connect wifi by app failed"

    .line 244
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "sync ApplicationReceiver connect wifi by app finished"

    .line 250
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
