.class public Lcom/hughes/util/IndexedObject;
.super Ljava/lang/Object;
.source "IndexedObject.java"


# instance fields
.field protected index:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput p1, p0, Lcom/hughes/util/IndexedObject;->index:I

    return-void
.end method


# virtual methods
.method public index()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/hughes/util/IndexedObject;->index:I

    return v0
.end method
