.class public final enum Lde/telekom/epub/business/beans/BeanComment$CommentColor;
.super Ljava/lang/Enum;
.source "BeanComment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/beans/BeanComment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CommentColor"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/business/beans/BeanComment$CommentColor;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/business/beans/BeanComment$CommentColor;

.field public static final enum BLUE:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

.field public static final enum GREEN:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

.field public static final enum MAGENTA:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

.field public static final enum ORANGE:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

.field public static final enum YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;


# instance fields
.field private final hexColor:Ljava/lang/String;

.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 57
    new-instance v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    const-string v1, "YELLOW"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "0xCCCCCC"

    invoke-direct {v0, v1, v2, v3, v4}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    .line 62
    new-instance v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    const-string v1, "MAGENTA"

    const/4 v4, 0x2

    const-string v5, "0xA5A5A5"

    invoke-direct {v0, v1, v3, v4, v5}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->MAGENTA:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    .line 67
    new-instance v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    const-string v1, "ORANGE"

    const/4 v6, 0x3

    invoke-direct {v0, v1, v4, v6, v5}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->ORANGE:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    .line 72
    new-instance v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    const-string v1, "BLUE"

    const/4 v7, 0x4

    invoke-direct {v0, v1, v6, v7, v5}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->BLUE:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    .line 77
    new-instance v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    const-string v1, "GREEN"

    const/4 v8, 0x5

    invoke-direct {v0, v1, v7, v8, v5}, Lde/telekom/epub/business/beans/BeanComment$CommentColor;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->GREEN:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    new-array v1, v8, [Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    .line 52
    sget-object v5, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->MAGENTA:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->ORANGE:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->BLUE:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    aput-object v2, v1, v6

    aput-object v0, v1, v7

    sput-object v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->$VALUES:[Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 108
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 109
    iput p3, p0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->id:I

    .line 110
    iput-object p4, p0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->hexColor:Ljava/lang/String;

    return-void
.end method

.method public static getById(I)Lde/telekom/epub/business/beans/BeanComment$CommentColor;
    .locals 3

    .line 88
    sget-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->YELLOW:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    iget v1, v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->id:I

    if-ne p0, v1, :cond_0

    goto :goto_1

    .line 90
    :cond_0
    sget-object v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->MAGENTA:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    iget v2, v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->id:I

    if-ne p0, v2, :cond_1

    :goto_0
    move-object v0, v1

    goto :goto_1

    .line 92
    :cond_1
    sget-object v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->ORANGE:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    iget v2, v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->id:I

    if-ne p0, v2, :cond_2

    goto :goto_0

    .line 94
    :cond_2
    sget-object v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->BLUE:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    iget v2, v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->id:I

    if-ne p0, v2, :cond_3

    goto :goto_0

    .line 96
    :cond_3
    sget-object v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->GREEN:Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    iget v2, v1, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->id:I

    if-ne p0, v2, :cond_4

    goto :goto_0

    :cond_4
    :goto_1
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanComment$CommentColor;
    .locals 1

    .line 52
    const-class v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/business/beans/BeanComment$CommentColor;
    .locals 1

    .line 52
    sget-object v0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->$VALUES:[Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    invoke-virtual {v0}, [Lde/telekom/epub/business/beans/BeanComment$CommentColor;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/business/beans/BeanComment$CommentColor;

    return-object v0
.end method


# virtual methods
.method public final getHexColor()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->hexColor:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()I
    .locals 1

    .line 130
    iget v0, p0, Lde/telekom/epub/business/beans/BeanComment$CommentColor;->id:I

    return v0
.end method
