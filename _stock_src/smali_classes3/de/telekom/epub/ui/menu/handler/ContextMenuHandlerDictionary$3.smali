.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$3;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initLanguageSelectionButton(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

.field final synthetic val$isTranslationLookup:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V
    .locals 0

    .line 864
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$3;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iput-boolean p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$3;->val$isTranslationLookup:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 868
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$3;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    .line 869
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$3;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$3;->val$isTranslationLookup:Z

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;ZZZ)V

    return-void
.end method
