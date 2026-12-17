.class public Lcom/shamanland/fonticon/FontIconTypefaceHolder;
.super Ljava/lang/Object;
.source "FontIconTypefaceHolder.java"


# static fields
.field private static sTypefaces:[Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getTypeface(I)Landroid/graphics/Typeface;
    .locals 2

    .line 9
    sget-object v0, Lcom/shamanland/fonticon/FontIconTypefaceHolder;->sTypefaces:[Landroid/graphics/Typeface;

    if-eqz v0, :cond_0

    aget-object v1, v0, p0

    if-eqz v1, :cond_0

    .line 12
    aget-object p0, v0, p0

    return-object p0

    .line 10
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public static init([Ljava/lang/String;)V
    .locals 6

    .line 20
    array-length v0, p0

    new-array v0, v0, [Landroid/graphics/Typeface;

    sput-object v0, Lcom/shamanland/fonticon/FontIconTypefaceHolder;->sTypefaces:[Landroid/graphics/Typeface;

    .line 22
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v3, p0, v1

    .line 23
    sget-object v4, Lcom/shamanland/fonticon/FontIconTypefaceHolder;->sTypefaces:[Landroid/graphics/Typeface;

    add-int/lit8 v5, v2, 0x1

    invoke-static {v3}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    aput-object v3, v4, v2

    add-int/lit8 v1, v1, 0x1

    move v2, v5

    goto :goto_0

    :cond_0
    return-void
.end method
