.class Lde/telekom/epub/ui/manga/RakuActivity$7;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 2

    .line 196
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$7;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 199
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$7;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->doSearch()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$300(Lde/telekom/epub/ui/manga/RakuActivity;)V

    .line 200
    return-void
.end method
