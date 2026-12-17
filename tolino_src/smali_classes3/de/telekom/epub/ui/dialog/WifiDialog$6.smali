.class Lde/telekom/epub/ui/dialog/WifiDialog$6;
.super Landroid/net/wifi/WifiManager$WpsCallback;
.source "WifiDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/WifiDialog;->startWPS()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/WifiDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog;)V
    .locals 0

    .line 926
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$6;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-direct {p0}, Landroid/net/wifi/WifiManager$WpsCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(I)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 938
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "onFailed: %s"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 939
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$6;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$600(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    return-void
.end method

.method public onStarted(Ljava/lang/String;)V
    .locals 1

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "onStarted: "

    .line 929
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onSucceeded()V
    .locals 0

    return-void
.end method
