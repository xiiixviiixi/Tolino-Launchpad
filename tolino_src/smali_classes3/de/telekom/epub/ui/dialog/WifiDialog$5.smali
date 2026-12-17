.class Lde/telekom/epub/ui/dialog/WifiDialog$5;
.super Landroid/os/CountDownTimer;
.source "WifiDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/WifiDialog;->startWPSTimeout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/WifiDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog;JJ)V
    .locals 0

    .line 858
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$5;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 863
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog$5;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$600(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method
