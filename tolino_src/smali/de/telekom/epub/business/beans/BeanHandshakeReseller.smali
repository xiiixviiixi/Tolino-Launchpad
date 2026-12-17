.class public Lde/telekom/epub/business/beans/BeanHandshakeReseller;
.super Ljava/lang/Object;
.source "BeanHandshakeReseller.java"


# instance fields
.field private connected:Z

.field private id:I

.field private logoUrl:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private primaryKey:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 12
    iput-wide v0, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->primaryKey:J

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 23
    iget v0, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->id:I

    return v0
.end method

.method public getLogoUrl()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->logoUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimaryKey()J
    .locals 2

    .line 47
    iget-wide v0, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->primaryKey:J

    return-wide v0
.end method

.method public isConnected()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->connected:Z

    return v0
.end method

.method public setConnected(Z)V
    .locals 0

    .line 64
    iput-boolean p1, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->connected:Z

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 73
    iput p1, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->id:I

    return-void
.end method

.method public setLogoUrl(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->logoUrl:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->name:Ljava/lang/String;

    return-void
.end method

.method public setPrimaryKey(J)V
    .locals 0

    .line 100
    iput-wide p1, p0, Lde/telekom/epub/business/beans/BeanHandshakeReseller;->primaryKey:J

    return-void
.end method
