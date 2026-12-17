.class Lcom/hughes/android/dictionary/DictionaryActivity$13;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

.field final synthetic val$selectedText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Ljava/lang/String;)V
    .locals 0

    .line 957
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$13;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$13;->val$selectedText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 961
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$13;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$13;->val$selectedText:Ljava/lang/String;

    iget v1, p1, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableIndex:I

    invoke-static {p1, v0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$700(Lcom/hughes/android/dictionary/DictionaryActivity;Ljava/lang/String;I)V

    const/4 p1, 0x0

    return p1
.end method
