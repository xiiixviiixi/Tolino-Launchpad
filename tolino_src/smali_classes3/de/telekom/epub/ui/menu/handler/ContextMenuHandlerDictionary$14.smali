.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$14;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->openDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Lde/telekom/epub/ui/menu/handler/DictionaryManager;Z)V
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

    .line 1164
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$14;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1168
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$14;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1169
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$14;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "input_method"

    .line 1170
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1171
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$14;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 1172
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$14;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method
