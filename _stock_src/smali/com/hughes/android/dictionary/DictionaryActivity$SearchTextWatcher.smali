.class Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchTextWatcher"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;


# direct methods
.method private constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V
    .locals 0

    .line 410
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/DictionaryActivity$1;)V
    .locals 0

    .line 410
    invoke-direct {p0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 414
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 415
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SearchTextWatcher: Search text changed with focus: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QuickDic"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchTextWatcher;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v0, p1, Lcom/hughes/android/dictionary/DictionaryActivity;->searchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->onSearchTextChange(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
