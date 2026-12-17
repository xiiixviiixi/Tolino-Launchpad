.class final Lcom/ibm/icu/util/STZInfo;
.super Ljava/lang/Object;
.source "STZInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x6cef6c8f34397e78L


# instance fields
.field ea:Z

.field edm:I

.field edw:I

.field edwm:I

.field em:I

.field et:I

.field sa:Z

.field sdm:I

.field sdw:I

.field sdwm:I

.field sm:I

.field st:I

.field sy:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 79
    iput v0, p0, Lcom/ibm/icu/util/STZInfo;->sy:I

    .line 80
    iput v0, p0, Lcom/ibm/icu/util/STZInfo;->sm:I

    .line 82
    iput v0, p0, Lcom/ibm/icu/util/STZInfo;->em:I

    return-void
.end method


# virtual methods
.method applyTo(Lcom/ibm/icu/util/SimpleTimeZone;)V
    .locals 14

    .line 56
    iget v0, p0, Lcom/ibm/icu/util/STZInfo;->sy:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 57
    invoke-virtual {p1, v0}, Lcom/ibm/icu/util/SimpleTimeZone;->setStartYear(I)V

    .line 59
    :cond_0
    iget v3, p0, Lcom/ibm/icu/util/STZInfo;->sm:I

    if-eq v3, v1, :cond_3

    .line 60
    iget v4, p0, Lcom/ibm/icu/util/STZInfo;->sdm:I

    if-ne v4, v1, :cond_1

    .line 61
    iget v0, p0, Lcom/ibm/icu/util/STZInfo;->sdwm:I

    iget v2, p0, Lcom/ibm/icu/util/STZInfo;->sdw:I

    iget v4, p0, Lcom/ibm/icu/util/STZInfo;->st:I

    invoke-virtual {p1, v3, v0, v2, v4}, Lcom/ibm/icu/util/SimpleTimeZone;->setStartRule(IIII)V

    goto :goto_0

    .line 62
    :cond_1
    iget v5, p0, Lcom/ibm/icu/util/STZInfo;->sdw:I

    if-ne v5, v1, :cond_2

    .line 63
    iget v0, p0, Lcom/ibm/icu/util/STZInfo;->st:I

    invoke-virtual {p1, v3, v4, v0}, Lcom/ibm/icu/util/SimpleTimeZone;->setStartRule(III)V

    goto :goto_0

    .line 65
    :cond_2
    iget v6, p0, Lcom/ibm/icu/util/STZInfo;->st:I

    iget-boolean v7, p0, Lcom/ibm/icu/util/STZInfo;->sa:Z

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Lcom/ibm/icu/util/SimpleTimeZone;->setStartRule(IIIIZ)V

    .line 68
    :cond_3
    :goto_0
    iget v9, p0, Lcom/ibm/icu/util/STZInfo;->em:I

    if-eq v9, v1, :cond_6

    .line 69
    iget v10, p0, Lcom/ibm/icu/util/STZInfo;->edm:I

    if-ne v10, v1, :cond_4

    .line 70
    iget v0, p0, Lcom/ibm/icu/util/STZInfo;->edwm:I

    iget v1, p0, Lcom/ibm/icu/util/STZInfo;->edw:I

    iget v2, p0, Lcom/ibm/icu/util/STZInfo;->et:I

    invoke-virtual {p1, v9, v0, v1, v2}, Lcom/ibm/icu/util/SimpleTimeZone;->setEndRule(IIII)V

    goto :goto_1

    .line 71
    :cond_4
    iget v11, p0, Lcom/ibm/icu/util/STZInfo;->edw:I

    if-ne v11, v1, :cond_5

    .line 72
    iget v0, p0, Lcom/ibm/icu/util/STZInfo;->et:I

    invoke-virtual {p1, v9, v10, v0}, Lcom/ibm/icu/util/SimpleTimeZone;->setEndRule(III)V

    goto :goto_1

    .line 74
    :cond_5
    iget v12, p0, Lcom/ibm/icu/util/STZInfo;->et:I

    iget-boolean v13, p0, Lcom/ibm/icu/util/STZInfo;->ea:Z

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Lcom/ibm/icu/util/SimpleTimeZone;->setEndRule(IIIIZ)V

    :cond_6
    :goto_1
    return-void
.end method

.method setEnd(IIIIIZ)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/ibm/icu/util/STZInfo;->em:I

    .line 24
    iput p2, p0, Lcom/ibm/icu/util/STZInfo;->edwm:I

    .line 25
    iput p3, p0, Lcom/ibm/icu/util/STZInfo;->edw:I

    .line 26
    iput p4, p0, Lcom/ibm/icu/util/STZInfo;->et:I

    .line 27
    iput p5, p0, Lcom/ibm/icu/util/STZInfo;->edm:I

    .line 28
    iput-boolean p6, p0, Lcom/ibm/icu/util/STZInfo;->ea:Z

    return-void
.end method

.method setStart(IIIIIZ)V
    .locals 0

    .line 14
    iput p1, p0, Lcom/ibm/icu/util/STZInfo;->sm:I

    .line 15
    iput p2, p0, Lcom/ibm/icu/util/STZInfo;->sdwm:I

    .line 16
    iput p3, p0, Lcom/ibm/icu/util/STZInfo;->sdw:I

    .line 17
    iput p4, p0, Lcom/ibm/icu/util/STZInfo;->st:I

    .line 18
    iput p5, p0, Lcom/ibm/icu/util/STZInfo;->sdm:I

    .line 19
    iput-boolean p6, p0, Lcom/ibm/icu/util/STZInfo;->sa:Z

    return-void
.end method
