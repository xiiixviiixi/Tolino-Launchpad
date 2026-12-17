.class public Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
.super Ljava/lang/Object;
.source "OpenPageRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/readium/sdk/android/launcher/model/OpenPageRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private contentRefUrl:Ljava/lang/String;

.field private elementCfi:Ljava/lang/String;

.field private elementId:Ljava/lang/String;

.field private idref:Ljava/lang/String;

.field private sourceFileHref:Ljava/lang/String;

.field private spineItemPageIndex:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 98
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->idref:Ljava/lang/String;

    .line 99
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->spineItemPageIndex:Ljava/lang/Integer;

    .line 100
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementCfi:Ljava/lang/String;

    .line 101
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->contentRefUrl:Ljava/lang/String;

    .line 102
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->sourceFileHref:Ljava/lang/String;

    .line 103
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->idref:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/Integer;
    .locals 0

    .line 89
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->spineItemPageIndex:Ljava/lang/Integer;

    return-object p0
.end method

.method static synthetic access$200(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementCfi:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->contentRefUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->sourceFileHref:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;)Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementId:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public build()Lorg/readium/sdk/android/launcher/model/OpenPageRequest;
    .locals 2

    .line 170
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->idref:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->spineItemPageIndex:Ljava/lang/Integer;

    if-nez v0, :cond_3

    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->idref:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementCfi:Ljava/lang/String;

    if-nez v0, :cond_3

    :cond_1
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->contentRefUrl:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->sourceFileHref:Ljava/lang/String;

    if-nez v0, :cond_3

    :cond_2
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->idref:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementId:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 178
    :cond_3
    new-instance v0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;-><init>(Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;Lorg/readium/sdk/android/launcher/model/OpenPageRequest$1;)V

    return-object v0

    .line 181
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "About to build invalid OpenPageRequest!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public contentRefUrl(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 147
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->contentRefUrl:Ljava/lang/String;

    return-object p0
.end method

.method public elementCfi(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 142
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementCfi:Ljava/lang/String;

    return-object p0
.end method

.method public elementId(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 157
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementId:Ljava/lang/String;

    return-object p0
.end method

.method public fromContentUrl(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 119
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->contentRefUrl(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    .line 120
    invoke-virtual {p0, p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->sourceFileHref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    return-object p0
.end method

.method public fromElementId(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 125
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromIdref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    .line 126
    invoke-virtual {p0, p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementId(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    return-object p0
.end method

.method public fromIdref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 131
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->idref:Ljava/lang/String;

    const/4 p1, 0x0

    .line 132
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->spineItemPageIndex(I)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    return-object p0
.end method

.method public fromIdrefAndCfi(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 113
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromIdref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    .line 114
    invoke-virtual {p0, p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->elementCfi(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    return-object p0
.end method

.method public fromIdrefAndIndex(Ljava/lang/String;I)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 107
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromIdref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    .line 108
    invoke-virtual {p0, p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->spineItemPageIndex(I)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    return-object p0
.end method

.method public sourceFileHref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 152
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->sourceFileHref:Ljava/lang/String;

    return-object p0
.end method

.method public spineItemPageIndex(I)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;
    .locals 0

    .line 137
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->spineItemPageIndex:Ljava/lang/Integer;

    return-object p0
.end method
