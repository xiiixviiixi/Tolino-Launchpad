.class Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;
.super Ljava/lang/Object;
.source "ScreenRefreshrateSettingsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshrateMenuButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$1;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 87
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_REAGL_DEVICE()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_7

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/4 v2, 0x6

    invoke-static {v0, v2}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    .line 89
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$700(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 90
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 91
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$800(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 92
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 93
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$900(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 94
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 95
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1000(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 96
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 97
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1100(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 98
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/4 v0, 0x5

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 99
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1200(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 100
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 101
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1300(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_6

    .line 102
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/4 v0, 0x7

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 103
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1400(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_f

    .line 104
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 107
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/16 v2, 0x3c

    invoke-static {v0, v2}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$700(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_8

    .line 109
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto/16 :goto_0

    .line 110
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$800(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_9

    .line 111
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto :goto_0

    .line 112
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$900(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_a

    .line 113
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/16 v0, 0x14

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto :goto_0

    .line 114
    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1000(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_b

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/16 v0, 0x28

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto :goto_0

    .line 116
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1100(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_c

    .line 117
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1, v2}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto :goto_0

    .line 118
    :cond_c
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1200(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_d

    .line 119
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/16 v0, 0x50

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto :goto_0

    .line 120
    :cond_d
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1300(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_e

    .line 121
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const/16 v0, 0x64

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    goto :goto_0

    .line 122
    :cond_e
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$1400(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;

    move-result-object v0

    if-ne p1, v0, :cond_f

    .line 123
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    const v0, 0x7fffffff

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I

    .line 126
    :cond_f
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$400(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->access$300(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)V

    return-void
.end method
