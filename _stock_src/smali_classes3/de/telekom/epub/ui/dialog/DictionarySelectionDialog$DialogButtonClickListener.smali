.class Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;
.super Ljava/lang/Object;
.source "DictionarySelectionDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DialogButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$1;)V
    .locals 0

    .line 279
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;-><init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 283
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$500(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Landroid/view/View;

    move-result-object v0

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$600(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 285
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$700(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 286
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$800(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->getSelectedItem()Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object p1

    .line 287
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$400(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$900(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Z

    move-result v1

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;->onDictionarySelected(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V

    .line 288
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dismiss()V

    goto :goto_1

    .line 284
    :cond_1
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dismiss()V

    :cond_2
    :goto_1
    return-void
.end method
