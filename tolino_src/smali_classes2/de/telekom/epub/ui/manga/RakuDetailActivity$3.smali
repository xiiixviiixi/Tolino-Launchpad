.class Lde/telekom/epub/ui/manga/RakuDetailActivity$3;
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

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$3;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 167
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$3;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->finish()V

    .line 168
    return-void
.end method
