.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$10;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 1031
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$10;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1035
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$10;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2502(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z

    .line 1036
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$10;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-virtual {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->startSearch()V

    return-void
.end method
