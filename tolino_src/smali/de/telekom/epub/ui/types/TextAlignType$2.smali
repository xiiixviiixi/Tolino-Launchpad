.class final enum Lde/telekom/epub/ui/types/TextAlignType$2;
.super Lde/telekom/epub/ui/types/TextAlignType;
.source "TextAlignType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/types/TextAlignType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/types/TextAlignType;-><init>(Ljava/lang/String;ILde/telekom/epub/ui/types/TextAlignType$1;)V

    return-void
.end method


# virtual methods
.method public getType()Ljava/lang/String;
    .locals 1

    const-string v0, "justify"

    return-object v0
.end method

.method public toCss()Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "text-align: justify;"

    return-object v0
.end method
