.class Lcom/hughes/android/dictionary/DictionaryActivity$18;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->showKeyboard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V
    .locals 0

    .line 1306
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$18;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "QuickDic"

    const-string v1, "Trying to show soft keyboard."

    .line 1310
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1311
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$18;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    .line 1312
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$18;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v1, v1, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 1313
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$18;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lcom/hughes/android/dictionary/DictionaryActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 1314
    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$18;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v2, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    if-nez v0, :cond_0

    .line 1316
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$18;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->defocusSearchText()V

    :cond_0
    return-void
.end method
