.class Lde/telekom/epub/ui/dialog/TelekomAlertDialog$5;
.super Ljava/lang/Object;
.source "TelekomAlertDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCheckboxArea(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

.field final synthetic val$checkBox:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;Landroid/widget/CheckBox;)V
    .locals 0

    .line 483
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$5;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$5;->val$checkBox:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 487
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$5;->val$checkBox:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->toggle()V

    return-void
.end method
