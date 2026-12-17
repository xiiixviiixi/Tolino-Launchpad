.class Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$1;
.super Ljava/lang/Object;
.source "DictionarySelectionDialog.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)V
    .locals 0

    .line 476
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$1;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 480
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$1;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$800(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->setSelectedItem(I)V

    .line 481
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$1;->this$0:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$800(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->notifyDataSetChanged()V

    return-void
.end method
