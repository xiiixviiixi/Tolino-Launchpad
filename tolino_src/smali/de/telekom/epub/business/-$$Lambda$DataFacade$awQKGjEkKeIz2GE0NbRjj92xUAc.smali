.class public final synthetic Lde/telekom/epub/business/-$$Lambda$DataFacade$awQKGjEkKeIz2GE0NbRjj92xUAc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/persistence/db/RoomDbHelper;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/persistence/db/RoomDbHelper;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$DataFacade$awQKGjEkKeIz2GE0NbRjj92xUAc;->f$0:Lde/telekom/epub/persistence/db/RoomDbHelper;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$DataFacade$awQKGjEkKeIz2GE0NbRjj92xUAc;->f$0:Lde/telekom/epub/persistence/db/RoomDbHelper;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Lde/telekom/epub/business/DataFacade;->lambda$clearSkotiRoomDatabases$0(Lde/telekom/epub/persistence/db/RoomDbHelper;Ljava/lang/Integer;)Lio/reactivex/rxjava3/core/MaybeSource;

    move-result-object p1

    return-object p1
.end method
