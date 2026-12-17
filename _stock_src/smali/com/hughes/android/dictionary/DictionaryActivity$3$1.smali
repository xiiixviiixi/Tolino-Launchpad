.class Lcom/hughes/android/dictionary/DictionaryActivity$3$1;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Lcom/hughes/android/dictionary/engine/TransliteratorManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hughes/android/dictionary/DictionaryActivity$3;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity$3;)V
    .locals 0

    .line 776
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$3$1;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTransliteratorReady()V
    .locals 2

    .line 780
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$3$1;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$3;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity;->uiHandler:Landroid/os/Handler;

    new-instance v1, Lcom/hughes/android/dictionary/DictionaryActivity$3$1$1;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/DictionaryActivity$3$1$1;-><init>(Lcom/hughes/android/dictionary/DictionaryActivity$3$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
