.class final enum Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;
.super Ljava/lang/Enum;
.source "AuthenticationResponseParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Element"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

.field public static final enum logoffurl:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 29
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    const-string v1, "logoffurl"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->logoffurl:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    const/4 v1, 0x1

    new-array v1, v1, [Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    aput-object v0, v1, v2

    .line 27
    sput-object v1, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;
    .locals 1

    .line 27
    const-class v0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;
    .locals 1

    .line 27
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->$VALUES:[Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    invoke-virtual {v0}, [Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    return-object v0
.end method
