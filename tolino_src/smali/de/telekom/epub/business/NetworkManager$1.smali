.class final Lde/telekom/epub/business/NetworkManager$1;
.super Ljava/lang/Thread;
.source "NetworkManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$isOnlyBoshConNeeded:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .line 156
    iput-boolean p1, p0, Lde/telekom/epub/business/NetworkManager$1;->val$isOnlyBoshConNeeded:Z

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 159
    iget-boolean v0, p0, Lde/telekom/epub/business/NetworkManager$1;->val$isOnlyBoshConNeeded:Z

    invoke-static {v0}, Lde/telekom/epub/business/NetworkManager;->access$000(Z)V

    return-void
.end method
