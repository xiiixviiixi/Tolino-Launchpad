.class public final enum Lnet/oauth/ParameterStyle;
.super Ljava/lang/Enum;
.source "ParameterStyle.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/oauth/ParameterStyle;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTHORIZATION_HEADER:Lnet/oauth/ParameterStyle;

.field public static final enum BODY:Lnet/oauth/ParameterStyle;

.field private static final synthetic ENUM$VALUES:[Lnet/oauth/ParameterStyle;

.field public static final enum QUERY_STRING:Lnet/oauth/ParameterStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 17
    new-instance v0, Lnet/oauth/ParameterStyle;

    const-string v1, "AUTHORIZATION_HEADER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lnet/oauth/ParameterStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/oauth/ParameterStyle;->AUTHORIZATION_HEADER:Lnet/oauth/ParameterStyle;

    .line 23
    new-instance v0, Lnet/oauth/ParameterStyle;

    const-string v1, "BODY"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lnet/oauth/ParameterStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/oauth/ParameterStyle;->BODY:Lnet/oauth/ParameterStyle;

    .line 26
    new-instance v0, Lnet/oauth/ParameterStyle;

    const-string v1, "QUERY_STRING"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lnet/oauth/ParameterStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/oauth/ParameterStyle;->QUERY_STRING:Lnet/oauth/ParameterStyle;

    const/4 v1, 0x3

    new-array v1, v1, [Lnet/oauth/ParameterStyle;

    .line 9
    sget-object v5, Lnet/oauth/ParameterStyle;->AUTHORIZATION_HEADER:Lnet/oauth/ParameterStyle;

    aput-object v5, v1, v2

    sget-object v2, Lnet/oauth/ParameterStyle;->BODY:Lnet/oauth/ParameterStyle;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lnet/oauth/ParameterStyle;->ENUM$VALUES:[Lnet/oauth/ParameterStyle;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/oauth/ParameterStyle;
    .locals 1

    .line 1
    const-class v0, Lnet/oauth/ParameterStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/oauth/ParameterStyle;

    return-object p0
.end method

.method public static values()[Lnet/oauth/ParameterStyle;
    .locals 4

    .line 1
    sget-object v0, Lnet/oauth/ParameterStyle;->ENUM$VALUES:[Lnet/oauth/ParameterStyle;

    array-length v1, v0

    new-array v2, v1, [Lnet/oauth/ParameterStyle;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
