.class public final enum Lde/telekom/epub/business/hotspot/wispr/MessageType;
.super Ljava/lang/Enum;
.source "MessageType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/hotspot/wispr/MessageType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/hotspot/wispr/MessageType;

.field public static final enum AuthenticationResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

.field public static final enum LogoffResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

.field public static final enum RedirectResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;


# instance fields
.field private mCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 19
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;

    const-string v1, "RedirectResponse"

    const/4 v2, 0x0

    const/16 v3, 0x64

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/business/hotspot/wispr/MessageType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;->RedirectResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

    .line 22
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;

    const-string v1, "AuthenticationResponse"

    const/4 v3, 0x1

    const/16 v4, 0x78

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/business/hotspot/wispr/MessageType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;->AuthenticationResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

    .line 25
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;

    const-string v1, "LogoffResponse"

    const/4 v4, 0x2

    const/16 v5, 0x82

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/business/hotspot/wispr/MessageType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;->LogoffResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/business/hotspot/wispr/MessageType;

    .line 16
    sget-object v5, Lde/telekom/epub/business/hotspot/wispr/MessageType;->RedirectResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/business/hotspot/wispr/MessageType;->AuthenticationResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/business/hotspot/wispr/MessageType;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/MessageType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 38
    iput p3, p0, Lde/telekom/epub/business/hotspot/wispr/MessageType;->mCode:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/MessageType;
    .locals 1

    .line 16
    const-class v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/hotspot/wispr/MessageType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/hotspot/wispr/MessageType;
    .locals 1

    .line 16
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/MessageType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/hotspot/wispr/MessageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/hotspot/wispr/MessageType;

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 48
    iget v0, p0, Lde/telekom/epub/business/hotspot/wispr/MessageType;->mCode:I

    return v0
.end method
