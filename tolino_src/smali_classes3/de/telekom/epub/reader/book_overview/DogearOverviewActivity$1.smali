.class Lde/telekom/epub/reader/book_overview/DogearOverviewActivity$1;
.super Ljava/lang/Object;
.source "DogearOverviewActivity.java"

# interfaces
.implements Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->initList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity$1;->this$0:Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDeleteClicked(Lde/telekom/epub/reader/model/Dogear;)V
    .locals 3

    .line 70
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity$1;->this$0:Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Dogear;->getCfi()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity$1;->this$0:Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;

    iget-wide v1, v1, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->bookPrimaryKey:J

    invoke-static {v0, p1, v1, v2}, Lde/telekom/epub/utils/DogearUtil;->deleteDogear(Landroid/content/Context;Ljava/lang/String;J)V

    return-void
.end method

.method public onDogearClicked(Lde/telekom/epub/reader/model/Dogear;)V
    .locals 3

    .line 64
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity$1;->this$0:Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Dogear;->getCfi()Ljava/lang/String;

    move-result-object p1

    const-string v2, "JUMP_TO"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v1, 0x7

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->setResult(ILandroid/content/Intent;)V

    .line 65
    iget-object p1, p0, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity$1;->this$0:Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;->finish()V

    return-void
.end method
