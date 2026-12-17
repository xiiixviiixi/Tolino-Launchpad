.class public final enum Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
.super Ljava/lang/Enum;
.source "UtilsAcsmErrors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/UtilsAcsmErrors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AcsmErrorType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_DEFAULT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_EXPIRED_REQUEST:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_EXPIRED_USAGE_RIGHT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_INVALID_TOKEN:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_LOAN_CONTENT_ALREADY_RETURNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_LOAN_NOT_ON_RECORD:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_NETWORK_CONNECTION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field public static final enum ERROR_NO_LOAN_TOKENS:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;


# instance fields
.field private final dialogMessageResource:I

.field private errorString:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 19
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_ACCOUT_MISSING_ACTIVATION"

    const/4 v2, 0x0

    const v3, 0x7f0e01bc

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 24
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_CONTENT_ALREADY_ASSIGNED"

    const/4 v3, 0x1

    const v4, 0x7f0e01bd

    invoke-direct {v0, v1, v3, v4}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 31
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_NETWORK_CONNECTION"

    const/4 v4, 0x2

    const v5, 0x7f0e01c3

    invoke-direct {v0, v1, v4, v5}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_NETWORK_CONNECTION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 35
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_INVALID_TOKEN"

    const/4 v5, 0x3

    const v6, 0x7f0e01c0

    invoke-direct {v0, v1, v5, v6}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_INVALID_TOKEN:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 39
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_EXPIRED_USAGE_RIGHT"

    const/4 v6, 0x4

    const v7, 0x7f0e01e5

    invoke-direct {v0, v1, v6, v7}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_USAGE_RIGHT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 44
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_EXPIRED_REQUEST"

    const/4 v7, 0x5

    const v8, 0x7f0e01bf

    invoke-direct {v0, v1, v7, v8}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_REQUEST:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 48
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_NO_LOAN_TOKENS"

    const/4 v8, 0x6

    const v9, 0x7f0e01f5

    invoke-direct {v0, v1, v8, v9}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_NO_LOAN_TOKENS:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 52
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_LOAN_CONTENT_ALREADY_RETURNED"

    const/4 v9, 0x7

    const v10, 0x7f0e01c1

    invoke-direct {v0, v1, v9, v10}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_LOAN_CONTENT_ALREADY_RETURNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 57
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_LOAN_NOT_ON_RECORD"

    const/16 v10, 0x8

    const v11, 0x7f0e01e4

    invoke-direct {v0, v1, v10, v11}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_LOAN_NOT_ON_RECORD:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 61
    new-instance v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const-string v1, "ERROR_DEFAULT"

    const/16 v11, 0x9

    const v12, 0x7f0e01c4

    invoke-direct {v0, v1, v11, v12}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_DEFAULT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const/16 v1, 0xa

    new-array v1, v1, [Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 14
    sget-object v12, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v12, v1, v2

    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_NETWORK_CONNECTION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_INVALID_TOKEN:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_USAGE_RIGHT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_REQUEST:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v2, v1, v7

    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_NO_LOAN_TOKENS:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v2, v1, v8

    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_LOAN_CONTENT_ALREADY_RETURNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v2, v1, v9

    sget-object v2, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_LOAN_NOT_ON_RECORD:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    aput-object v2, v1, v10

    aput-object v0, v1, v11

    sput-object v1, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->$VALUES:[Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 73
    iput p3, p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->dialogMessageResource:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 1

    .line 14
    const-class v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 1

    .line 14
    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->$VALUES:[Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-virtual {v0}, [Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-object v0
.end method


# virtual methods
.method public getDialogMessage()Ljava/lang/String;
    .locals 3

    .line 79
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 80
    iget v1, p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->dialogMessageResource:I

    const v2, 0x7f0e01bc

    if-eq v1, v2, :cond_1

    const v2, 0x7f0e01bd

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 82
    :cond_1
    :goto_0
    iget v1, p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->dialogMessageResource:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "${PRODUCT_NAME}"

    .line 82
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method public getDrmWorkflowErrorString()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->errorString:Ljava/lang/String;

    return-object v0
.end method

.method public setDrmWorkflowErrorString(Ljava/lang/String;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->errorString:Ljava/lang/String;

    return-void
.end method
