.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$15;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->showMissingDictionaryErrorDialog(Z)V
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

    .line 1235
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$15;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iput-boolean p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$15;->val$isTranslationLookup:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1239
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1240
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$15;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    .line 1241
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$15;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget-boolean p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$15;->val$isTranslationLookup:Z

    invoke-static {p1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    return-void
.end method
