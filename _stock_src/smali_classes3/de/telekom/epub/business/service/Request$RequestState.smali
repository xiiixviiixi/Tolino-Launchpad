.class public final enum Lde/telekom/epub/business/service/Request$RequestState;
.super Ljava/lang/Enum;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/service/Request;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RequestState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/service/Request$RequestState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/service/Request$RequestState;

.field public static final enum STATE_FAILED:Lde/telekom/epub/business/service/Request$RequestState;

.field public static final enum STATE_PENDING:Lde/telekom/epub/business/service/Request$RequestState;

.field public static final enum STATE_SUCCEDED:Lde/telekom/epub/business/service/Request$RequestState;


# instance fields
.field private final intValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 15
    new-instance v0, Lde/telekom/epub/business/service/Request$RequestState;

    const-string v1, "STATE_PENDING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lde/telekom/epub/business/service/Request$RequestState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_PENDING:Lde/telekom/epub/business/service/Request$RequestState;

    new-instance v0, Lde/telekom/epub/business/service/Request$RequestState;

    const-string v1, "STATE_SUCCEDED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lde/telekom/epub/business/service/Request$RequestState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_SUCCEDED:Lde/telekom/epub/business/service/Request$RequestState;

    new-instance v0, Lde/telekom/epub/business/service/Request$RequestState;

    const-string v1, "STATE_FAILED"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v4}, Lde/telekom/epub/business/service/Request$RequestState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_FAILED:Lde/telekom/epub/business/service/Request$RequestState;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/business/service/Request$RequestState;

    .line 14
    sget-object v5, Lde/telekom/epub/business/service/Request$RequestState;->STATE_PENDING:Lde/telekom/epub/business/service/Request$RequestState;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/business/service/Request$RequestState;->STATE_SUCCEDED:Lde/telekom/epub/business/service/Request$RequestState;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/business/service/Request$RequestState;->$VALUES:[Lde/telekom/epub/business/service/Request$RequestState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 35
    iput p3, p0, Lde/telekom/epub/business/service/Request$RequestState;->intValue:I

    return-void
.end method

.method public static fromInt(I)Lde/telekom/epub/business/service/Request$RequestState;
    .locals 3

    .line 19
    sget-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_PENDING:Lde/telekom/epub/business/service/Request$RequestState;

    iget v1, v0, Lde/telekom/epub/business/service/Request$RequestState;->intValue:I

    if-ne p0, v1, :cond_0

    goto :goto_0

    .line 21
    :cond_0
    sget-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_SUCCEDED:Lde/telekom/epub/business/service/Request$RequestState;

    iget v1, v0, Lde/telekom/epub/business/service/Request$RequestState;->intValue:I

    if-ne p0, v1, :cond_1

    goto :goto_0

    .line 23
    :cond_1
    sget-object v0, Lde/telekom/epub/business/service/Request$RequestState;->STATE_FAILED:Lde/telekom/epub/business/service/Request$RequestState;

    iget v1, v0, Lde/telekom/epub/business/service/Request$RequestState;->intValue:I

    if-ne p0, v1, :cond_2

    :goto_0
    return-object v0

    .line 26
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Enum type for value>>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "<< does not exist"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/service/Request$RequestState;
    .locals 1

    .line 14
    const-class v0, Lde/telekom/epub/business/service/Request$RequestState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/service/Request$RequestState;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/service/Request$RequestState;
    .locals 1

    .line 14
    sget-object v0, Lde/telekom/epub/business/service/Request$RequestState;->$VALUES:[Lde/telekom/epub/business/service/Request$RequestState;

    invoke-virtual {v0}, [Lde/telekom/epub/business/service/Request$RequestState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/service/Request$RequestState;

    return-object v0
.end method


# virtual methods
.method public getIntValue()I
    .locals 1

    .line 40
    iget v0, p0, Lde/telekom/epub/business/service/Request$RequestState;->intValue:I

    return v0
.end method
