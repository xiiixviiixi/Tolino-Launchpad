.class Lde/telekom/epub/ui/game2048/Game2048Header$2;
.super Landroid/content/BroadcastReceiver;
.source "Game2048Header.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/game2048/Game2048Header;->registerStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/game2048/Game2048Header;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/game2048/Game2048Header;)V
    .registers 2

    .line 73
    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Header$2;->this$0:Lde/telekom/epub/ui/game2048/Game2048Header;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 76
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Header$2;->this$0:Lde/telekom/epub/ui/game2048/Game2048Header;

    # invokes: Lde/telekom/epub/ui/game2048/Game2048Header;->updateStatusIcons()V
    invoke-static {p1}, Lde/telekom/epub/ui/game2048/Game2048Header;->access$100(Lde/telekom/epub/ui/game2048/Game2048Header;)V

    .line 77
    return-void
.end method
