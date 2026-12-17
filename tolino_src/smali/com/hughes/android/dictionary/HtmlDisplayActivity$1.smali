.class Lcom/hughes/android/dictionary/HtmlDisplayActivity$1;
.super Ljava/lang/Object;
.source "HtmlDisplayActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/HtmlDisplayActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/HtmlDisplayActivity;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/HtmlDisplayActivity;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/hughes/android/dictionary/HtmlDisplayActivity$1;->this$0:Lcom/hughes/android/dictionary/HtmlDisplayActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 79
    iget-object p1, p0, Lcom/hughes/android/dictionary/HtmlDisplayActivity$1;->this$0:Lcom/hughes/android/dictionary/HtmlDisplayActivity;

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->finish()V

    return-void
.end method
