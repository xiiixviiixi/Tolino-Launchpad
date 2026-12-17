.class Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$3;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getView(ILcom/hughes/android/dictionary/engine/PairEntry$Row;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;I)V
    .locals 0

    .line 309
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$3;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iput p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$3;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 313
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$3;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iget-object v1, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$3;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->getListView()Landroid/widget/ListView;

    move-result-object v2

    iget v4, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$3;->val$position:I

    int-to-long v5, v4

    move-object v3, p1

    invoke-virtual/range {v1 .. v6}, Lcom/hughes/android/dictionary/DictionaryActivity;->onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V

    return-void
.end method
