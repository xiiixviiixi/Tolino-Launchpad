.class public Lcom/hughes/android/dictionary/DictionaryLink;
.super Ljava/lang/Object;
.source "DictionaryLink.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x355505a0e608ebf5L


# instance fields
.field final index:I

.field final searchText:Ljava/lang/String;

.field final uncompressedFilename:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryLink;->uncompressedFilename:Ljava/lang/String;

    .line 16
    iput p2, p0, Lcom/hughes/android/dictionary/DictionaryLink;->index:I

    .line 17
    iput-object p3, p0, Lcom/hughes/android/dictionary/DictionaryLink;->searchText:Ljava/lang/String;

    return-void
.end method
