.class public Lde/telekom/epub/persistence/db/SQLiteQueryHelper;
.super Ljava/lang/Object;
.source "SQLiteQueryHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static appendMultipleParamtererizedOR(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    .locals 2

    .line 23
    new-array v0, p2, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_0

    .line 25
    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 28
    :cond_0
    invoke-static {p0, v0}, Lde/telekom/epub/persistence/db/SQLiteQueryHelper;->appendMultipleParamtererizedOR(Ljava/lang/StringBuilder;[Ljava/lang/String;)V

    return-void
.end method

.method static appendMultipleParamtererizedOR(Ljava/lang/StringBuilder;[Ljava/lang/String;)V
    .locals 2

    .line 46
    array-length v0, p1

    if-lez v0, :cond_1

    const/4 v0, 0x0

    :cond_0
    const-string v1, " OR "

    .line 48
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "=?"

    .line 50
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    .line 51
    array-length v1, p1

    if-lt v0, v1, :cond_0

    :cond_1
    return-void
.end method

.method static appendWhere(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
