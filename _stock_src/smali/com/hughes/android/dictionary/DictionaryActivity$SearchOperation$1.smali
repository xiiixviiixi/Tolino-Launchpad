.class Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation$1;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation$1;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 387
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation$1;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation$1;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;

    invoke-static {v0, v1}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$200(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/DictionaryActivity$SearchOperation;)V

    return-void
.end method
