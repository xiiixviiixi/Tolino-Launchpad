.class Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;
.super Ljava/lang/Object;
.source "DictionaryManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryManagerActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 245
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->uiHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    return-void

    .line 248
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->uiHandler:Landroid/os/Handler;

    new-instance v1, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3$1;

    invoke-direct {v1, p0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3$1;-><init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
