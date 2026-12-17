.class Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;
.super Ljava/lang/Object;
.source "OverflowMenuHandlerLibraryForCollections.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverflowMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$1;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 31
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->hideMenu()Z

    .line 32
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->access$000(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 33
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;->onPressedOverflowMenuButtonDeleteCollections()V

    goto :goto_0

    .line 34
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->access$200(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 35
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;->onPressedOverflowMenuButtonDownloadAll()V

    goto :goto_0

    .line 36
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->access$300(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 37
    iget-object p1, p0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->access$100(Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;)Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;->onPressedOverflowMenuButtonUploadAll()V

    :cond_2
    :goto_0
    return-void
.end method
