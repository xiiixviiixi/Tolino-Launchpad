.class public Lde/telekom/epub/ui/dialog/TelekomReaderDialog;
.super Landroid/app/Dialog;
.source "TelekomReaderDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;
    }
.end annotation


# instance fields
.field private onKeyListener:Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onKeyListener:Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onKeyListener:Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onKeyListener:Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 51
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_GSENSOR_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 52
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dispatchKeyEvent  event = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TelekomReaderDialog"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0xc3

    if-eq v0, v1, :cond_1

    const/16 v1, 0xc4

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 p1, 0x1

    return p1

    .line 60
    :cond_2
    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 66
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onKeyListener:Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;

    if-eqz v0, :cond_1

    .line 68
    invoke-interface {v0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;->onPressedHomeButton()V

    return v1

    .line 72
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public setOnKeyListener(Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onKeyListener:Lde/telekom/epub/ui/dialog/TelekomReaderDialog$OnKeyListener;

    return-void
.end method
