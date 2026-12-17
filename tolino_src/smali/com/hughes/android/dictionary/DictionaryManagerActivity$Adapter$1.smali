.class Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter$1;
.super Ljava/lang/Object;
.source "DictionaryManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;I)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter$1;->this$1:Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    iput p2, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 146
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter$1;->this$1:Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;

    iget-object p1, p1, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$Adapter$1;->val$position:I

    invoke-static {p1, v0}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->access$000(Lcom/hughes/android/dictionary/DictionaryManagerActivity;I)V

    return-void
.end method
