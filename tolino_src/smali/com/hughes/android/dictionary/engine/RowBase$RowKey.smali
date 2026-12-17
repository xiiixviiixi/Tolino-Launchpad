.class final Lcom/hughes/android/dictionary/engine/RowBase$RowKey;
.super Ljava/lang/Object;
.source "RowBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/RowBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RowKey"
.end annotation


# instance fields
.field final referenceIndex:I

.field final rowClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/Class;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/hughes/android/dictionary/engine/RowBase;",
            ">;I)V"
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;->rowClass:Ljava/lang/Class;

    .line 62
    iput p2, p0, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;->referenceIndex:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/Class;ILcom/hughes/android/dictionary/engine/RowBase$1;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 67
    instance-of v0, p1, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 70
    :cond_0
    check-cast p1, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;

    .line 71
    iget v0, p0, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;->referenceIndex:I

    iget v2, p1, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;->referenceIndex:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;->rowClass:Ljava/lang/Class;

    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;->rowClass:Ljava/lang/Class;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;->rowClass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget v1, p0, Lcom/hughes/android/dictionary/engine/RowBase$RowKey;->referenceIndex:I

    add-int/2addr v0, v1

    return v0
.end method
