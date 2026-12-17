.class Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$3;
.super Ljava/lang/Object;
.source "PageButtonLongClickFunctionSelectionDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->initSelectionView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 121
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->dismiss()V

    return-void
.end method
