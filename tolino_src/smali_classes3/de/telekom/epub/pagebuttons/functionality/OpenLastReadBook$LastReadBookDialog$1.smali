.class Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;
.super Ljava/lang/Object;
.source "OpenLastReadBook.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;Ljava/util/List;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->this$1:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    iput-object p2, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 112
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 122
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->this$1:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->val$list:Ljava/util/List;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->this$1:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    iget-object v1, v1, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->this$0:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;

    invoke-static {v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;->access$000(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;)Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->access$100(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V

    goto :goto_0

    .line 118
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->this$1:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->val$list:Ljava/util/List;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->this$1:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    iget-object v1, v1, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->this$0:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;

    invoke-static {v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;->access$000(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;)Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->access$100(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V

    goto :goto_0

    .line 114
    :pswitch_2
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->this$1:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->val$list:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog$1;->this$1:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    iget-object v1, v1, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->this$0:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;

    invoke-static {v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;->access$000(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;)Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->access$100(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/content/Context;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f08039f
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
