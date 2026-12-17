.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$9;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initSearchHeaderViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 1016
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$9;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x3

    if-ne p2, p1, :cond_0

    .line 1021
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$9;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2502(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z

    .line 1022
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$9;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-virtual {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->startSearch()V

    return p2

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
