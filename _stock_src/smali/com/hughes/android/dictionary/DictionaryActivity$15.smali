.class Lcom/hughes/android/dictionary/DictionaryActivity$15;
.super Lcom/hughes/android/util/IntentLauncher;
.source "DictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->onLanguageButtonLongClick(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Landroid/content/Context;Landroid/content/Intent;Landroid/app/Dialog;)V
    .locals 0

    .line 1063
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$15;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iput-object p4, p0, Lcom/hughes/android/dictionary/DictionaryActivity$15;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0, p2, p3}, Lcom/hughes/android/util/IntentLauncher;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method protected onGo()V
    .locals 1

    .line 1067
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$15;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1068
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$15;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->finish()V

    return-void
.end method
