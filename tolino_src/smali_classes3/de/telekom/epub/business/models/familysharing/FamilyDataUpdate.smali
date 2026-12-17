.class public Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;
.super Ljava/lang/Object;
.source "FamilyDataUpdate.java"


# instance fields
.field private resellerId:Ljava/lang/String;

.field private token:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;->token:Ljava/lang/String;

    .line 7
    iput-object p2, p0, Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;->resellerId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getResellerId()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;->resellerId:Ljava/lang/String;

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;->token:Ljava/lang/String;

    return-object v0
.end method

.method public setResellerId(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;->resellerId:Ljava/lang/String;

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lde/telekom/epub/business/models/familysharing/FamilyDataUpdate;->token:Ljava/lang/String;

    return-void
.end method
