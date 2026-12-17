.class public Lde/telekom/epub/business/rxnet/skoti/models/SkotiErrorResponse;
.super Ljava/lang/Object;
.source "SkotiErrorResponse.java"


# instance fields
.field private errorMessage:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "error"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getErrorMessage()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/SkotiErrorResponse;->errorMessage:Ljava/lang/String;

    return-object v0
.end method
