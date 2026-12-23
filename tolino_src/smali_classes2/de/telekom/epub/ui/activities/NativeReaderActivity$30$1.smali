.class Lde/telekom/epub/ui/activities/NativeReaderActivity$30$1;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$30;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$30;)V
    .registers 2

    .line 2065
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$30;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2067
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/app/Dialog;

    move-result-object v0

    .line 2068
    if-eqz v0, :cond_23

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 2069
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$30;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->val$stockListener:Landroid/view/View$OnClickListener;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildFontSelectPage(Landroid/view/View$OnClickListener;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7200(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V

    .line 2070
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$30;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v1, 0x1

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFontSelectHeight(Z)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V

    .line 2072
    :cond_23
    return-void
.end method
