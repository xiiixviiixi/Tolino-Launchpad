.class Lcom/hughes/android/dictionary/DictionaryActivity$11;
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

.field final synthetic val$row:Lcom/hughes/android/dictionary/engine/RowBase;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/RowBase;)V
    .locals 0

    .line 931
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$11;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$11;->val$row:Lcom/hughes/android/dictionary/engine/RowBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 935
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string/jumbo v0, "text/plain"

    .line 936
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 937
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$11;->val$row:Lcom/hughes/android/dictionary/engine/RowBase;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hughes/android/dictionary/engine/RowBase;->getTokenRow(Z)Lcom/hughes/android/dictionary/engine/TokenRow;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/engine/TokenRow;->getToken()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 938
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$11;->val$row:Lcom/hughes/android/dictionary/engine/RowBase;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hughes/android/dictionary/engine/RowBase;->getRawText(Z)Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 939
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$11;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->startActivity(Landroid/content/Intent;)V

    return v1
.end method
