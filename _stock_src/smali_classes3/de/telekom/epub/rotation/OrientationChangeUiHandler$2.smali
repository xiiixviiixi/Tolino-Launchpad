.class Lde/telekom/epub/rotation/OrientationChangeUiHandler$2;
.super Ljava/lang/Object;
.source "OrientationChangeUiHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/rotation/OrientationChangeUiHandler;->startDialogSelfDestructionTimer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/rotation/OrientationChangeUiHandler;


# direct methods
.method constructor <init>(Lde/telekom/epub/rotation/OrientationChangeUiHandler;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/rotation/OrientationChangeUiHandler$2;->this$0:Lde/telekom/epub/rotation/OrientationChangeUiHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 42
    iget-object v0, p0, Lde/telekom/epub/rotation/OrientationChangeUiHandler$2;->this$0:Lde/telekom/epub/rotation/OrientationChangeUiHandler;

    invoke-static {v0}, Lde/telekom/epub/rotation/OrientationChangeUiHandler;->access$000(Lde/telekom/epub/rotation/OrientationChangeUiHandler;)Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;->killDialog()V

    return-void
.end method
