.class Lcom/hughes/android/dictionary/DictionaryActivity$7;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 854
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$7;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 858
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$7;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->onLanguageButtonLongClick(Landroid/content/Context;)V

    const/4 p1, 0x1

    return p1
.end method
