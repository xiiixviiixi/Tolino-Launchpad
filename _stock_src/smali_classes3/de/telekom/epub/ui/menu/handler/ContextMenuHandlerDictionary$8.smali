.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;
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

    .line 987
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 991
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$800(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 992
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    .line 993
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$802(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z

    goto :goto_0

    .line 995
    :cond_0
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {p1, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 996
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2502(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z

    .line 997
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/RelativeLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 998
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setVisibility(I)V

    .line 999
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/RelativeLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1000
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1001
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1002
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1003
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;->onBackButtonPressed()V

    .line 1006
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    :goto_0
    return-void
.end method
