.class Lcom/hughes/android/dictionary/DictionaryActivity$16$1;
.super Lcom/hughes/android/util/IntentLauncher;
.source "DictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity$16;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hughes/android/dictionary/DictionaryActivity$16;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity$16;Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 1114
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16$1;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$16;

    invoke-direct {p0, p2, p3}, Lcom/hughes/android/util/IntentLauncher;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method protected onGo()V
    .locals 1

    .line 1118
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16$1;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$16;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 1119
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$16$1;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$16;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$16;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->finish()V

    return-void
.end method
