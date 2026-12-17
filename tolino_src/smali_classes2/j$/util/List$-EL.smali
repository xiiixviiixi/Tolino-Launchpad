.class public abstract synthetic Lj$/util/List$-EL;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static synthetic replaceAll(Ljava/util/List;Lj$/util/function/UnaryOperator;)V
    .locals 1

    instance-of v0, p0, Lj$/util/List;

    if-eqz v0, :cond_0

    check-cast p0, Lj$/util/List;

    invoke-interface {p0, p1}, Lj$/util/List;->replaceAll(Lj$/util/function/UnaryOperator;)V

    return-void

    :cond_0
    invoke-static {p0, p1}, Lj$/util/List$-CC;->$default$replaceAll(Ljava/util/List;Lj$/util/function/UnaryOperator;)V

    return-void
.end method

.method public static synthetic sort(Ljava/util/List;Ljava/util/Comparator;)V
    .locals 1

    instance-of v0, p0, Lj$/util/List;

    if-eqz v0, :cond_0

    check-cast p0, Lj$/util/List;

    invoke-interface {p0, p1}, Lj$/util/List;->sort(Ljava/util/Comparator;)V

    return-void

    :cond_0
    invoke-static {p0, p1}, Lj$/util/List$-CC;->$default$sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method
