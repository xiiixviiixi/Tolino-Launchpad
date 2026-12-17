.class Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;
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

.field final synthetic val$longpressFunctionRadioGroup:Landroid/widget/RadioGroup;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;Landroid/widget/RadioGroup;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;->val$longpressFunctionRadioGroup:Landroid/widget/RadioGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 111
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;->val$longpressFunctionRadioGroup:Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 112
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->access$200(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;)Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->access$100(Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$PageButtonLongClickFunctionSelectionListener;->onFunctionSelected(Ljava/lang/String;I)V

    .line 113
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/dialog/PageButtonLongClickFunctionSelectionDialog;->dismiss()V

    return-void
.end method
