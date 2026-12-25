.class Lde/telekom/epub/ui/activities/NativeReaderActivity$5;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->postError(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 765
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 768
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_20

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    if-eq v0, v1, :cond_13

    goto :goto_20

    .line 769
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->hideLoading()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$3100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 770
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$5;->val$message:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->showError(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$3200(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)V

    .line 771
    return-void

    .line 768
    :cond_20
    :goto_20
    return-void
.end method
