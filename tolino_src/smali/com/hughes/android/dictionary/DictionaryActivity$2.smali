.class Lcom/hughes/android/dictionary/DictionaryActivity$2;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->moveCursorToRight()V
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

    .line 666
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$2;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 670
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$2;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-static {v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->access$400(Lcom/hughes/android/dictionary/DictionaryActivity;)V

    return-void
.end method
