.class public Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendFirstTimeUsageException.java"


# static fields
.field public static final ERROR_EMPTY_RESULT:I = 0x2

.field public static final ERROR_HTTP204:I = 0x1

.field public static final ERROR_HTTP404:I = 0x3

.field public static final REQUEST_COUNTRIES:I = 0x1

.field public static final REQUEST_REPORTING:I = 0x3

.field public static final REQUEST_RESELLERS:I = 0x2

.field public static final REQUEST_RESELLER_CONFIG:I = 0x4


# instance fields
.field private error:I

.field private request:I


# direct methods
.method public constructor <init>(II)V
    .locals 1

    .line 19
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const/4 v0, -0x1

    .line 15
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;->request:I

    .line 16
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;->error:I

    .line 20
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;->request:I

    .line 21
    iput p2, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;->error:I

    return-void
.end method


# virtual methods
.method public getErrorType()I
    .locals 1

    .line 26
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;->error:I

    return v0
.end method

.method public getRequestType()I
    .locals 1

    .line 31
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;->request:I

    return v0
.end method
