.class public final synthetic Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$EQW5cp1MdCzwASstsByfA9ObNaE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$EQW5cp1MdCzwASstsByfA9ObNaE;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$EQW5cp1MdCzwASstsByfA9ObNaE;->f$0:Landroid/content/Context;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->lambda$registerDevicePerformAction$3(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method
