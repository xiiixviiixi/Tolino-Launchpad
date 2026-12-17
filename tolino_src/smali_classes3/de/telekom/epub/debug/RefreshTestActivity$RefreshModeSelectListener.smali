.class Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;
.super Ljava/lang/Object;
.source "RefreshTestActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/debug/RefreshTestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshModeSelectListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/RefreshTestActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/debug/RefreshTestActivity;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/debug/RefreshTestActivity;Lde/telekom/epub/debug/RefreshTestActivity$1;)V
    .locals 0

    .line 143
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;-><init>(Lde/telekom/epub/debug/RefreshTestActivity;)V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    packed-switch p3, :pswitch_data_0

    goto :goto_0

    .line 176
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/16 p2, 0x88

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 173
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/16 p2, 0x84

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 170
    :pswitch_2
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/16 p2, 0x80

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 167
    :pswitch_3
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/16 p2, 0x40

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 164
    :pswitch_4
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/16 p2, 0x20

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 161
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/4 p2, 0x4

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 158
    :pswitch_6
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/16 p2, 0x10

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 155
    :pswitch_7
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/16 p2, 0x8

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 152
    :pswitch_8
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/4 p2, 0x2

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 149
    :pswitch_9
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const p2, 0x8000

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 183
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshModeSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const v0, 0x8000

    invoke-static {p1, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->access$402(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    return-void
.end method
