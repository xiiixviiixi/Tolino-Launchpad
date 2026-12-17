.class public final enum Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;
.super Ljava/lang/Enum;
.source "TableRemoteStrings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/persistence/db/TableRemoteStrings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RemoteStringKey"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

.field public static final enum ACTIVATION_ADVANTAGES:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

.field public static final enum SUPPORT_CONTACT:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

.field public static final enum UPDATE_CHANGE_LOG:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

.field public static final enum UPDATE_RESET_MESSAGE:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;


# instance fields
.field private final stringValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 23
    new-instance v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    const-string v1, "UPDATE_CHANGE_LOG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_CHANGE_LOG:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    .line 29
    new-instance v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    const-string v1, "UPDATE_RESET_MESSAGE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v1}, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_RESET_MESSAGE:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    .line 35
    new-instance v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    const-string v1, "ACTIVATION_ADVANTAGES"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v1}, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->ACTIVATION_ADVANTAGES:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    .line 39
    new-instance v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    const-string v1, "SUPPORT_CONTACT"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v1}, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->SUPPORT_CONTACT:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    .line 17
    sget-object v6, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_CHANGE_LOG:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_RESET_MESSAGE:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->ACTIVATION_ADVANTAGES:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->$VALUES:[Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 45
    iput-object p3, p0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->stringValue:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;
    .locals 1

    .line 17
    const-class v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;
    .locals 1

    .line 17
    sget-object v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->$VALUES:[Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    invoke-virtual {v0}, [Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    return-object v0
.end method


# virtual methods
.method public getStringValue()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->stringValue:Ljava/lang/String;

    return-object v0
.end method
