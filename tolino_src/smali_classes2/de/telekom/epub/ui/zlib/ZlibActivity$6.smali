.class Lde/telekom/epub/ui/zlib/ZlibActivity$6;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity;)V
    .registers 2

    .line 177
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$6;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 180
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$6;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->doSearch()V
    invoke-static {p1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$900(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    .line 181
    return-void
.end method
