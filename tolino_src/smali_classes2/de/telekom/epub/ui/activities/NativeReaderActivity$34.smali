.class Lde/telekom/epub/ui/activities/NativeReaderActivity$34;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->showDictionariesPopup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$info:Lde/telekom/epub/ui/activities/DictionaryStore$Info;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/DictionaryStore$Info;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2353
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->val$info:Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 2355
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->val$info:Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->base:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->val$info:Lde/telekom/epub/ui/activities/DictionaryStore$Info;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->enabled:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/DictionaryStore;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 2356
    iget p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->val$gen:I

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->popupSession:I
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v0

    if-ne p1, v0, :cond_1e

    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$34;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->showDictionariesPopup()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 2357
    :cond_1e
    return-void
.end method
