.class Lde/telekom/epub/reader/ReaderActivity$1;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity;->updateMenuUI(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderActivity;

.field final synthetic val$chapterList:Ljava/util/List;

.field final synthetic val$pageCount:I


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderActivity;Ljava/util/List;I)V
    .locals 0

    .line 101
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$1;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderActivity$1;->val$chapterList:Ljava/util/List;

    iput p3, p0, Lde/telekom/epub/reader/ReaderActivity$1;->val$pageCount:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 104
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$1;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderActivity;->access$000(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/menu/ReaderMenuView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity$1;->val$chapterList:Ljava/util/List;

    iget v2, p0, Lde/telekom/epub/reader/ReaderActivity$1;->val$pageCount:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateMenuUI(Ljava/util/List;I)V

    return-void
.end method
