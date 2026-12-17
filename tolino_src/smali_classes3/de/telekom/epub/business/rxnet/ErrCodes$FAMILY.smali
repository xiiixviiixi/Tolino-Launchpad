.class public final enum Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;
.super Ljava/lang/Enum;
.source "ErrCodes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/ErrCodes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FAMILY"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

.field public static final enum OK:Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

.field public static final enum SERVER_ERROR:Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 24
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    const-string v1, "OK"

    const/4 v2, 0x0

    const/16 v3, 0xc8

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;->OK:Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    .line 25
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    const-string v1, "SERVER_ERROR"

    const/4 v3, 0x1

    const/16 v4, 0x1f4

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;->SERVER_ERROR:Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    const/4 v1, 0x2

    new-array v1, v1, [Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    .line 23
    sget-object v4, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;->OK:Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    aput-object v4, v1, v2

    aput-object v0, v1, v3

    sput-object v1, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;->$VALUES:[Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 30
    iput p3, p0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;
    .locals 1

    .line 23
    sget-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;->$VALUES:[Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    invoke-virtual {v0}, [Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 34
    iget v0, p0, Lde/telekom/epub/business/rxnet/ErrCodes$FAMILY;->value:I

    return v0
.end method
