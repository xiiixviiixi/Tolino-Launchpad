.class public Lde/telekom/epub/business/models/familysharing/Shares;
.super Ljava/lang/Object;
.source "Shares.java"


# instance fields
.field private shares:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/ShareData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/models/familysharing/ShareData;)V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lde/telekom/epub/business/models/familysharing/Shares;->shares:Ljava/util/List;

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 10
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 11
    iput-object v0, p0, Lde/telekom/epub/business/models/familysharing/Shares;->shares:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lde/telekom/epub/business/models/familysharing/Shares;->shares:Ljava/util/List;

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 16
    new-instance v1, Lde/telekom/epub/business/models/familysharing/ShareData;

    invoke-direct {v1, p1, p2}, Lde/telekom/epub/business/models/familysharing/ShareData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 17
    iput-object v0, p0, Lde/telekom/epub/business/models/familysharing/Shares;->shares:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getShares()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/ShareData;",
            ">;"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/Shares;->shares:Ljava/util/List;

    return-object v0
.end method

.method public setShares(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/ShareData;",
            ">;)V"
        }
    .end annotation

    .line 27
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/Shares;->shares:Ljava/util/List;

    return-void
.end method
