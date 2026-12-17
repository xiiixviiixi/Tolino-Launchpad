.class Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;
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
    name = "MenuAdvancedSettingsTouchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 922
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 922
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 926
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 941
    :sswitch_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2000(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/content/Context;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2000(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lde/telekom/epub/reader/menu/LitesMenuMoreInformationActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 944
    :sswitch_1
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2800(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    goto :goto_0

    .line 938
    :sswitch_2
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2600(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V

    goto :goto_0

    .line 935
    :sswitch_3
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2600(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V

    goto :goto_0

    .line 932
    :sswitch_4
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2600(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V

    goto :goto_0

    .line 947
    :sswitch_5
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontSettings;->applyNewDefaultSettings(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto :goto_0

    .line 929
    :sswitch_6
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f0804c8 -> :sswitch_6
        0x7f0804c9 -> :sswitch_5
        0x7f0804d2 -> :sswitch_4
        0x7f0804dd -> :sswitch_3
        0x7f0804e7 -> :sswitch_2
        0x7f0804e8 -> :sswitch_1
        0x7f0804f0 -> :sswitch_6
        0x7f080505 -> :sswitch_0
    .end sparse-switch
.end method
