.class Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuHeadTouchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 825
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 825
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 829
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 834
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1800(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    goto :goto_0

    .line 837
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    .line 838
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/menu/IMenuPresenter;->showLightDialog()V

    goto :goto_0

    .line 848
    :pswitch_2
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2000(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x1

    const-string v1, "inBookMenu"

    .line 849
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 850
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2000(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 831
    :pswitch_3
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1700(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    goto :goto_0

    .line 841
    :pswitch_4
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2000(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lde/telekom/epub/reader/book_overview/DogearOverviewActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 843
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2100(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v0

    const-string v2, "BOOK_ID_FOR_DOGEARS"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 844
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2000(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/4 v1, 0x7

    invoke-virtual {v0, p1, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0804fb
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
