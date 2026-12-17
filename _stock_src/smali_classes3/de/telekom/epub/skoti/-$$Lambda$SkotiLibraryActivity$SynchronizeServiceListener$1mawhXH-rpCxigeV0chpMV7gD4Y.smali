.class public final synthetic Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$1mawhXH-rpCxigeV0chpMV7gD4Y;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;

.field public final synthetic f$1:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$1mawhXH-rpCxigeV0chpMV7gD4Y;->f$0:Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;

    iput-object p2, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$1mawhXH-rpCxigeV0chpMV7gD4Y;->f$1:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$1mawhXH-rpCxigeV0chpMV7gD4Y;->f$0:Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;

    iget-object v1, p0, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$SynchronizeServiceListener$1mawhXH-rpCxigeV0chpMV7gD4Y;->f$1:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;->lambda$onCallFailed$0$SkotiLibraryActivity$SynchronizeServiceListener(Ljava/lang/Throwable;)V

    return-void
.end method
