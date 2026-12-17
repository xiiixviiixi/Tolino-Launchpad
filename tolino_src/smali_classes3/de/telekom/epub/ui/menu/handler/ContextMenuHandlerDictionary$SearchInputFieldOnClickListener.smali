.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$SearchInputFieldOnClickListener;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchInputFieldOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$SearchInputFieldOnClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;)V
    .locals 0

    .line 404
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$SearchInputFieldOnClickListener;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 408
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$SearchInputFieldOnClickListener;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "input_method"

    .line 409
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 410
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInputFromInputMethod(Landroid/os/IBinder;I)V

    .line 411
    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    .line 412
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void
.end method
