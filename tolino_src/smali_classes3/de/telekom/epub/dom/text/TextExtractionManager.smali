.class public Lde/telekom/epub/dom/text/TextExtractionManager;
.super Ljava/lang/Object;
.source "TextExtractionManager.java"


# static fields
.field private static instance:Lde/telekom/epub/dom/text/TextExtractionManager;


# instance fields
.field private extraction:Lde/telekom/epub/dom/text/TextExtraction;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lde/telekom/epub/dom/text/TextExtraction;

    invoke-direct {v0}, Lde/telekom/epub/dom/text/TextExtraction;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/dom/text/TextExtractionManager;->extraction:Lde/telekom/epub/dom/text/TextExtraction;

    return-void
.end method

.method public static getInstance()Lde/telekom/epub/dom/text/TextExtractionManager;
    .locals 1

    .line 32
    sget-object v0, Lde/telekom/epub/dom/text/TextExtractionManager;->instance:Lde/telekom/epub/dom/text/TextExtractionManager;

    if-nez v0, :cond_0

    .line 33
    new-instance v0, Lde/telekom/epub/dom/text/TextExtractionManager;

    invoke-direct {v0}, Lde/telekom/epub/dom/text/TextExtractionManager;-><init>()V

    sput-object v0, Lde/telekom/epub/dom/text/TextExtractionManager;->instance:Lde/telekom/epub/dom/text/TextExtractionManager;

    .line 35
    :cond_0
    sget-object v0, Lde/telekom/epub/dom/text/TextExtractionManager;->instance:Lde/telekom/epub/dom/text/TextExtractionManager;

    return-object v0
.end method


# virtual methods
.method public getExtraction()Lde/telekom/epub/dom/text/TextExtraction;
    .locals 1

    .line 44
    iget-object v0, p0, Lde/telekom/epub/dom/text/TextExtractionManager;->extraction:Lde/telekom/epub/dom/text/TextExtraction;

    return-object v0
.end method

.method public setExtraction(Lde/telekom/epub/dom/text/TextExtraction;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lde/telekom/epub/dom/text/TextExtractionManager;->extraction:Lde/telekom/epub/dom/text/TextExtraction;

    return-void
.end method
