.class public Lcom/hughes/android/dictionary/engine/EntrySource;
.super Lcom/hughes/util/IndexedObject;
.source "EntrySource.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/engine/EntrySource$Serializer;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x125cd3ae01af514dL


# instance fields
.field final name:Ljava/lang/String;

.field numEntries:I


# direct methods
.method public constructor <init>(ILjava/lang/String;I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/hughes/util/IndexedObject;-><init>(I)V

    .line 33
    iput-object p2, p0, Lcom/hughes/android/dictionary/engine/EntrySource;->name:Ljava/lang/String;

    .line 34
    iput p3, p0, Lcom/hughes/android/dictionary/engine/EntrySource;->numEntries:I

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/EntrySource;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNumEntries()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/hughes/android/dictionary/engine/EntrySource;->numEntries:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/EntrySource;->name:Ljava/lang/String;

    return-object v0
.end method
