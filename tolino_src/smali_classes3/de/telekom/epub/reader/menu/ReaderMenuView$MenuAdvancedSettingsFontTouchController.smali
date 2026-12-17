.class Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;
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
    name = "MenuAdvancedSettingsFontTouchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 957
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 957
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 961
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 967
    :sswitch_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$3000(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    goto :goto_0

    .line 988
    :sswitch_1
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$3100(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    goto :goto_0

    .line 970
    :sswitch_2
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$3000(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    goto :goto_0

    .line 985
    :sswitch_3
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$3100(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V

    goto :goto_0

    .line 964
    :sswitch_4
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    goto :goto_0

    .line 973
    :sswitch_5
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->SLIGHTLY_BIGGER:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setLetterSpace(I)V

    .line 974
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto :goto_0

    .line 977
    :sswitch_6
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setLetterSpace(I)V

    .line 978
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto :goto_0

    .line 981
    :sswitch_7
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setLetterSpace(I)V

    .line 982
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f0804cc -> :sswitch_7
        0x7f0804cd -> :sswitch_6
        0x7f0804cf -> :sswitch_5
        0x7f0804d0 -> :sswitch_4
        0x7f0804d1 -> :sswitch_4
        0x7f0804f2 -> :sswitch_3
        0x7f080502 -> :sswitch_2
        0x7f080503 -> :sswitch_1
        0x7f08050a -> :sswitch_0
    .end sparse-switch
.end method
