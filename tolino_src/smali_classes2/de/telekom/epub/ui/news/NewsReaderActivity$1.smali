.class Lde/telekom/epub/ui/news/NewsReaderActivity$1;
.super Ljava/lang/Object;
.source "NewsReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsReaderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsReaderActivity;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 107
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->finish()V

    .line 108
    return-void
.end method
