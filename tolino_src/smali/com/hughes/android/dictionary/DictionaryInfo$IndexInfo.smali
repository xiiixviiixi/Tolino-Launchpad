.class public final Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;
.super Ljava/lang/Object;
.source "DictionaryInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/DictionaryInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IndexInfo"
.end annotation


# static fields
.field public static final SIZE:I = 0x3

.field private static final serialVersionUID:J = 0x5a8c92ae01641e3eL


# instance fields
.field public final allTokenCount:I

.field public final mainTokenCount:I

.field public final shortName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    .line 30
    iput p2, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->allTokenCount:I

    .line 31
    iput p3, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->mainTokenCount:I

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;I)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    add-int/lit8 v0, p2, 0x1

    .line 47
    aget-object p2, p1, p2

    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    add-int/lit8 p2, v0, 0x1

    .line 48
    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->allTokenCount:I

    .line 49
    aget-object p1, p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->mainTokenCount:I

    return-void
.end method


# virtual methods
.method public append(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->shortName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\t"

    .line 41
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->allTokenCount:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->mainTokenCount:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-object p1
.end method
