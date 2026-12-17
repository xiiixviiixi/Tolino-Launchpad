.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$0kqG5tNpeZ8tHz3G078lmZa1jG0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/utils/wifi/WifiReceiver;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/utils/wifi/WifiReceiver;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$0kqG5tNpeZ8tHz3G078lmZa1jG0;->f$0:Lde/telekom/epub/utils/wifi/WifiReceiver;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$0kqG5tNpeZ8tHz3G078lmZa1jG0;->f$0:Lde/telekom/epub/utils/wifi/WifiReceiver;

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->lambda$onNetworkStateChangedAction$0$WifiReceiver()V

    return-void
.end method
