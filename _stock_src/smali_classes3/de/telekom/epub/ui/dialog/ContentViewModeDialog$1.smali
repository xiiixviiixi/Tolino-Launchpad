.class Lde/telekom/epub/ui/dialog/ContentViewModeDialog$1;
.super Ljava/lang/Object;
.source "ContentViewModeDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$1;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 211
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$1;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->access$500(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ContentViewModeDialog$1;->this$0:Lde/telekom/epub/ui/dialog/ContentViewModeDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/ContentViewModeDialog;->access$500(Lde/telekom/epub/ui/dialog/ContentViewModeDialog;)Lde/telekom/epub/ui/views/TelekomSwitchButton;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    return-void
.end method
