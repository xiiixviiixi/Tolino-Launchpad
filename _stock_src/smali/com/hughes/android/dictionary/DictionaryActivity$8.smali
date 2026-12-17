.class Lcom/hughes/android/dictionary/DictionaryActivity$8;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 865
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$8;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 869
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$8;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->onUpDownButton(Z)V

    return-void
.end method
