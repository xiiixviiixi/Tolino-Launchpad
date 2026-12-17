.class final enum Lde/telekom/epub/business/BookFileTracker$EventType;
.super Ljava/lang/Enum;
.source "BookFileTracker.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/BookFileTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "EventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/BookFileTracker$EventType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0004\u0008\u0082\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "Lde/telekom/epub/business/BookFileTracker$EventType;",
        "",
        "(Ljava/lang/String;I)V",
        "ADD",
        "DELETE",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/BookFileTracker$EventType;

.field public static final enum ADD:Lde/telekom/epub/business/BookFileTracker$EventType;

.field public static final enum DELETE:Lde/telekom/epub/business/BookFileTracker$EventType;


# direct methods
.method private static final synthetic $values()[Lde/telekom/epub/business/BookFileTracker$EventType;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lde/telekom/epub/business/BookFileTracker$EventType;

    sget-object v1, Lde/telekom/epub/business/BookFileTracker$EventType;->ADD:Lde/telekom/epub/business/BookFileTracker$EventType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lde/telekom/epub/business/BookFileTracker$EventType;->DELETE:Lde/telekom/epub/business/BookFileTracker$EventType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 152
    new-instance v0, Lde/telekom/epub/business/BookFileTracker$EventType;

    const-string v1, "ADD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/BookFileTracker$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/BookFileTracker$EventType;->ADD:Lde/telekom/epub/business/BookFileTracker$EventType;

    new-instance v0, Lde/telekom/epub/business/BookFileTracker$EventType;

    const-string v1, "DELETE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/BookFileTracker$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/BookFileTracker$EventType;->DELETE:Lde/telekom/epub/business/BookFileTracker$EventType;

    invoke-static {}, Lde/telekom/epub/business/BookFileTracker$EventType;->$values()[Lde/telekom/epub/business/BookFileTracker$EventType;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/BookFileTracker$EventType;->$VALUES:[Lde/telekom/epub/business/BookFileTracker$EventType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 151
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/BookFileTracker$EventType;
    .locals 1

    const-class v0, Lde/telekom/epub/business/BookFileTracker$EventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/BookFileTracker$EventType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/BookFileTracker$EventType;
    .locals 1

    sget-object v0, Lde/telekom/epub/business/BookFileTracker$EventType;->$VALUES:[Lde/telekom/epub/business/BookFileTracker$EventType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/BookFileTracker$EventType;

    return-object v0
.end method
