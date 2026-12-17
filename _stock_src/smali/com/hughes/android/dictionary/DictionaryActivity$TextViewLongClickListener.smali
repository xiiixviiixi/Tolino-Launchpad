.class Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextViewLongClickListener"
.end annotation


# instance fields
.field final index:I

.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;


# direct methods
.method private constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;I)V
    .locals 0

    .line 437
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 438
    iput p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;->index:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;ILcom/hughes/android/dictionary/DictionaryActivity$1;)V
    .locals 0

    .line 432
    invoke-direct {p0, p1, p2}, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity;I)V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 444
    check-cast p1, Landroid/widget/TextView;

    .line 445
    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    .line 446
    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    if-ltz v0, :cond_0

    if-ltz v1, :cond_0

    .line 448
    iget-object v2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableText:Ljava/lang/String;

    .line 449
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$TextViewLongClickListener;->index:I

    iput v0, p1, Lcom/hughes/android/dictionary/DictionaryActivity;->selectedSpannableIndex:I

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
