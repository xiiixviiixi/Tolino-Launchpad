.class Lde/telekom/epub/ui/activities/NativeReaderActivity$25;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectDictionaryRow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 2

    .line 1742
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$25;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 1744
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$25;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->closeFontDialog()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 1745
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$25;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$25$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$25$1;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$25;)V

    const-wide/16 v1, 0xdc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1748
    return-void
.end method
