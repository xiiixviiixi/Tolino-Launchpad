.class Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;
.super Ljava/lang/Object;
.source "OverflowMenuHandlerLibraryForAuthors.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverflowMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$1;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 25
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->hideMenu()Z

    .line 26
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->access$000(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 27
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;->onPressedOverflowMenuButtonDownloadAll()V

    goto :goto_0

    .line 28
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->access$200(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 29
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;->onPressedOverflowMenuButtonUploadAll()V

    :cond_1
    :goto_0
    return-void
.end method
