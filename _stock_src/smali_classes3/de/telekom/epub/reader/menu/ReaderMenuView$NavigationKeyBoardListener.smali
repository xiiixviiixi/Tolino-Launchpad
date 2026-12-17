.class Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NavigationKeyBoardListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 456
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 456
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onPagingKeyboardCanceled()V
    .locals 2

    .line 460
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1200(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    return-void
.end method

.method public onPagingKeyboardInputEntered(I)V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 465
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "onPagingKeyboardInputEntered(): keyboardInput = %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-lez p1, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 471
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1300(Lde/telekom/epub/reader/menu/ReaderMenuView;)I

    move-result v1

    if-lt p1, v1, :cond_1

    .line 472
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1300(Lde/telekom/epub/reader/menu/ReaderMenuView;)I

    move-result p1

    sub-int/2addr p1, v0

    .line 475
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v1, p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1400(Lde/telekom/epub/reader/menu/ReaderMenuView;IZ)V

    .line 476
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v3}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1200(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    return-void
.end method
