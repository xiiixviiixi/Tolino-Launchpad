.class final Lde/telekom/epub/ui/types/FontType$1;
.super Lde/telekom/epub/ui/types/FontType;
.source "FontType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/types/FontType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x2f0995bcde837751L


# direct methods
.method constructor <init>(Ljava/lang/String;[I[I)V
    .locals 0

    .line 136
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/types/FontType;-><init>(Ljava/lang/String;[I[I)V

    return-void
.end method


# virtual methods
.method public getDisplayName()Ljava/lang/String;
    .locals 2

    .line 147
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0e060b

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 142
    invoke-static {}, Lde/telekom/epub/ui/utils/FontManager;->getFontFiraNormal()Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method
