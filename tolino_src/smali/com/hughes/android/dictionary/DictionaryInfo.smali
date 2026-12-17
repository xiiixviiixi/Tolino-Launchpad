.class public Lcom/hughes/android/dictionary/DictionaryInfo;
.super Ljava/lang/Object;
.source "DictionaryInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x5f1327f1c9406c24L


# instance fields
.field public creationMillis:J

.field public dictInfo:Ljava/lang/String;

.field public downloadUrl:Ljava/lang/String;

.field public final indexInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;",
            ">;"
        }
    .end annotation
.end field

.field public uncompressedBytes:J

.field public uncompressedFilename:Ljava/lang/String;

.field public zipBytes:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 5

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    const-string v0, "\t"

    .line 82
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 84
    aget-object v1, p1, v0

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    const/4 v1, 0x1

    .line 85
    aget-object v1, p1, v1

    iput-object v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->downloadUrl:Ljava/lang/String;

    const/4 v1, 0x2

    .line 86
    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->creationMillis:J

    const/4 v1, 0x3

    .line 87
    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedBytes:J

    const/4 v1, 0x4

    .line 88
    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->zipBytes:J

    const/4 v1, 0x5

    .line 89
    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x6

    :goto_0
    if-ge v0, v1, :cond_0

    .line 91
    iget-object v3, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    new-instance v4, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    invoke-direct {v4, p1, v2}, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;-><init>([Ljava/lang/String;I)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 94
    :cond_0
    aget-object p1, p1, v2

    const-string v0, "\\\\n"

    const-string v1, "\n"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->dictInfo:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public append(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\t"

    .line 69
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->downloadUrl:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->creationMillis:J

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedBytes:J

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 72
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->zipBytes:J

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 73
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 74
    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->indexInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;

    .line 75
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Lcom/hughes/android/dictionary/DictionaryInfo$IndexInfo;->append(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->dictInfo:Ljava/lang/String;

    const-string v1, "\n"

    const-string v2, "\\\\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryInfo;->uncompressedFilename:Ljava/lang/String;

    return-object v0
.end method
