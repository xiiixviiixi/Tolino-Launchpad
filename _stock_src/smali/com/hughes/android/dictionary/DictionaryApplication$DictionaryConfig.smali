.class final Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;
.super Ljava/lang/Object;
.source "DictionaryApplication.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/DictionaryApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DictionaryConfig"
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x140abf7acf29c32fL


# instance fields
.field final dictionaryFilesOrdered:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final dictionaryInfoCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/hughes/android/dictionary/DictionaryInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryFilesOrdered:Ljava/util/List;

    .line 50
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryConfig;->dictionaryInfoCache:Ljava/util/Map;

    return-void
.end method
