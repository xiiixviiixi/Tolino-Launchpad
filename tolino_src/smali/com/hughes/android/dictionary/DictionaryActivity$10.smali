.class Lcom/hughes/android/dictionary/DictionaryActivity$10;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

.field final synthetic val$row:Lcom/hughes/android/dictionary/engine/RowBase;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity;Lcom/hughes/android/dictionary/engine/RowBase;)V
    .locals 0

    .line 921
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$10;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$10;->val$row:Lcom/hughes/android/dictionary/engine/RowBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 925
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$10;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$10;->val$row:Lcom/hughes/android/dictionary/engine/RowBase;

    invoke-virtual {p1, v0}, Lcom/hughes/android/dictionary/DictionaryActivity;->onAppendToWordList(Lcom/hughes/android/dictionary/engine/RowBase;)V

    const/4 p1, 0x0

    return p1
.end method
