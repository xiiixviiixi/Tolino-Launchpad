.class Lde/telekom/epub/ui/manga/MangaReaderActivity$4;
.super Ljava/lang/Object;
.source "MangaReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaReaderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaReaderActivity;)V
    .registers 2

    .line 220
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$4;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 223
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaReaderActivity$4;->this$0:Lde/telekom/epub/ui/manga/MangaReaderActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaReaderActivity;->handleTouch(Landroid/view/MotionEvent;)Z
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaReaderActivity;->access$200(Lde/telekom/epub/ui/manga/MangaReaderActivity;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
