.class Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation$1;
.super Ljava/lang/Object;
.source "TolinoDictionaryInterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation$1;->this$1:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation$1;->this$1:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    iget-object v0, v0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;->this$0:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    iget-object v1, p0, Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation$1;->this$1:Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;

    invoke-static {v0, v1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->access$000(Lcom/hughes/android/dictionary/TolinoDictionaryInterface;Lcom/hughes/android/dictionary/TolinoDictionaryInterface$SearchOperation;)V

    return-void
.end method
