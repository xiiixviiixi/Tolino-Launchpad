.class final enum Lde/telekom/epub/ui/types/LineHeightMultiplier$2;
.super Lde/telekom/epub/ui/types/LineHeightMultiplier;
.source "LineHeightMultiplier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/types/LineHeightMultiplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/types/LineHeightMultiplier;-><init>(Ljava/lang/String;ILde/telekom/epub/ui/types/LineHeightMultiplier$1;)V

    return-void
.end method


# virtual methods
.method public toValue()F
    .locals 1

    const/high16 v0, 0x3fa00000    # 1.25f

    return v0
.end method
