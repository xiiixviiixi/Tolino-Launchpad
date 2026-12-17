.class final Lcom/hughes/android/dictionary/engine/Index$2;
.super Ljava/lang/Object;
.source "Index.java"

# interfaces
.implements Lcom/hughes/util/TransformingList$Transformer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/Index;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/TransformingList$Transformer<",
        "Lcom/hughes/android/dictionary/engine/Index$IndexEntry;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic transform(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 223
    check-cast p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/engine/Index$2;->transform(Lcom/hughes/android/dictionary/engine/Index$IndexEntry;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public transform(Lcom/hughes/android/dictionary/engine/Index$IndexEntry;)Ljava/lang/String;
    .locals 0

    .line 226
    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    return-object p1
.end method
