.class public final enum Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;
.super Ljava/lang/Enum;
.source "ChangeIluminationFunctionality.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Actions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

.field public static final enum BRIGHTER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

.field public static final enum COLDER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

.field public static final enum DARKER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

.field public static final enum WARMER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 24
    new-instance v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    const-string v1, "BRIGHTER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->BRIGHTER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    new-instance v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    const-string v1, "DARKER"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->DARKER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    new-instance v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    const-string v1, "COLDER"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->COLDER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    new-instance v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    const-string v1, "WARMER"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->WARMER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    .line 23
    sget-object v6, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->BRIGHTER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->DARKER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->COLDER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->$VALUES:[Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;
    .locals 1

    .line 23
    sget-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->$VALUES:[Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    invoke-virtual {v0}, [Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    return-object v0
.end method
