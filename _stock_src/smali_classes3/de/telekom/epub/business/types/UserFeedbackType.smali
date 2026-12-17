.class public abstract enum Lde/telekom/epub/business/types/UserFeedbackType;
.super Ljava/lang/Enum;
.source "UserFeedbackType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/types/UserFeedbackType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/types/UserFeedbackType;

.field public static final enum UserFeedback:Lde/telekom/epub/business/types/UserFeedbackType;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 13
    new-instance v0, Lde/telekom/epub/business/types/UserFeedbackType$1;

    const-string v1, "UserFeedback"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/types/UserFeedbackType$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/business/types/UserFeedbackType;->UserFeedback:Lde/telekom/epub/business/types/UserFeedbackType;

    const/4 v1, 0x1

    new-array v1, v1, [Lde/telekom/epub/business/types/UserFeedbackType;

    aput-object v0, v1, v2

    .line 8
    sput-object v1, Lde/telekom/epub/business/types/UserFeedbackType;->$VALUES:[Lde/telekom/epub/business/types/UserFeedbackType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILde/telekom/epub/business/types/UserFeedbackType$1;)V
    .locals 0

    .line 8
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/types/UserFeedbackType;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/types/UserFeedbackType;
    .locals 1

    .line 8
    const-class v0, Lde/telekom/epub/business/types/UserFeedbackType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/types/UserFeedbackType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/types/UserFeedbackType;
    .locals 1

    .line 8
    sget-object v0, Lde/telekom/epub/business/types/UserFeedbackType;->$VALUES:[Lde/telekom/epub/business/types/UserFeedbackType;

    invoke-virtual {v0}, [Lde/telekom/epub/business/types/UserFeedbackType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/types/UserFeedbackType;

    return-object v0
.end method


# virtual methods
.method public abstract toInt()I
.end method
