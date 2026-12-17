.class Lcom/hughes/android/dictionary/DictionaryManagerActivity$3$1;
.super Ljava/lang/Object;
.source "DictionaryManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3$1;->this$1:Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 252
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3$1;->this$1:Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3$1;->this$1:Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;

    iget-object v1, v1, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    new-instance v2, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3$1;->this$1:Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;

    iget-object v3, v3, Lcom/hughes/android/dictionary/DictionaryManagerActivity$3;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    invoke-direct {v2, v3}, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;-><init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity;)V

    iput-object v2, v1, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->adapter:Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    invoke-virtual {v0, v2}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method
