.class Lde/telekom/epub/ui/activities/NativeReaderActivity$19;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->showFontDialog()V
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

    .line 1431
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1433
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/app/Dialog;

    move-result-object v0

    .line 1434
    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 1435
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFontDialogPaddings(Landroid/app/Dialog;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5200(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V

    .line 1436
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectTypographyRows(Landroid/app/Dialog;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5300(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V

    .line 1437
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectDictionaryRow()V
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 1438
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->setupFontSelectPage(Landroid/app/Dialog;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5500(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V

    .line 1439
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->resetFontSelectPage(Landroid/app/Dialog;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5600(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V

    .line 1440
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$19;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyUserFontLabel(Landroid/app/Dialog;)V
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V

    .line 1442
    :cond_2c
    return-void
.end method
