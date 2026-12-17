.class public final enum Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;
.super Ljava/lang/Enum;
.source "ErrCodes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/rxnet/ErrCodes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SKOTI"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

.field public static final enum ACKNOWLEDGE:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

.field public static final enum DEVICE_LIMIT_REACHED:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

.field public static final enum INCORRECT_INPUT_PAYLOAD:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

.field public static final enum INVALID_AUTH_KEY:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

.field public static final enum ITEM_NOT_FOUND:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

.field public static final enum OK:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

.field public static final enum SERVER_ERROR:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 6
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    const-string v1, "OK"

    const/4 v2, 0x0

    const/16 v3, 0xc8

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->OK:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    .line 7
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    const-string v1, "ACKNOWLEDGE"

    const/4 v3, 0x1

    const/16 v4, 0xcc

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->ACKNOWLEDGE:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    .line 8
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    const-string v1, "INCORRECT_INPUT_PAYLOAD"

    const/4 v4, 0x2

    const/16 v5, 0x190

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->INCORRECT_INPUT_PAYLOAD:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    .line 9
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    const-string v1, "INVALID_AUTH_KEY"

    const/4 v5, 0x3

    const/16 v6, 0x191

    invoke-direct {v0, v1, v5, v6}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->INVALID_AUTH_KEY:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    .line 10
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    const-string v1, "ITEM_NOT_FOUND"

    const/4 v6, 0x4

    const/16 v7, 0x194

    invoke-direct {v0, v1, v6, v7}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->ITEM_NOT_FOUND:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    .line 11
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    const-string v1, "DEVICE_LIMIT_REACHED"

    const/4 v7, 0x5

    const/16 v8, 0x1a6

    invoke-direct {v0, v1, v7, v8}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->DEVICE_LIMIT_REACHED:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    .line 12
    new-instance v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    const-string v1, "SERVER_ERROR"

    const/4 v8, 0x6

    const/16 v9, 0x1f4

    invoke-direct {v0, v1, v8, v9}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->SERVER_ERROR:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    const/4 v1, 0x7

    new-array v1, v1, [Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    .line 5
    sget-object v9, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->OK:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    aput-object v9, v1, v2

    sget-object v2, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->ACKNOWLEDGE:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->INCORRECT_INPUT_PAYLOAD:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->INVALID_AUTH_KEY:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->ITEM_NOT_FOUND:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->DEVICE_LIMIT_REACHED:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    aput-object v2, v1, v7

    aput-object v0, v1, v8

    sput-object v1, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->$VALUES:[Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    iput p3, p0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;
    .locals 1

    .line 5
    const-class v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;
    .locals 1

    .line 5
    sget-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->$VALUES:[Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    invoke-virtual {v0}, [Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 20
    iget v0, p0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->value:I

    return v0
.end method
