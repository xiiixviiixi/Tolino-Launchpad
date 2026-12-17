.class final enum Lde/telekom/epub/ui/types/FontSizeCategory$10;
.super Lde/telekom/epub/ui/types/FontSizeCategory;
.source "FontSizeCategory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/types/FontSizeCategory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 152
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/types/FontSizeCategory;-><init>(Ljava/lang/String;ILde/telekom/epub/ui/types/FontSizeCategory$1;)V

    return-void
.end method


# virtual methods
.method public getElementsEnumIndex()I
    .locals 1

    const/16 v0, 0xa

    return v0
.end method

.method public toPoints()I
    .locals 2

    .line 160
    sget-object v0, Lde/telekom/epub/application/Constants;->EPUB_FONTSIZE_ARRAY:[I

    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontSizeCategory$10;->getElementsEnumIndex()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    return v0
.end method
