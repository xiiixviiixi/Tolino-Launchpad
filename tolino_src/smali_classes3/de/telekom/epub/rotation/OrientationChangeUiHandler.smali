.class public Lde/telekom/epub/rotation/OrientationChangeUiHandler;
.super Ljava/lang/Object;
.source "OrientationChangeUiHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;
    }
.end annotation


# static fields
.field private static final ROTATION_DIALOG_SHOWTIME:I = 0x1068


# instance fields
.field private final context:Landroid/content/Context;

.field private final view:Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->context:Landroid/content/Context;

    .line 20
    iput-object p2, p0, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->view:Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/rotation/OrientationChangeUiHandler;)Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;
    .locals 0

    .line 11
    iget-object p0, p0, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->view:Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;

    return-object p0
.end method

.method private getRotationDialog(Landroid/content/Context;)Landroid/app/Dialog;
    .locals 2

    .line 29
    new-instance v0, Lde/telekom/epub/rotation/OrientationChangeDialog;

    new-instance v1, Lde/telekom/epub/rotation/OrientationChangeUiHandler$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/rotation/OrientationChangeUiHandler$1;-><init>(Lde/telekom/epub/rotation/OrientationChangeUiHandler;)V

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/rotation/OrientationChangeDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/rotation/OrientationChangeDialog$DialogImageClickedListener;)V

    return-object v0
.end method

.method private startDialogSelfDestructionTimer()V
    .locals 4

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/rotation/OrientationChangeUiHandler$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/rotation/OrientationChangeUiHandler$2;-><init>(Lde/telekom/epub/rotation/OrientationChangeUiHandler;)V

    const-wide/16 v2, 0x1068

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public handle()V
    .locals 2

    .line 24
    iget-object v0, p0, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->view:Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;

    iget-object v1, p0, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->context:Landroid/content/Context;

    invoke-direct {p0, v1}, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->getRotationDialog(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;->showDialog(Landroid/app/Dialog;)V

    .line 25
    invoke-direct {p0}, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->startDialogSelfDestructionTimer()V

    return-void
.end method
