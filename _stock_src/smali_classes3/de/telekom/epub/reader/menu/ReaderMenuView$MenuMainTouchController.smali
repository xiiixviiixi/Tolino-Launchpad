.class Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;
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
    name = "MenuMainTouchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 860
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 860
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 864
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 873
    :sswitch_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1200(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    goto :goto_0

    .line 876
    :sswitch_1
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    .line 877
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2200(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V

    goto :goto_0

    .line 870
    :sswitch_2
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    goto :goto_0

    .line 881
    :sswitch_3
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2300(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 882
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2400(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 886
    :sswitch_4
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2300(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 887
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 889
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2600(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V

    goto :goto_0

    .line 866
    :sswitch_5
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    .line 867
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2200(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V

    goto :goto_0

    .line 895
    :sswitch_6
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2700(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    goto :goto_0

    .line 892
    :sswitch_7
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2700(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f0804ec -> :sswitch_7
        0x7f0804ed -> :sswitch_6
        0x7f0804f1 -> :sswitch_5
        0x7f0804f3 -> :sswitch_4
        0x7f080500 -> :sswitch_3
        0x7f080504 -> :sswitch_2
        0x7f080506 -> :sswitch_1
        0x7f080508 -> :sswitch_0
    .end sparse-switch
.end method
