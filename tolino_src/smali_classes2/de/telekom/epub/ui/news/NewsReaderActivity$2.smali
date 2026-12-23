.class Lde/telekom/epub/ui/news/NewsReaderActivity$2;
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

    .line 173
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$2;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 176
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$2;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$000(Lde/telekom/epub/ui/news/NewsReaderActivity;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->BODY_SIZES_SP:[F
    invoke-static {}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$100()[F

    move-result-object v1

    array-length v1, v1

    rem-int/2addr v0, v1

    # setter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I
    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$002(Lde/telekom/epub/ui/news/NewsReaderActivity;I)I

    .line 177
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$2;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$000(Lde/telekom/epub/ui/news/NewsReaderActivity;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/FeedRepository;->setFontIndex(Landroid/content/Context;I)V

    .line 178
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$2;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsReaderActivity;->applyFontSize()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$200(Lde/telekom/epub/ui/news/NewsReaderActivity;)V

    .line 179
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "font size index="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsReaderActivity$2;->this$0:Lde/telekom/epub/ui/news/NewsReaderActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsReaderActivity;->fontIndex:I
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsReaderActivity;->access$000(Lde/telekom/epub/ui/news/NewsReaderActivity;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NEWS"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    return-void
.end method
