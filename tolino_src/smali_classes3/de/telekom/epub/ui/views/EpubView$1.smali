.class Lde/telekom/epub/ui/views/EpubView$1;
.super Ljava/lang/Object;
.source "EpubView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/EpubView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/EpubView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/EpubView;)V
    .locals 0

    .line 792
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView$1;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 795
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$1;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/EpubView;->access$000(Lde/telekom/epub/ui/views/EpubView;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$1;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/EpubView;->access$300(Lde/telekom/epub/ui/views/EpubView;)Lde/telekom/epub/dom/interfaces/Document;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 796
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView$1;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/EpubView;->access$300(Lde/telekom/epub/ui/views/EpubView;)Lde/telekom/epub/dom/interfaces/Document;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    .line 797
    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView$1;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/EpubView;->access$400(Lde/telekom/epub/ui/views/EpubView;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 799
    iget-object v2, p0, Lde/telekom/epub/ui/views/EpubView$1;->this$0:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v3

    double-to-int v1, v3

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setStartLocationAndPage(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
