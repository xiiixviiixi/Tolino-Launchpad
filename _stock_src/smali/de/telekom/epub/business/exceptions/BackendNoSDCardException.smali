.class public Lde/telekom/epub/business/exceptions/BackendNoSDCardException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendNoSDCardException.java"


# static fields
.field private static final serialVersionUID:J = -0xa2eebe0c42d346L


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "There is no SDCard"

    .line 18
    invoke-direct {p0, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    return-void
.end method
