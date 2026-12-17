.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(ZLde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;Landroid/app/Activity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;->f$0:Z

    iput-object p2, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;->f$1:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    iput-object p3, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;->f$2:Landroid/app/Activity;

    iput-boolean p4, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;->f$3:Z

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 4

    iget-boolean v0, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;->f$0:Z

    iget-object v1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;->f$1:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    iget-object v2, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;->f$2:Landroid/app/Activity;

    iget-boolean v3, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;->f$3:Z

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$null$1(ZLde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;Landroid/app/Activity;Z)Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    move-result-object v0

    return-object v0
.end method
