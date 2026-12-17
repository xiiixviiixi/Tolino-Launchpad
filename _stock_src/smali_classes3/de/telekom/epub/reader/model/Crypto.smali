.class public Lde/telekom/epub/reader/model/Crypto;
.super Ljava/lang/Object;
.source "Crypto.java"


# instance fields
.field cf1:Ljava/lang/String;

.field cf2:Ljava/lang/String;

.field iv:[B

.field pw:[B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[B[B)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lde/telekom/epub/reader/model/Crypto;->cf1:Ljava/lang/String;

    .line 15
    iput-object p2, p0, Lde/telekom/epub/reader/model/Crypto;->cf2:Ljava/lang/String;

    .line 16
    iput-object p3, p0, Lde/telekom/epub/reader/model/Crypto;->iv:[B

    .line 17
    iput-object p4, p0, Lde/telekom/epub/reader/model/Crypto;->pw:[B

    return-void
.end method


# virtual methods
.method public getCf1()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lde/telekom/epub/reader/model/Crypto;->cf1:Ljava/lang/String;

    return-object v0
.end method

.method public getCf2()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lde/telekom/epub/reader/model/Crypto;->cf2:Ljava/lang/String;

    return-object v0
.end method

.method public getIv()[B
    .locals 1

    .line 29
    iget-object v0, p0, Lde/telekom/epub/reader/model/Crypto;->iv:[B

    return-object v0
.end method

.method public getPw()[B
    .locals 1

    .line 33
    iget-object v0, p0, Lde/telekom/epub/reader/model/Crypto;->pw:[B

    return-object v0
.end method
