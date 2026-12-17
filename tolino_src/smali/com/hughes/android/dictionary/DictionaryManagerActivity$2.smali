.class Lcom/hughes/android/dictionary/DictionaryManagerActivity$2;
.super Ljava/lang/Object;
.source "DictionaryManagerActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryManagerActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 216
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$2;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 220
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryManagerActivity$2;->this$0:Lcom/hughes/android/dictionary/DictionaryManagerActivity;

    invoke-static {p1, p3}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->access$000(Lcom/hughes/android/dictionary/DictionaryManagerActivity;I)V

    return-void
.end method
