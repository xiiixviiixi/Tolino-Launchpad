.class final enum Lde/telekom/epub/ui/types/FrameSizeType$2;
.super Lde/telekom/epub/ui/types/FrameSizeType;
.source "FrameSizeType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/types/FrameSizeType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/types/FrameSizeType;-><init>(Ljava/lang/String;ILde/telekom/epub/ui/types/FrameSizeType$1;)V

    return-void
.end method


# virtual methods
.method public toCss()Ljava/lang/String;
    .locals 1

    const-string v0, "margin: 0px;"

    return-object v0
.end method

.method public toDp()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public toPixel()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
