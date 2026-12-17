.class public Lde/telekom/epub/reader/model/Dogear;
.super Ljava/lang/Object;
.source "Dogear.java"


# instance fields
.field private cfi:Ljava/lang/String;

.field private id:J

.field private modified:J

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p2, p0, Lde/telekom/epub/reader/model/Dogear;->cfi:Ljava/lang/String;

    .line 14
    iput-object p1, p0, Lde/telekom/epub/reader/model/Dogear;->text:Ljava/lang/String;

    .line 15
    iput-wide p3, p0, Lde/telekom/epub/reader/model/Dogear;->modified:J

    .line 16
    iput-wide p5, p0, Lde/telekom/epub/reader/model/Dogear;->id:J

    return-void
.end method


# virtual methods
.method public getCfi()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lde/telekom/epub/reader/model/Dogear;->cfi:Ljava/lang/String;

    return-object v0
.end method

.method public getId()J
    .locals 2

    .line 32
    iget-wide v0, p0, Lde/telekom/epub/reader/model/Dogear;->id:J

    return-wide v0
.end method

.method public getModified()J
    .locals 2

    .line 28
    iget-wide v0, p0, Lde/telekom/epub/reader/model/Dogear;->modified:J

    return-wide v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lde/telekom/epub/reader/model/Dogear;->text:Ljava/lang/String;

    return-object v0
.end method
