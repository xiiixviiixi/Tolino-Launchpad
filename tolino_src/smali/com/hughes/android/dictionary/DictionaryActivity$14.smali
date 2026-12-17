.class Lcom/hughes/android/dictionary/DictionaryActivity$14;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z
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

    .line 973
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$14;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 977
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$14;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-static {}, Lcom/hughes/android/dictionary/DictionaryManagerActivity;->getLaunchIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->startActivity(Landroid/content/Intent;)V

    .line 978
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$14;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/DictionaryActivity;->finish()V

    const/4 p1, 0x0

    return p1
.end method
