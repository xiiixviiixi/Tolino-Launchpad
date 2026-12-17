.class Lde/telekom/epub/reader/ReaderActivity$7$1;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity$7;->handleCalculatedOrientation(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field rotationDialog:Landroid/app/Dialog;

.field final synthetic this$1:Lde/telekom/epub/reader/ReaderActivity$7;

.field final synthetic val$newScreenOrientation:I


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderActivity$7;I)V
    .locals 0

    .line 239
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->this$1:Lde/telekom/epub/reader/ReaderActivity$7;

    iput p2, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->val$newScreenOrientation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public killDialog()V
    .locals 1

    .line 265
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->this$1:Lde/telekom/epub/reader/ReaderActivity$7;

    iget-object v0, v0, Lde/telekom/epub/reader/ReaderActivity$7;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/reader/ReaderActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 266
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 267
    iput-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method public onDialogClick()V
    .locals 2

    .line 258
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 259
    iput-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    .line 260
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->this$1:Lde/telekom/epub/reader/ReaderActivity$7;

    iget-object v0, v0, Lde/telekom/epub/reader/ReaderActivity$7;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderActivity;->access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->val$newScreenOrientation:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/ReaderPresenter;->handleNewOrientationDialogClicked(I)V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 1

    .line 244
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 246
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 248
    iput-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    .line 250
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    .line 251
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->this$1:Lde/telekom/epub/reader/ReaderActivity$7;

    iget-object p1, p1, Lde/telekom/epub/reader/ReaderActivity$7;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/reader/ReaderActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 252
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$7$1;->rotationDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method
