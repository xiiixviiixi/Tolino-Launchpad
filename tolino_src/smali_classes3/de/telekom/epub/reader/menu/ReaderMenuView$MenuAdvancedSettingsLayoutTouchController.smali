.class Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;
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
    name = "MenuAdvancedSettingsLayoutTouchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 997
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 997
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1001
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 1011
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setWordSpace(I)V

    .line 1012
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto/16 :goto_0

    .line 1003
    :pswitch_2
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setWordSpace(I)V

    .line 1004
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto/16 :goto_0

    .line 1007
    :pswitch_3
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setWordSpace(I)V

    .line 1008
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto/16 :goto_0

    .line 1047
    :pswitch_4
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->JUSTIFY:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setTextAlign(Ljava/lang/String;)V

    .line 1048
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto/16 :goto_0

    .line 1039
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setTextAlign(Ljava/lang/String;)V

    .line 1040
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto/16 :goto_0

    .line 1043
    :pswitch_6
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->CENTER:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setTextAlign(Ljava/lang/String;)V

    .line 1044
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto/16 :goto_0

    .line 1015
    :pswitch_7
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->NONE:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setPageMargin(I)V

    .line 1016
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto/16 :goto_0

    .line 1023
    :pswitch_8
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setPageMargin(I)V

    .line 1024
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto :goto_0

    .line 1019
    :pswitch_9
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->BIG:Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setPageMargin(I)V

    .line 1020
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto :goto_0

    .line 1035
    :pswitch_a
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->WIDE:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->value:F

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setLineHeight(F)V

    .line 1036
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto :goto_0

    .line 1027
    :pswitch_b
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->NARROW:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->value:F

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setLineHeight(F)V

    .line 1028
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto :goto_0

    .line 1031
    :pswitch_c
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->DEFAULT:Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    iget v0, v0, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->value:F

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setLineHeight(F)V

    .line 1032
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f0804d5
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
