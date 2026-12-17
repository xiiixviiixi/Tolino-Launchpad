.class public final synthetic Lde/telekom/epub/ui/dialog/-$$Lambda$m2X1vyl4CqU37U8_DU_3lIVbTkU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Ltimber/log/Timber$Forest;


# direct methods
.method public synthetic constructor <init>(Ltimber/log/Timber$Forest;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$m2X1vyl4CqU37U8_DU_3lIVbTkU;->f$0:Ltimber/log/Timber$Forest;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/-$$Lambda$m2X1vyl4CqU37U8_DU_3lIVbTkU;->f$0:Ltimber/log/Timber$Forest;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, p1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method
