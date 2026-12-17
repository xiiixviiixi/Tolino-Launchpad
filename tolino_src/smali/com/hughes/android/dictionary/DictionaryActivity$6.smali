.class Lcom/hughes/android/dictionary/DictionaryActivity$6;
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

    .line 847
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$6;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 851
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$6;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->onLanguageButton()V

    return-void
.end method
