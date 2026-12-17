.class Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$1;
.super Ljava/lang/Object;
.source "DictionarySelectionDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$1;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 248
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$1;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    iget-object p1, p1, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dismiss()V

    .line 249
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$1;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    iget-object p1, p1, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$400(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$1;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->access$300(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)Z

    move-result v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;->onClickedGotoDictionaryMenuButton(Z)V

    return-void
.end method
