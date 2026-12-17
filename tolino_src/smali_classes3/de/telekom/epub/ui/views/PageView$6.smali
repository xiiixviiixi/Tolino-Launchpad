.class Lde/telekom/epub/ui/views/PageView$6;
.super Ljava/lang/Object;
.source "PageView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/PageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PageView;)V
    .locals 0

    .line 1190
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$6;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1193
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$6;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PageView;->access$500(Lde/telekom/epub/ui/views/PageView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1194
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$6;->this$0:Lde/telekom/epub/ui/views/PageView;

    iget-object v0, v0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView$6;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/PageView;->access$800(Lde/telekom/epub/ui/views/PageView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageLocation(Ljava/lang/String;)V

    .line 1195
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$6;->this$0:Lde/telekom/epub/ui/views/PageView;

    iget-object v0, v0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView$6;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/PageView;->access$900(Lde/telekom/epub/ui/views/PageView;)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageNumber(I)V

    :cond_0
    return-void
.end method
