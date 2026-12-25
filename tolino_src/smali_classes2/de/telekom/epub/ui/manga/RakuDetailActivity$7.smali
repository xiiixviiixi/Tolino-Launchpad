.class Lde/telekom/epub/ui/manga/RakuDetailActivity$7;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 2

    .line 198
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$7;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 201
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$7;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->onDownloadAllClick()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 202
    return-void
.end method
