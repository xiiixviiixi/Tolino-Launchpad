.class final Lde/telekom/epub/ui/manga/MangaPages;
.super Ljava/lang/Object;
.source "MangaPages.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;,
        Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;,
        Lde/telekom/epub/ui/manga/MangaPages$PdfPage;,
        Lde/telekom/epub/ui/manga/MangaPages$Archive;
    }
.end annotation


# static fields
.field private static final IMG_EXTS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "TOLINO_MANGA"


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 34
    const-string v0, ".jpg"

    const-string v1, ".jpeg"

    const-string v2, ".png"

    const-string v3, ".webp"

    const-string v4, ".gif"

    const-string v5, ".bmp"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaPages;->IMG_EXTS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static allImageEntries(Ljava/util/zip/ZipFile;)Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/zip/ZipFile;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    if-nez p0, :cond_8

    return-object v0

    .line 128
    :cond_8
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 129
    :cond_c
    :goto_c
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 130
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/ZipEntry;

    .line 131
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_c

    .line 132
    :cond_21
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaPages;->isImageEntry(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_32
    goto :goto_c

    .line 134
    :cond_33
    new-instance p0, Lde/telekom/epub/ui/manga/MangaPages$1;

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaPages$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 140
    return-object v0
.end method

.method private static attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 280
    const/4 v0, 0x0

    if-eqz p0, :cond_87

    if-nez p1, :cond_7

    goto/16 :goto_87

    .line 281
    :cond_7
    const/4 v1, 0x0

    .line 283
    :goto_8
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 284
    if-gez v1, :cond_f

    return-object v0

    .line 285
    :cond_f
    if-lez v1, :cond_23

    add-int/lit8 v2, v1, -0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_23

    .line 286
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    .line 287
    goto :goto_8

    .line 289
    :cond_23
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    .line 290
    :goto_28
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3b

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v3

    if-eqz v3, :cond_3b

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    .line 291
    :cond_3b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_81

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x3d

    if-eq v3, v4, :cond_4a

    goto :goto_81

    .line 295
    :cond_4a
    add-int/lit8 v2, v2, 0x1

    .line 296
    :goto_4c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v2, p1, :cond_5f

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result p1

    if-eqz p1, :cond_5f

    add-int/lit8 v2, v2, 0x1

    goto :goto_4c

    .line 297
    :cond_5f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lt v2, p1, :cond_66

    return-object v0

    .line 298
    :cond_66
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 299
    const/16 v1, 0x22

    if-eq p1, v1, :cond_73

    const/16 v1, 0x27

    if-eq p1, v1, :cond_73

    return-object v0

    .line 300
    :cond_73
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, p1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    .line 301
    if-gez p1, :cond_7c

    return-object v0

    .line 302
    :cond_7c
    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 292
    :cond_81
    :goto_81
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    .line 293
    goto :goto_8

    .line 280
    :cond_87
    :goto_87
    return-object v0
.end method

.method private static comicInfoMarksCover(Ljava/util/zip/ZipFile;)Z
    .registers 6

    .line 152
    nop

    .line 153
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    .line 154
    :goto_6
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_23

    .line 155
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    .line 156
    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ComicInfo.xml"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 157
    nop

    .line 158
    goto :goto_24

    .line 160
    :cond_22
    goto :goto_6

    .line 154
    :cond_23
    const/4 v2, 0x0

    .line 161
    :goto_24
    if-nez v2, :cond_27

    return v0

    .line 162
    :cond_27
    invoke-virtual {p0, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_55

    .line 164
    const/16 v1, 0x2000

    :try_start_2d
    new-array v1, v1, [B

    .line 165
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2
    :try_end_33
    .catchall {:try_start_2d .. :try_end_33} :catchall_4e

    .line 166
    if-gtz v2, :cond_3b

    .line 170
    :try_start_35
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_39

    goto :goto_3a

    :catchall_39
    move-exception p0

    .line 166
    :goto_3a
    return v0

    .line 167
    :cond_3b
    :try_start_3b
    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v3, v1, v0, v2, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 168
    const-string v1, "FrontCover"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_48
    .catchall {:try_start_3b .. :try_end_48} :catchall_4e

    .line 170
    :try_start_48
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    goto :goto_4d

    :catchall_4c
    move-exception p0

    .line 168
    :goto_4d
    return v0

    .line 170
    :catchall_4e
    move-exception v1

    :try_start_4f
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_53

    goto :goto_54

    :catchall_53
    move-exception p0

    .line 171
    :goto_54
    :try_start_54
    throw v1
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_55

    .line 172
    :catchall_55
    move-exception p0

    .line 173
    return v0
.end method

.method private static dirOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 246
    if-nez p0, :cond_4

    const/4 v0, -0x1

    goto :goto_a

    :cond_4
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 247
    :goto_a
    if-ltz v0, :cond_14

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_16

    :cond_14
    const-string p0, ""

    :goto_16
    return-object p0
.end method

.method private static fallbackEpub(Ljava/util/zip/ZipFile;Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;)V
    .registers 5

    .line 345
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->allImageEntries(Ljava/util/zip/ZipFile;)Ljava/util/ArrayList;

    move-result-object v0

    .line 346
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    .line 347
    :cond_b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2a

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaPages;->isCoverEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2a

    .line 348
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    iput-object p0, p1, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->cover:Ljava/lang/String;

    .line 349
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 351
    :cond_2a
    iput-object v0, p1, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->pages:Ljava/util/ArrayList;

    .line 352
    return-void
.end method

.method private static findOpf(Ljava/util/zip/ZipFile;)Ljava/lang/String;
    .registers 4

    .line 329
    const-string v0, "META-INF/container.xml"

    const/high16 v1, 0x10000

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/manga/MangaPages;->readEntryText(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 330
    if-eqz v0, :cond_30

    .line 331
    const-string v1, "rootfile"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaPages;->tags(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 332
    const-string v2, "full-path"

    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 333
    if-eqz v1, :cond_2f

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaPages;->findZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2f

    return-object v1

    .line 334
    :cond_2f
    goto :goto_14

    .line 336
    :cond_30
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 337
    :goto_34
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 338
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 339
    if-eqz v0, :cond_5d

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_5d

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaPages;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".opf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5d

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 340
    :cond_5d
    goto :goto_34

    .line 341
    :cond_5e
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 206
    const/4 v0, 0x0

    if-eqz p1, :cond_50

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_50

    .line 207
    :cond_a
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_11

    return-object p1

    .line 208
    :cond_11
    nop

    .line 209
    :goto_12
    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_12

    .line 210
    :cond_20
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_27

    return-object p1

    .line 211
    :cond_27
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 212
    :goto_2b
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 213
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/ZipEntry;

    .line 214
    if-eqz v1, :cond_4e

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_4e

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 215
    :cond_4e
    goto :goto_2b

    .line 216
    :cond_4f
    return-object v0

    .line 206
    :cond_50
    :goto_50
    return-object v0
.end method

.method static isCoverEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Z
    .registers 5

    .line 179
    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 180
    :cond_4
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaPages;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 181
    const-string v1, "cover"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_3e

    const-string v1, "folder"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "front"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3e

    .line 182
    const-string v1, "thumb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3e

    const-string v1, "promo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_3e

    .line 185
    :cond_32
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaPages;->isKccRotated(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_39

    return v2

    .line 186
    :cond_39
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->comicInfoMarksCover(Ljava/util/zip/ZipFile;)Z

    move-result p0

    return p0

    .line 183
    :cond_3e
    :goto_3e
    return v2
.end method

.method private static isImageEntry(Ljava/lang/String;)Z
    .registers 7

    .line 113
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 114
    :cond_4
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 115
    const-string v1, "__macosx/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_41

    const-string v1, "/__macosx/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_41

    .line 116
    :cond_19
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 117
    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    return v0

    .line 118
    :cond_2e
    sget-object v1, Lde/telekom/epub/ui/manga/MangaPages;->IMG_EXTS:[Ljava/lang/String;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_32
    if-ge v4, v3, :cond_40

    aget-object v5, v1, v4

    .line 119
    invoke-virtual {p0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3d

    return v2

    .line 118
    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    .line 121
    :cond_40
    return v0

    .line 115
    :cond_41
    :goto_41
    return v0
.end method

.method static isKccRotated(Ljava/lang/String;)Z
    .registers 3

    .line 145
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 146
    :cond_4
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 147
    const-string v1, "-kcc-a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "-kcc-d"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_19

    :cond_18
    const/4 v0, 0x1

    :cond_19
    return v0
.end method

.method private static isPdfNameChar(C)Z
    .registers 2

    .line 430
    const/16 v0, 0x61

    if-lt p0, v0, :cond_8

    const/16 v0, 0x7a

    if-le p0, v0, :cond_2f

    :cond_8
    const/16 v0, 0x41

    if-lt p0, v0, :cond_10

    const/16 v0, 0x5a

    if-le p0, v0, :cond_2f

    :cond_10
    const/16 v0, 0x30

    if-lt p0, v0, :cond_18

    const/16 v0, 0x39

    if-le p0, v0, :cond_2f

    :cond_18
    const/16 v0, 0x5f

    if-eq p0, v0, :cond_2f

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_2f

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_2f

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_2f

    const/16 v0, 0x2a

    if-ne p0, v0, :cond_2d

    goto :goto_2f

    :cond_2d
    const/4 p0, 0x0

    goto :goto_30

    :cond_2f
    :goto_2f
    const/4 p0, 0x1

    :goto_30
    return p0
.end method

.method static loadCover(Lde/telekom/epub/ui/manga/MangaPages$Archive;I)Landroid/graphics/Bitmap;
    .registers 5

    .line 993
    if-eqz p0, :cond_27

    if-gtz p1, :cond_5

    goto :goto_27

    .line 994
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->isPdf()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    .line 995
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfCover:Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    .line 996
    if-nez v0, :cond_1d

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    if-eqz v2, :cond_1d

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    array-length v2, v2

    if-lez v2, :cond_1d

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    aget-object v0, v0, v1

    .line 997
    :cond_1d
    invoke-static {p0, v0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->loadPdfBitmap(Lde/telekom/epub/ui/manga/MangaPages$Archive;Lde/telekom/epub/ui/manga/MangaPages$PdfPage;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 999
    :cond_22
    invoke-static {p0, v1, p1}, Lde/telekom/epub/ui/manga/MangaPages;->loadPage(Lde/telekom/epub/ui/manga/MangaPages$Archive;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 993
    :cond_27
    :goto_27
    const/4 p0, 0x0

    return-object p0
.end method

.method static loadPage(Lde/telekom/epub/ui/manga/MangaPages$Archive;II)Landroid/graphics/Bitmap;
    .registers 11

    .line 930
    const/4 v0, 0x0

    if-eqz p0, :cond_13b

    if-gtz p2, :cond_7

    goto/16 :goto_13b

    .line 931
    :cond_7
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->isPdf()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 932
    if-ltz p1, :cond_22

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    if-eqz v1, :cond_22

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    array-length v1, v1

    if-lt p1, v1, :cond_19

    goto :goto_22

    .line 933
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfPages:[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    aget-object p1, v0, p1

    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaPages;->loadPdfBitmap(Lde/telekom/epub/ui/manga/MangaPages$Archive;Lde/telekom/epub/ui/manga/MangaPages$PdfPage;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 932
    :cond_22
    :goto_22
    return-object v0

    .line 935
    :cond_23
    if-ltz p1, :cond_13a

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->entries:[Ljava/lang/String;

    array-length v1, v1

    if-lt p1, v1, :cond_2c

    goto/16 :goto_13a

    .line 936
    :cond_2c
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->zip:Ljava/util/zip/ZipFile;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->entries:[Ljava/lang/String;

    aget-object p1, v2, p1

    invoke-virtual {v1, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    .line 937
    if-nez p1, :cond_39

    return-object v0

    .line 938
    :cond_39
    nop

    .line 940
    :try_start_3a
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 941
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 942
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {v3, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_48
    .catchall {:try_start_3a .. :try_end_48} :catchall_10e

    .line 943
    :try_start_48
    invoke-static {v3, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_10c

    .line 944
    :try_start_4b
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_50

    :catchall_4f
    move-exception v3

    .line 945
    :goto_50
    nop

    .line 946
    :try_start_51
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 947
    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 948
    if-lez v3, :cond_10a

    if-gtz v1, :cond_5b

    goto/16 :goto_10a

    .line 951
    :cond_5b
    nop

    .line 952
    int-to-float v1, p2

    const v4, 0x3f733333    # 0.95f

    mul-float v4, v4, v1

    float-to-int v4, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v5, 0x1

    .line 953
    :goto_68
    const/16 v6, 0x8

    if-ge v5, v6, :cond_74

    mul-int/lit8 v6, v5, 0x2

    div-int v7, v3, v6

    if-lt v7, v4, :cond_74

    move v5, v6

    goto :goto_68

    .line 954
    :cond_74
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 955
    iput v5, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 956
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v4, v3, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 957
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_85
    .catchall {:try_start_51 .. :try_end_85} :catchall_10e

    .line 958
    :try_start_85
    invoke-static {p0, v0, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_89
    .catchall {:try_start_85 .. :try_end_89} :catchall_106

    .line 959
    if-nez v3, :cond_93

    .line 987
    if-eqz p0, :cond_92

    :try_start_8d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_91

    goto :goto_92

    :catchall_91
    move-exception p0

    .line 959
    :cond_92
    :goto_92
    return-object v0

    .line 960
    :cond_93
    :try_start_93
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaPages;->isKccRotated(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_ab

    .line 961
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaPages;->rotateCw(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_a1
    .catchall {:try_start_93 .. :try_end_a1} :catchall_106

    .line 962
    if-nez v3, :cond_ab

    .line 987
    if-eqz p0, :cond_aa

    :try_start_a5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a8
    .catchall {:try_start_a5 .. :try_end_a8} :catchall_a9

    goto :goto_aa

    :catchall_a9
    move-exception p0

    .line 962
    :cond_aa
    :goto_aa
    return-object v0

    .line 964
    :cond_ab
    :try_start_ab
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    .line 965
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 966
    if-lez p1, :cond_fa

    if-gtz v4, :cond_b8

    goto :goto_fa

    .line 970
    :cond_b8
    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 971
    nop

    .line 972
    int-to-float p1, v4

    mul-float p1, p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 974
    const/16 v1, 0x800

    if-le p1, v1, :cond_cd

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    goto :goto_cf

    :cond_cd
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 975
    :goto_cf
    invoke-static {p2, p1, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 976
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 977
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 978
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x6

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 979
    new-instance v5, Landroid/graphics/Rect;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v6, p2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v2, v3, v0, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 980
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 981
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaPages;->toGrayscale(Landroid/graphics/Bitmap;)V
    :try_end_f1
    .catchall {:try_start_ab .. :try_end_f1} :catchall_106

    .line 982
    nop

    .line 987
    if-eqz p0, :cond_f9

    :try_start_f4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_f7
    .catchall {:try_start_f4 .. :try_end_f7} :catchall_f8

    goto :goto_f9

    :catchall_f8
    move-exception p0

    .line 982
    :cond_f9
    :goto_f9
    return-object v1

    .line 967
    :cond_fa
    :goto_fa
    :try_start_fa
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_fd
    .catchall {:try_start_fa .. :try_end_fd} :catchall_106

    .line 968
    nop

    .line 987
    if-eqz p0, :cond_105

    :try_start_100
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_103
    .catchall {:try_start_100 .. :try_end_103} :catchall_104

    goto :goto_105

    :catchall_104
    move-exception p0

    .line 968
    :cond_105
    :goto_105
    return-object v0

    .line 983
    :catchall_106
    move-exception p1

    move-object v3, p0

    move-object p0, p1

    goto :goto_110

    .line 987
    :cond_10a
    :goto_10a
    nop

    .line 948
    return-object v0

    .line 983
    :catchall_10c
    move-exception p0

    goto :goto_110

    :catchall_10e
    move-exception p0

    move-object v3, v0

    .line 984
    :goto_110
    :try_start_110
    const-string p1, "TOLINO_MANGA"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page decode failed: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_128
    .catchall {:try_start_110 .. :try_end_128} :catchall_131

    .line 985
    nop

    .line 987
    if-eqz v3, :cond_130

    :try_start_12b
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_12e
    .catchall {:try_start_12b .. :try_end_12e} :catchall_12f

    goto :goto_130

    :catchall_12f
    move-exception p0

    .line 985
    :cond_130
    :goto_130
    return-object v0

    .line 987
    :catchall_131
    move-exception p0

    if-eqz v3, :cond_139

    :try_start_134
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_137
    .catchall {:try_start_134 .. :try_end_137} :catchall_138

    goto :goto_139

    :catchall_138
    move-exception p1

    .line 988
    :cond_139
    :goto_139
    throw p0

    .line 935
    :cond_13a
    :goto_13a
    return-object v0

    .line 930
    :cond_13b
    :goto_13b
    return-object v0
.end method

.method private static loadPdfBitmap(Lde/telekom/epub/ui/manga/MangaPages$Archive;Lde/telekom/epub/ui/manga/MangaPages$PdfPage;I)Landroid/graphics/Bitmap;
    .registers 10

    .line 1007
    const/4 v0, 0x0

    if-eqz p0, :cond_b4

    if-eqz p1, :cond_b4

    if-gtz p2, :cond_9

    goto/16 :goto_b4

    .line 1008
    :cond_9
    iget v1, p1, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->dataLen:I

    if-lez v1, :cond_b3

    iget v1, p1, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->dataLen:I

    const/high16 v2, 0x2800000

    if-le v1, v2, :cond_15

    goto/16 :goto_b3

    .line 1010
    :cond_15
    :try_start_15
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pdfCtx:Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;

    iget-wide v1, p1, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->dataOff:J

    iget v3, p1, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->dataLen:I

    invoke-static {p0, v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRead(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;JI)[B

    move-result-object p0

    .line 1011
    iget p1, p1, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->width:I

    .line 1012
    nop

    .line 1013
    int-to-float v1, p2

    const v2, 0x3f733333    # 0.95f

    mul-float v2, v2, v1

    float-to-int v2, v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v4, 0x1

    .line 1014
    :goto_2f
    const/16 v5, 0x8

    if-ge v4, v5, :cond_3b

    mul-int/lit8 v5, v4, 0x2

    div-int v6, p1, v5

    if-lt v6, v2, :cond_3b

    move v4, v5

    goto :goto_2f

    .line 1015
    :cond_3b
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1016
    iput v4, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1017
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v2, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 1018
    array-length v2, p0

    const/4 v4, 0x0

    invoke-static {p0, v4, v2, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1019
    if-nez p0, :cond_4f

    return-object v0

    .line 1020
    :cond_4f
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    .line 1021
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 1022
    if-lez p1, :cond_95

    if-gtz v2, :cond_5c

    goto :goto_95

    .line 1026
    :cond_5c
    int-to-float p1, p1

    div-float/2addr v1, p1

    .line 1027
    nop

    .line 1028
    int-to-float p1, v2

    mul-float p1, p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1029
    const/16 v1, 0x800

    if-le p1, v1, :cond_71

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    goto :goto_73

    :cond_71
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 1030
    :goto_73
    invoke-static {p2, p1, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1031
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1032
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 1033
    new-instance v3, Landroid/graphics/Paint;

    const/4 v5, 0x6

    invoke-direct {v3, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 1034
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v4, v4, p2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v2, p0, v0, v5, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 1035
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1036
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaPages;->toGrayscale(Landroid/graphics/Bitmap;)V

    .line 1037
    return-object v1

    .line 1023
    :cond_95
    :goto_95
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_98
    .catchall {:try_start_15 .. :try_end_98} :catchall_99

    .line 1024
    return-object v0

    .line 1038
    :catchall_99
    move-exception p0

    .line 1039
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "pdf page decode failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    return-object v0

    .line 1008
    :cond_b3
    :goto_b3
    return-object v0

    .line 1007
    :cond_b4
    :goto_b4
    return-object v0
.end method

.method private static lower(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 109
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_b

    :cond_5
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_b
    return-object p0
.end method

.method static open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;
    .registers 6

    .line 875
    const/4 v0, 0x0

    if-eqz p0, :cond_a5

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_a5

    .line 876
    :cond_b
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaPages;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".pdf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->openPdf(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object p0

    return-object p0

    .line 877
    :cond_20
    nop

    .line 879
    :try_start_21
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_26
    .catchall {:try_start_21 .. :try_end_26} :catchall_83

    .line 880
    :try_start_26
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, ".epub"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    .line 883
    if-eqz p0, :cond_3f

    .line 884
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaPages;->readEpub(Ljava/util/zip/ZipFile;)Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;

    move-result-object p0

    .line 885
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->pages:Ljava/util/ArrayList;

    .line 886
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->cover:Ljava/lang/String;

    .line 887
    goto :goto_65

    .line 888
    :cond_3f
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaPages;->allImageEntries(Ljava/util/zip/ZipFile;)Ljava/util/ArrayList;

    move-result-object v2

    .line 889
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le p0, v3, :cond_5e

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {v1, p0}, Lde/telekom/epub/ui/manga/MangaPages;->isCoverEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5e

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_5f

    :cond_5e
    move-object p0, v0

    .line 890
    :goto_5f
    nop

    .line 891
    if-eqz p0, :cond_65

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 893
    :cond_65
    :goto_65
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6f

    .line 894
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 895
    return-object v0

    .line 897
    :cond_6f
    new-instance v3, Lde/telekom/epub/ui/manga/MangaPages$Archive;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-direct {v3, v1, v2, p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;-><init>(Ljava/util/zip/ZipFile;[Ljava/lang/String;Ljava/lang/String;)V
    :try_end_80
    .catchall {:try_start_26 .. :try_end_80} :catchall_81

    return-object v3

    .line 898
    :catchall_81
    move-exception p0

    goto :goto_85

    :catchall_83
    move-exception p0

    move-object v1, v0

    .line 899
    :goto_85
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "open archive failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "TOLINO_MANGA"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 900
    if-eqz v1, :cond_a4

    :try_start_9f
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a2
    .catchall {:try_start_9f .. :try_end_a2} :catchall_a3

    goto :goto_a4

    :catchall_a3
    move-exception p0

    .line 901
    :cond_a4
    :goto_a4
    return-object v0

    .line 875
    :cond_a5
    :goto_a5
    return-object v0
.end method

.method private static openPdf(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;
    .registers 11

    .line 626
    nop

    .line 628
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_107

    .line 629
    :try_start_9
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    .line 630
    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-gtz p0, :cond_17

    .line 631
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 632
    return-object v0

    .line 634
    :cond_17
    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/manga/MangaPages;->pdfOpenCtx(Ljava/io/RandomAccessFile;J)Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;

    move-result-object p0

    .line 635
    if-nez p0, :cond_21

    .line 636
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 637
    return-object v0

    .line 639
    :cond_21
    iget v2, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->root:I

    .line 640
    const/4 v3, -0x1

    const/4 v6, 0x0

    if-ltz v2, :cond_34

    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    array-length v7, v7

    if-ge v2, v7, :cond_34

    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    aget-wide v8, v7, v2

    cmp-long v7, v8, v4

    if-gez v7, :cond_58

    .line 641
    :cond_34
    nop

    .line 642
    const/4 v2, 0x0

    :goto_36
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    array-length v7, v7

    if-ge v2, v7, :cond_57

    .line 643
    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    aget-wide v8, v7, v2

    cmp-long v7, v8, v4

    if-gez v7, :cond_44

    goto :goto_54

    .line 644
    :cond_44
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaPages;->pdfObjDict(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Ljava/lang/String;

    move-result-object v7

    .line 645
    if-eqz v7, :cond_54

    const-string v8, "Catalog"

    invoke-static {v7, v8}, Lde/telekom/epub/ui/manga/MangaPages;->pdfIsType(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_54

    .line 646
    nop

    .line 647
    goto :goto_58

    .line 642
    :cond_54
    :goto_54
    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    :cond_57
    const/4 v2, -0x1

    .line 651
    :cond_58
    :goto_58
    if-gez v2, :cond_5e

    .line 652
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 653
    return-object v0

    .line 655
    :cond_5e
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaPages;->pdfObjDict(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Ljava/lang/String;

    move-result-object v2

    .line 656
    if-nez v2, :cond_65

    :goto_64
    goto :goto_6c

    :cond_65
    const-string v3, "/Pages"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    goto :goto_64

    .line 657
    :goto_6c
    if-gez v3, :cond_72

    .line 658
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 659
    return-object v0

    .line 661
    :cond_72
    add-int/lit8 v3, v3, 0x6

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRefAt(Ljava/lang/String;I)I

    move-result v2

    .line 662
    if-gez v2, :cond_7e

    .line 663
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 664
    return-object v0

    .line 666
    :cond_7e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 667
    invoke-static {p0, v2, v3, v6}, Lde/telekom/epub/ui/manga/MangaPages;->pdfCollectPages(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;ILjava/util/ArrayList;I)V

    .line 668
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 669
    const/4 v4, 0x0

    :goto_8c
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_a8

    .line 670
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {p0, v5}, Lde/telekom/epub/ui/manga/MangaPages;->pdfPageImage(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    move-result-object v5

    .line 671
    if-eqz v5, :cond_a5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 669
    :cond_a5
    add-int/lit8 v4, v4, 0x1

    goto :goto_8c

    .line 673
    :cond_a8
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b2

    .line 674
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 675
    return-object v0

    .line 678
    :cond_b2
    nop

    .line 679
    move-object v3, v0

    .line 680
    :goto_b4
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v6, v4, :cond_d9

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    iget v4, v4, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->width:I

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    iget v5, v5, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;->height:I

    if-le v4, v5, :cond_d9

    .line 681
    if-nez v3, :cond_d6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    .line 682
    :cond_d6
    add-int/lit8 v6, v6, 0x1

    goto :goto_b4

    .line 684
    :cond_d9
    if-lez v6, :cond_e9

    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v2, v6, v5}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v2, v4

    .line 685
    :cond_e9
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_f3

    .line 686
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 687
    return-object v0

    .line 689
    :cond_f3
    new-instance v4, Lde/telekom/epub/ui/manga/MangaPages$Archive;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    invoke-direct {v4, p0, v2, v3}, Lde/telekom/epub/ui/manga/MangaPages$Archive;-><init>(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;[Lde/telekom/epub/ui/manga/MangaPages$PdfPage;Lde/telekom/epub/ui/manga/MangaPages$PdfPage;)V
    :try_end_104
    .catchall {:try_start_9 .. :try_end_104} :catchall_105

    return-object v4

    .line 690
    :catchall_105
    move-exception p0

    goto :goto_109

    :catchall_107
    move-exception p0

    move-object v1, v0

    .line 691
    :goto_109
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "open pdf failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "TOLINO_MANGA"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    if-eqz v1, :cond_128

    :try_start_123
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_126
    .catchall {:try_start_123 .. :try_end_126} :catchall_127

    goto :goto_128

    :catchall_127
    move-exception p0

    .line 693
    :cond_128
    :goto_128
    return-object v0
.end method

.method private static pdfArrayRefs(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 453
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 454
    if-nez p0, :cond_8

    return-object v0

    .line 455
    :cond_8
    nop

    .line 456
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    .line 457
    :goto_e
    if-ge v2, v1, :cond_85

    .line 458
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 459
    const/16 v4, 0x30

    if-lt v3, v4, :cond_82

    const/16 v5, 0x39

    if-gt v3, v5, :cond_82

    .line 460
    move v3, v2

    .line 461
    :goto_1d
    if-ge v3, v1, :cond_2e

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v4, :cond_2e

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-gt v6, v5, :cond_2e

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 463
    :cond_2e
    :try_start_2e
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_36
    .catch Ljava/lang/NumberFormatException; {:try_start_2e .. :try_end_36} :catch_7f

    .line 464
    move v6, v3

    .line 465
    :goto_37
    if-ge v6, v1, :cond_46

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v7

    if-eqz v7, :cond_46

    add-int/lit8 v6, v6, 0x1

    goto :goto_37

    .line 466
    :cond_46
    move v7, v6

    .line 467
    :goto_47
    if-ge v7, v1, :cond_58

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v4, :cond_58

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-gt v8, v5, :cond_58

    add-int/lit8 v7, v7, 0x1

    goto :goto_47

    .line 468
    :cond_58
    move v4, v7

    .line 469
    :goto_59
    if-ge v4, v1, :cond_68

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v5

    if-eqz v5, :cond_68

    add-int/lit8 v4, v4, 0x1

    goto :goto_59

    .line 470
    :cond_68
    if-le v7, v6, :cond_7d

    if-ge v4, v1, :cond_7d

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x52

    if-ne v5, v6, :cond_7d

    .line 471
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 472
    add-int/lit8 v3, v4, 0x1

    .line 474
    :cond_7d
    move v2, v3

    goto :goto_84

    .line 463
    :catch_7f
    move-exception v2

    move v2, v3

    goto :goto_e

    .line 475
    :cond_82
    add-int/lit8 v2, v2, 0x1

    .line 477
    :goto_84
    goto :goto_e

    .line 478
    :cond_85
    return-object v0
.end method

.method private static pdfCollectPages(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;ILjava/util/ArrayList;I)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;",
            "I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 698
    if-ltz p1, :cond_b1

    const/16 v0, 0x20

    if-le p3, v0, :cond_8

    goto/16 :goto_b1

    .line 699
    :cond_8
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfObjDict(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Ljava/lang/String;

    move-result-object v0

    .line 700
    if-nez v0, :cond_f

    return-void

    .line 701
    :cond_f
    const-string v1, "Pages"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfIsType(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a1

    .line 702
    nop

    .line 703
    const-string p1, "/Kids"

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    .line 704
    const/4 v1, 0x0

    if-ltz p1, :cond_81

    .line 705
    add-int/lit8 p1, p1, 0x5

    .line 706
    :goto_23
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p1, v2, :cond_36

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_36

    add-int/lit8 p1, p1, 0x1

    goto :goto_23

    .line 707
    :cond_36
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x5d

    const/16 v4, 0x5b

    if-ge p1, v2, :cond_57

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v4, :cond_57

    .line 708
    invoke-virtual {v0, v3, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 709
    if-gez v1, :cond_51

    invoke-virtual {v0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_55

    :cond_51
    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :goto_55
    move-object v1, p1

    .line 710
    goto :goto_81

    .line 711
    :cond_57
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRefAt(Ljava/lang/String;I)I

    move-result p1

    .line 712
    if-ltz p1, :cond_62

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfObjDict(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Ljava/lang/String;

    move-result-object p1

    goto :goto_63

    :cond_62
    move-object p1, v1

    .line 713
    :goto_63
    if-eqz p1, :cond_81

    .line 714
    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 715
    if-gez v0, :cond_6d

    const/4 v2, -0x1

    goto :goto_73

    :cond_6d
    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 716
    :goto_73
    if-ltz v0, :cond_81

    if-gez v2, :cond_7c

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_80

    :cond_7c
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :goto_80
    move-object v1, p1

    .line 720
    :cond_81
    :goto_81
    if-eqz v1, :cond_a0

    .line 721
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfArrayRefs(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 722
    const/4 v0, 0x0

    :goto_88
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_a0

    .line 723
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v2, p3, 0x1

    invoke-static {p0, v1, p2, v2}, Lde/telekom/epub/ui/manga/MangaPages;->pdfCollectPages(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;ILjava/util/ArrayList;I)V

    .line 722
    add-int/lit8 v0, v0, 0x1

    goto :goto_88

    .line 726
    :cond_a0
    return-void

    .line 728
    :cond_a1
    const-string p0, "Page"

    invoke-static {v0, p0}, Lde/telekom/epub/ui/manga/MangaPages;->pdfIsType(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_b0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 729
    :cond_b0
    return-void

    .line 698
    :cond_b1
    :goto_b1
    return-void
.end method

.method private static pdfDoNames([B)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 788
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 789
    if-nez p0, :cond_8

    return-object v0

    .line 790
    :cond_8
    new-instance v1, Ljava/lang/String;

    const-string v2, "ISO-8859-1"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 791
    const/4 p0, 0x0

    .line 792
    :goto_14
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p0, v2, :cond_77

    .line 793
    const/16 v2, 0x2f

    invoke-virtual {v1, v2, p0}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    .line 794
    if-gez p0, :cond_23

    goto :goto_77

    .line 795
    :cond_23
    add-int/lit8 p0, p0, 0x1

    move v2, p0

    .line 796
    :goto_26
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_39

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaPages;->isPdfNameChar(C)Z

    move-result v3

    if-eqz v3, :cond_39

    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 797
    :cond_39
    if-ne v2, p0, :cond_3d

    .line 798
    nop

    .line 799
    goto :goto_14

    .line 801
    :cond_3d
    invoke-virtual {v1, p0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 802
    move v3, v2

    .line 803
    :goto_42
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_55

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-eqz v4, :cond_55

    add-int/lit8 v3, v3, 0x1

    goto :goto_42

    .line 804
    :cond_55
    if-le v3, v2, :cond_74

    const-string v4, "Do"

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_74

    .line 805
    add-int/lit8 v3, v3, 0x2

    .line 806
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_71

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaPages;->isPdfNameChar(C)Z

    move-result v3

    if-nez v3, :cond_74

    :cond_71
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 808
    :cond_74
    nop

    .line 809
    move p0, v2

    goto :goto_14

    .line 810
    :cond_77
    :goto_77
    return-object v0
.end method

.method private static pdfImagePage(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Lde/telekom/epub/ui/manga/MangaPages$PdfPage;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 814
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    if-ltz v1, :cond_a2

    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    array-length v3, v3

    if-ge v1, v3, :cond_a2

    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    aget-wide v4, v3, v1

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-gez v3, :cond_18

    goto/16 :goto_a2

    .line 815
    :cond_18
    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    aget-wide v4, v3, v1

    .line 816
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v8

    .line 817
    cmp-long v1, v4, v6

    if-ltz v1, :cond_a1

    cmp-long v1, v4, v8

    if-ltz v1, :cond_2c

    goto/16 :goto_a1

    .line 818
    :cond_2c
    const-wide/16 v6, 0x1000

    sub-long v10, v8, v4

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v1, v6

    .line 819
    invoke-static {v0, v4, v5, v1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRead(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;JI)[B

    move-result-object v3

    .line 820
    new-instance v6, Ljava/lang/String;

    const-string v7, "ISO-8859-1"

    invoke-direct {v6, v3, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 821
    const-string v7, "stream"

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    .line 822
    if-gez v7, :cond_49

    return-object v2

    .line 823
    :cond_49
    const/4 v10, 0x0

    invoke-virtual {v6, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 824
    const-string v10, "/Image"

    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_57

    return-object v2

    .line 825
    :cond_57
    const-string v10, "/DCTDecode"

    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_60

    return-object v2

    .line 826
    :cond_60
    const-string v10, "/Width"

    invoke-static {v0, v6, v10}, Lde/telekom/epub/ui/manga/MangaPages;->pdfIntValue(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;Ljava/lang/String;Ljava/lang/String;)I

    move-result v15

    .line 827
    const-string v10, "/Height"

    invoke-static {v0, v6, v10}, Lde/telekom/epub/ui/manga/MangaPages;->pdfIntValue(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;Ljava/lang/String;Ljava/lang/String;)I

    move-result v16

    .line 828
    const-string v10, "/Length"

    invoke-static {v0, v6, v10}, Lde/telekom/epub/ui/manga/MangaPages;->pdfIntValue(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    .line 829
    if-lez v15, :cond_a0

    if-lez v16, :cond_a0

    if-gtz v14, :cond_79

    goto :goto_a0

    .line 830
    :cond_79
    add-int/lit8 v7, v7, 0x6

    .line 831
    if-ge v7, v1, :cond_85

    aget-byte v0, v3, v7

    const/16 v6, 0xd

    if-ne v0, v6, :cond_85

    add-int/lit8 v7, v7, 0x1

    .line 832
    :cond_85
    if-ge v7, v1, :cond_8f

    aget-byte v0, v3, v7

    const/16 v1, 0xa

    if-ne v0, v1, :cond_8f

    add-int/lit8 v7, v7, 0x1

    .line 833
    :cond_8f
    int-to-long v0, v7

    add-long v12, v4, v0

    .line 834
    int-to-long v0, v14

    add-long/2addr v0, v12

    cmp-long v3, v0, v8

    if-lez v3, :cond_99

    return-object v2

    .line 835
    :cond_99
    new-instance v0, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    move-object v11, v0

    invoke-direct/range {v11 .. v16}, Lde/telekom/epub/ui/manga/MangaPages$PdfPage;-><init>(JIII)V

    return-object v0

    .line 829
    :cond_a0
    :goto_a0
    return-object v2

    .line 817
    :cond_a1
    :goto_a1
    return-object v2

    .line 814
    :cond_a2
    :goto_a2
    return-object v2
.end method

.method private static pdfInflate([B)[B
    .registers 6

    .line 538
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 539
    :cond_4
    new-instance v1, Ljava/util/zip/Inflater;

    invoke-direct {v1}, Ljava/util/zip/Inflater;-><init>()V

    .line 541
    :try_start_9
    invoke-virtual {v1, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 542
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x2

    const/16 v3, 0x100

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {v2, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 543
    const/16 p0, 0x1000

    new-array p0, p0, [B

    .line 544
    :goto_1e
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->finished()Z

    move-result v3

    if-nez v3, :cond_39

    .line 545
    invoke-virtual {v1, p0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v3

    .line 546
    if-gtz v3, :cond_34

    .line 547
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result p0

    if-nez p0, :cond_39

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsDictionary()Z

    goto :goto_39

    .line 550
    :cond_34
    const/4 v4, 0x0

    invoke-virtual {v2, p0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 551
    goto :goto_1e

    .line 552
    :cond_39
    :goto_39
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_3d
    .catchall {:try_start_9 .. :try_end_3d} :catchall_41

    .line 556
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    .line 552
    return-object p0

    .line 553
    :catchall_41
    move-exception p0

    .line 554
    nop

    .line 556
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    .line 554
    return-object v0
.end method

.method private static pdfIntValue(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;Ljava/lang/String;Ljava/lang/String;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 510
    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    .line 511
    :cond_4
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 512
    if-gez v1, :cond_b

    return v0

    .line 513
    :cond_b
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr v1, p2

    .line 514
    :goto_10
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-ge v1, p2, :cond_23

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result p2

    if-eqz p2, :cond_23

    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 515
    :cond_23
    move p2, v1

    .line 516
    :goto_24
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x39

    const/16 v4, 0x30

    if-ge p2, v2, :cond_3d

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-lt v2, v4, :cond_3d

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-gt v2, v3, :cond_3d

    add-int/lit8 p2, p2, 0x1

    goto :goto_24

    .line 517
    :cond_3d
    if-ne p2, v1, :cond_40

    return v0

    .line 519
    :cond_40
    :try_start_40
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_48
    .catch Ljava/lang/NumberFormatException; {:try_start_40 .. :try_end_48} :catch_b4

    .line 520
    nop

    .line 521
    :goto_49
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p2, v2, :cond_5c

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_5c

    add-int/lit8 p2, p2, 0x1

    goto :goto_49

    .line 522
    :cond_5c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p2, v2, :cond_b3

    const-string v2, "0 R"

    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_b3

    .line 523
    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfObjDict(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Ljava/lang/String;

    move-result-object p0

    .line 524
    if-nez p0, :cond_71

    return v0

    .line 525
    :cond_71
    const-string p1, "obj"

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    .line 526
    if-gez p1, :cond_7a

    return v0

    .line 527
    :cond_7a
    add-int/lit8 p1, p1, 0x3

    .line 528
    :goto_7c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    if-ge p1, p2, :cond_8f

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result p2

    if-eqz p2, :cond_8f

    add-int/lit8 p1, p1, 0x1

    goto :goto_7c

    .line 529
    :cond_8f
    move p2, p1

    .line 530
    :goto_90
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p2, v1, :cond_a5

    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-lt v1, v4, :cond_a5

    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-gt v1, v3, :cond_a5

    add-int/lit8 p2, p2, 0x1

    goto :goto_90

    .line 531
    :cond_a5
    if-ne p2, p1, :cond_a8

    return v0

    .line 532
    :cond_a8
    :try_start_a8
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_b0
    .catch Ljava/lang/NumberFormatException; {:try_start_a8 .. :try_end_b0} :catch_b1

    return p0

    :catch_b1
    move-exception p0

    return v0

    .line 534
    :cond_b3
    return v1

    .line 519
    :catch_b4
    move-exception p0

    return v0
.end method

.method private static pdfIsType(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 482
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 483
    :cond_4
    const-string v1, "/Type"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 484
    if-gez v1, :cond_d

    return v0

    .line 485
    :cond_d
    add-int/lit8 v1, v1, 0x5

    .line 486
    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_22

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_22

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 487
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 488
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_3c

    return v0

    .line 489
    :cond_3c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v1, p1

    .line 490
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v1, p1, :cond_51

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->isPdfNameChar(C)Z

    move-result p0

    if-nez p0, :cond_52

    :cond_51
    const/4 v0, 0x1

    :cond_52
    return v0
.end method

.method private static pdfObjDict(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 494
    const/4 v0, 0x0

    if-ltz p1, :cond_5b

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    array-length v1, v1

    if-ge p1, v1, :cond_5b

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    aget-wide v2, v1, p1

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gez v1, :cond_13

    goto :goto_5b

    .line 495
    :cond_13
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    aget-wide v2, v1, p1

    .line 496
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    .line 497
    cmp-long p1, v2, v4

    if-ltz p1, :cond_5a

    cmp-long p1, v2, v6

    if-ltz p1, :cond_26

    goto :goto_5a

    .line 498
    :cond_26
    const-wide/16 v0, 0x2000

    sub-long/2addr v6, v2

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p1, v0

    .line 499
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, v2, v3, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRead(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;JI)[B

    move-result-object p0

    const-string p1, "ISO-8859-1"

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 500
    const-string p0, "endobj"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    .line 501
    const-string p1, "stream"

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    .line 502
    nop

    .line 503
    if-ltz p0, :cond_49

    goto :goto_4a

    :cond_49
    const/4 p0, -0x1

    .line 504
    :goto_4a
    if-ltz p1, :cond_51

    if-ltz p0, :cond_50

    if-ge p1, p0, :cond_51

    :cond_50
    goto :goto_52

    .line 505
    :cond_51
    move p1, p0

    :goto_52
    if-ltz p1, :cond_59

    const/4 p0, 0x0

    invoke-virtual {v0, p0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 506
    :cond_59
    return-object v0

    .line 497
    :cond_5a
    :goto_5a
    return-object v0

    .line 494
    :cond_5b
    :goto_5b
    return-object v0
.end method

.method private static pdfOpenCtx(Ljava/io/RandomAccessFile;J)Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 561
    const-wide/16 v0, 0x1000

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    .line 562
    new-instance v0, Ljava/lang/String;

    int-to-long v2, v1

    sub-long v2, p1, v2

    invoke-static {p0, v2, v3, v1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfReadRaw(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v1

    const-string v2, "ISO-8859-1"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 563
    const-string v1, "startxref"

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 564
    const/4 v3, 0x0

    if-gez v1, :cond_1f

    return-object v3

    .line 565
    :cond_1f
    add-int/lit8 v1, v1, 0x9

    .line 566
    :goto_21
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_34

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-eqz v4, :cond_34

    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 567
    :cond_34
    move v4, v1

    .line 568
    :goto_35
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_4e

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x30

    if-lt v5, v6, :cond_4e

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x39

    if-gt v5, v6, :cond_4e

    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    .line 569
    :cond_4e
    if-ne v4, v1, :cond_51

    return-object v3

    .line 570
    :cond_51
    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 571
    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-ltz v6, :cond_193

    cmp-long v4, v0, p1

    if-ltz v4, :cond_65

    goto/16 :goto_193

    .line 572
    :cond_65
    sub-long/2addr p1, v0

    const-wide/32 v4, 0x100000

    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p2, p1

    .line 573
    new-instance p1, Ljava/lang/String;

    invoke-static {p0, v0, v1, p2}, Lde/telekom/epub/ui/manga/MangaPages;->pdfReadRaw(Ljava/io/RandomAccessFile;JI)[B

    move-result-object p2

    invoke-direct {p1, p2, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 574
    const-string p2, "xref"

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    .line 575
    if-gez p2, :cond_80

    return-object v3

    .line 576
    :cond_80
    if-lez p2, :cond_86

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 577
    :cond_86
    const-string p2, "\\r\\n|\\n|\\r"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 578
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 579
    const/4 v1, 0x1

    const/4 v2, 0x1

    .line 580
    :cond_93
    :goto_93
    array-length v4, p2

    const-string v5, "trailer"

    const/4 v6, 0x0

    if-ge v2, v4, :cond_111

    .line 581
    aget-object v4, p2, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 582
    add-int/lit8 v2, v2, 0x1

    .line 583
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_93

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ae

    goto :goto_93

    .line 584
    :cond_ae
    const-string v5, "\\s+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 585
    array-length v5, v4

    const/4 v7, 0x2

    if-eq v5, v7, :cond_b9

    goto :goto_93

    .line 588
    :cond_b9
    :try_start_b9
    aget-object v5, v4, v6

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 589
    aget-object v4, v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_c5
    .catch Ljava/lang/NumberFormatException; {:try_start_b9 .. :try_end_c5} :catch_10f

    .line 592
    nop

    .line 593
    const/4 v7, 0x0

    :goto_c7
    if-ge v7, v4, :cond_10e

    array-length v8, p2

    if-ge v2, v8, :cond_10e

    .line 594
    aget-object v8, p2, v2

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 595
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x12

    if-lt v9, v10, :cond_109

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v1

    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x6e

    if-eq v9, v10, :cond_e8

    goto :goto_109

    .line 596
    :cond_e8
    const/16 v9, 0x20

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 597
    if-gtz v9, :cond_f1

    goto :goto_109

    .line 599
    :cond_f1
    :try_start_f1
    invoke-virtual {v8, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 600
    add-int v10, v5, v7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v0, v10, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_106
    .catch Ljava/lang/NumberFormatException; {:try_start_f1 .. :try_end_106} :catch_107

    goto :goto_108

    .line 601
    :catch_107
    move-exception v8

    :goto_108
    nop

    .line 593
    :cond_109
    :goto_109
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_c7

    .line 603
    :cond_10e
    goto :goto_93

    .line 590
    :catch_10f
    move-exception v4

    .line 591
    goto :goto_93

    .line 604
    :cond_111
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_118

    return-object v3

    .line 605
    :cond_118
    nop

    .line 606
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v2, 0x0

    :goto_122
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 607
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v1

    if-le v4, v2, :cond_13a

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v2, v1

    .line 608
    :cond_13a
    goto :goto_122

    .line 609
    :cond_13b
    new-array p2, v2, [J

    .line 610
    nop

    :goto_13e
    if-ge v6, v2, :cond_147

    const-wide/16 v3, -0x1

    aput-wide v3, p2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_13e

    .line 611
    :cond_147
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_176

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 612
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 613
    if-ltz v3, :cond_175

    if-ge v3, v2, :cond_175

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    aput-wide v6, p2, v3

    .line 614
    :cond_175
    goto :goto_14f

    .line 615
    :cond_176
    nop

    .line 616
    invoke-virtual {p1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 617
    if-ltz v0, :cond_18c

    .line 618
    const-string v1, "/Root"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 619
    if-ltz v0, :cond_18c

    add-int/lit8 v0, v0, 0x5

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRefAt(Ljava/lang/String;I)I

    move-result p1

    goto :goto_18d

    .line 621
    :cond_18c
    const/4 p1, -0x1

    :goto_18d
    new-instance v0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;

    invoke-direct {v0, p0, p2, p1}, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;-><init>(Ljava/io/RandomAccessFile;[JI)V

    return-object v0

    .line 571
    :cond_193
    :goto_193
    return-object v3
.end method

.method private static pdfPageImage(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Lde/telekom/epub/ui/manga/MangaPages$PdfPage;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 839
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfObjDict(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Ljava/lang/String;

    move-result-object p1

    .line 840
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return-object v0

    .line 841
    :cond_8
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfXObjects(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v1

    .line 842
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    return-object v0

    .line 843
    :cond_13
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 844
    const-string v3, "/Contents"

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 845
    const/4 v4, 0x0

    if-ltz v3, :cond_a7

    .line 846
    add-int/lit8 v3, v3, 0x9

    .line 847
    :goto_23
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_36

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v5

    if-eqz v5, :cond_36

    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 848
    :cond_36
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 849
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v3, v6, :cond_5f

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x5b

    if-ne v6, v7, :cond_5f

    .line 850
    const/16 v5, 0x5d

    invoke-virtual {p1, v5, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 851
    if-gez v5, :cond_56

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_5a

    :cond_56
    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :goto_5a
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfArrayRefs(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    .line 852
    goto :goto_6c

    .line 853
    :cond_5f
    invoke-static {p1, v3}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRefAt(Ljava/lang/String;I)I

    move-result p1

    .line 854
    if-ltz p1, :cond_6c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 856
    :cond_6c
    :goto_6c
    const/4 p1, 0x0

    :goto_6d
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p1, v3, :cond_a7

    .line 857
    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaPages;->pdfStream(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)[B

    move-result-object v3

    .line 858
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaPages;->pdfDoNames([B)Ljava/util/ArrayList;

    move-result-object v3

    .line 859
    const/4 v6, 0x0

    :goto_86
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_a4

    .line 860
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 861
    if-eqz v7, :cond_a1

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a1

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 859
    :cond_a1
    add-int/lit8 v6, v6, 0x1

    goto :goto_86

    .line 856
    :cond_a4
    add-int/lit8 p1, p1, 0x1

    goto :goto_6d

    .line 865
    :cond_a7
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_b4

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 866
    :cond_b4
    nop

    :goto_b5
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v4, p1, :cond_cf

    .line 867
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfImagePage(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Lde/telekom/epub/ui/manga/MangaPages$PdfPage;

    move-result-object p1

    .line 868
    if-eqz p1, :cond_cc

    return-object p1

    .line 866
    :cond_cc
    add-int/lit8 v4, v4, 0x1

    goto :goto_b5

    .line 870
    :cond_cf
    return-object v0
.end method

.method private static pdfRead(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;JI)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 426
    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->raf:Ljava/io/RandomAccessFile;

    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/MangaPages;->pdfReadRaw(Ljava/io/RandomAccessFile;JI)[B

    move-result-object p0

    return-object p0
.end method

.method private static pdfReadRaw(Ljava/io/RandomAccessFile;JI)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 417
    new-array p3, p3, [B

    .line 418
    monitor-enter p0

    .line 419
    :try_start_3
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 420
    invoke-virtual {p0, p3}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 421
    monitor-exit p0

    .line 422
    return-object p3

    .line 421
    :catchall_b
    move-exception p1

    monitor-exit p0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method private static pdfRefAt(Ljava/lang/String;I)I
    .registers 9

    .line 435
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 436
    :goto_4
    if-ge p1, v0, :cond_13

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-eqz v1, :cond_13

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 437
    :cond_13
    move v1, p1

    .line 438
    :goto_14
    const/16 v2, 0x39

    const/16 v3, 0x30

    if-ge v1, v0, :cond_29

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v3, :cond_29

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-gt v4, v2, :cond_29

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 439
    :cond_29
    const/4 v4, -0x1

    if-ne v1, p1, :cond_2d

    return v4

    .line 441
    :cond_2d
    :try_start_2d
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_35
    .catch Ljava/lang/NumberFormatException; {:try_start_2d .. :try_end_35} :catch_75

    .line 442
    nop

    .line 443
    :goto_36
    if-ge v1, v0, :cond_45

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v5

    if-eqz v5, :cond_45

    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    .line 444
    :cond_45
    move v5, v1

    .line 445
    :goto_46
    if-ge v5, v0, :cond_57

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v3, :cond_57

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-gt v6, v2, :cond_57

    add-int/lit8 v5, v5, 0x1

    goto :goto_46

    .line 446
    :cond_57
    move v2, v5

    .line 447
    :goto_58
    if-ge v2, v0, :cond_67

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v3

    if-eqz v3, :cond_67

    add-int/lit8 v2, v2, 0x1

    goto :goto_58

    .line 448
    :cond_67
    if-le v5, v1, :cond_74

    if-ge v2, v0, :cond_74

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x52

    if-ne p0, v0, :cond_74

    return p1

    .line 449
    :cond_74
    return v4

    .line 441
    :catch_75
    move-exception p0

    return v4
.end method

.method private static pdfStream(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)[B
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 767
    const/4 v0, 0x0

    if-ltz p1, :cond_84

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    array-length v1, v1

    if-ge p1, v1, :cond_84

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    aget-wide v2, v1, p1

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gez v1, :cond_14

    goto/16 :goto_84

    .line 768
    :cond_14
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->offsets:[J

    aget-wide v2, v1, p1

    .line 769
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    .line 770
    cmp-long p1, v2, v4

    if-ltz p1, :cond_83

    cmp-long p1, v2, v6

    if-ltz p1, :cond_27

    goto :goto_83

    .line 771
    :cond_27
    const-wide/16 v4, 0x1000

    sub-long v8, v6, v2

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int p1, v4

    .line 772
    invoke-static {p0, v2, v3, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRead(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;JI)[B

    move-result-object v1

    .line 773
    new-instance v4, Ljava/lang/String;

    const-string v5, "ISO-8859-1"

    invoke-direct {v4, v1, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 774
    const-string v5, "stream"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 775
    if-gez v5, :cond_44

    return-object v0

    .line 776
    :cond_44
    const/4 v8, 0x0

    invoke-virtual {v4, v8, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 777
    add-int/lit8 v5, v5, 0x6

    .line 778
    if-ge v5, p1, :cond_55

    aget-byte v8, v1, v5

    const/16 v9, 0xd

    if-ne v8, v9, :cond_55

    add-int/lit8 v5, v5, 0x1

    .line 779
    :cond_55
    if-ge v5, p1, :cond_5f

    aget-byte p1, v1, v5

    const/16 v1, 0xa

    if-ne p1, v1, :cond_5f

    add-int/lit8 v5, v5, 0x1

    .line 780
    :cond_5f
    const-string p1, "/Length"

    invoke-static {p0, v4, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfIntValue(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 781
    if-lez p1, :cond_82

    int-to-long v8, v5

    add-long/2addr v2, v8

    int-to-long v8, p1

    add-long/2addr v8, v2

    cmp-long v1, v8, v6

    if-lez v1, :cond_70

    goto :goto_82

    .line 782
    :cond_70
    invoke-static {p0, v2, v3, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRead(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;JI)[B

    move-result-object p0

    .line 783
    const-string p1, "/FlateDecode"

    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_81

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->pdfInflate([B)[B

    move-result-object p0

    return-object p0

    .line 784
    :cond_81
    return-object p0

    .line 781
    :cond_82
    :goto_82
    return-object v0

    .line 770
    :cond_83
    :goto_83
    return-object v0

    .line 767
    :cond_84
    :goto_84
    return-object v0
.end method

.method private static pdfXObjects(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;Ljava/lang/String;)Ljava/util/HashMap;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 732
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 733
    if-nez p1, :cond_8

    return-object v0

    .line 734
    :cond_8
    const-string v1, "/XObject"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 735
    if-gez v1, :cond_11

    return-object v0

    .line 736
    :cond_11
    add-int/lit8 v1, v1, 0x8

    .line 737
    :goto_13
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_26

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_26

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 738
    :cond_26
    nop

    .line 739
    const-string v2, "<<"

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v3

    const-string v4, ">>"

    if-eqz v3, :cond_43

    .line 740
    add-int/lit8 v1, v1, 0x2

    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    .line 741
    if-gez p0, :cond_3e

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_42

    :cond_3e
    invoke-virtual {p1, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 742
    :goto_42
    goto :goto_6a

    .line 743
    :cond_43
    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRefAt(Ljava/lang/String;I)I

    move-result p1

    .line 744
    if-ltz p1, :cond_69

    .line 745
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->pdfObjDict(Lde/telekom/epub/ui/manga/MangaPages$PdfCtx;I)Ljava/lang/String;

    move-result-object p0

    .line 746
    if-nez p0, :cond_51

    const/4 p1, -0x1

    goto :goto_55

    :cond_51
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    .line 747
    :goto_55
    if-ltz p1, :cond_69

    .line 748
    add-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, v4, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 749
    if-gez v1, :cond_64

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_6a

    :cond_64
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_6a

    .line 753
    :cond_69
    const/4 p0, 0x0

    :goto_6a
    if-nez p0, :cond_6d

    return-object v0

    .line 754
    :cond_6d
    const/4 p1, 0x0

    .line 755
    :goto_6e
    const/16 v1, 0x2f

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    if-ltz p1, :cond_a9

    .line 756
    add-int/lit8 v1, p1, 0x1

    move v2, v1

    .line 757
    :goto_79
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_8c

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaPages;->isPdfNameChar(C)Z

    move-result v3

    if-eqz v3, :cond_8c

    add-int/lit8 v2, v2, 0x1

    goto :goto_79

    .line 758
    :cond_8c
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 759
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaPages;->pdfRefAt(Ljava/lang/String;I)I

    move-result v4

    .line 760
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_a3

    if-ltz v4, :cond_a3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 761
    :cond_a3
    if-le v2, p1, :cond_a7

    move p1, v2

    goto :goto_a8

    :cond_a7
    move p1, v1

    .line 762
    :goto_a8
    goto :goto_6e

    .line 763
    :cond_a9
    return-object v0
.end method

.method private static readEntryText(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;
    .registers 9

    .line 220
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaPages;->findZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 221
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return-object v0

    .line 222
    :cond_8
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    .line 223
    if-nez p1, :cond_f

    return-object v0

    .line 224
    :cond_f
    nop

    .line 226
    :try_start_10
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_4a

    .line 227
    :try_start_14
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 228
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 229
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 231
    :goto_1f
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_35

    .line 232
    sub-int v5, p2, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 233
    if-lez v5, :cond_30

    invoke-virtual {p1, v1, v2, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 234
    :cond_30
    add-int/2addr v3, v4

    .line 235
    if-lt v3, p2, :cond_34

    goto :goto_35

    .line 236
    :cond_34
    goto :goto_1f

    .line 237
    :cond_35
    :goto_35
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-direct {p2, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_40
    .catchall {:try_start_14 .. :try_end_40} :catchall_48

    .line 241
    if-eqz p0, :cond_47

    :try_start_42
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    goto :goto_47

    :catchall_46
    move-exception p0

    .line 237
    :cond_47
    :goto_47
    return-object p2

    .line 238
    :catchall_48
    move-exception p1

    goto :goto_4c

    :catchall_4a
    move-exception p0

    move-object p0, v0

    .line 239
    :goto_4c
    nop

    .line 241
    if-eqz p0, :cond_54

    :try_start_4f
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_53

    goto :goto_54

    :catchall_53
    move-exception p0

    .line 239
    :cond_54
    :goto_54
    return-object v0
.end method

.method private static readEpub(Ljava/util/zip/ZipFile;)Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;
    .registers 12

    .line 355
    new-instance v0, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;-><init>(Lde/telekom/epub/ui/manga/MangaPages$1;)V

    .line 356
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->findOpf(Ljava/util/zip/ZipFile;)Ljava/lang/String;

    move-result-object v2

    .line 357
    if-nez v2, :cond_e

    move-object v3, v1

    goto :goto_14

    :cond_e
    const/high16 v3, 0x80000

    invoke-static {p0, v2, v3}, Lde/telekom/epub/ui/manga/MangaPages;->readEntryText(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 358
    :goto_14
    if-nez v3, :cond_1a

    .line 359
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaPages;->fallbackEpub(Ljava/util/zip/ZipFile;Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;)V

    .line 360
    return-object v0

    .line 362
    :cond_1a
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaPages;->dirOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 363
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 364
    nop

    .line 365
    nop

    .line 366
    const-string v5, "item"

    invoke-static {v3, v5}, Lde/telekom/epub/ui/manga/MangaPages;->tags(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v6, v1

    :goto_30
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v8, "href"

    if-eqz v7, :cond_7d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 367
    const-string v9, "id"

    invoke-static {v7, v9}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 368
    invoke-static {v7, v8}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 369
    if-nez v8, :cond_4b

    goto :goto_30

    .line 370
    :cond_4b
    invoke-static {v2, v8}, Lde/telekom/epub/ui/manga/MangaPages;->resolvePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 371
    if-eqz v9, :cond_54

    invoke-virtual {v4, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    :cond_54
    const-string v9, "properties"

    invoke-static {v7, v9}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 373
    if-eqz v7, :cond_7c

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, " cover-image "

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7c

    move-object v6, v8

    .line 374
    :cond_7c
    goto :goto_30

    .line 375
    :cond_7d
    const-string v2, "meta"

    invoke-static {v3, v2}, Lde/telekom/epub/ui/manga/MangaPages;->tags(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v5, v1

    :goto_88
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ab

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 376
    const-string v9, "name"

    invoke-static {v7, v9}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 377
    if-eqz v9, :cond_aa

    const-string v10, "cover"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_aa

    const-string v5, "content"

    invoke-static {v7, v5}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 378
    :cond_aa
    goto :goto_88

    .line 379
    :cond_ab
    if-nez v6, :cond_b6

    if-eqz v5, :cond_b6

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    .line 380
    :cond_b6
    if-eqz v6, :cond_bc

    invoke-static {p0, v6}, Lde/telekom/epub/ui/manga/MangaPages;->findZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 382
    :cond_bc
    const-string v2, "itemref"

    invoke-static {v3, v2}, Lde/telekom/epub/ui/manga/MangaPages;->tags(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_15a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 383
    const-string v5, "idref"

    invoke-static {v3, v5}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 384
    if-nez v3, :cond_db

    goto :goto_c6

    .line 385
    :cond_db
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 386
    if-nez v3, :cond_e4

    goto :goto_c6

    .line 387
    :cond_e4
    const/high16 v5, 0x40000

    invoke-static {p0, v3, v5}, Lde/telekom/epub/ui/manga/MangaPages;->readEntryText(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 388
    if-nez v5, :cond_ed

    goto :goto_c6

    .line 389
    :cond_ed
    nop

    .line 390
    const-string v7, "img"

    invoke-static {v5, v7}, Lde/telekom/epub/ui/manga/MangaPages;->tags(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    .line 391
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    const/4 v10, 0x0

    if-nez v9, :cond_108

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v9, "src"

    invoke-static {v7, v9}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_109

    :cond_108
    move-object v7, v1

    .line 392
    :goto_109
    if-nez v7, :cond_12f

    .line 393
    const-string v9, "image"

    invoke-static {v5, v9}, Lde/telekom/epub/ui/manga/MangaPages;->tags(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    .line 394
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_12f

    .line 395
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v9, "xlink:href"

    invoke-static {v7, v9}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 396
    if-nez v7, :cond_12f

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v8}, Lde/telekom/epub/ui/manga/MangaPages;->attr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 399
    :cond_12f
    if-nez v7, :cond_132

    goto :goto_c6

    .line 400
    :cond_132
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaPages;->dirOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lde/telekom/epub/ui/manga/MangaPages;->resolvePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 401
    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaPages;->findZipEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 402
    if-nez v3, :cond_141

    goto :goto_c6

    .line 403
    :cond_141
    if-eqz v6, :cond_14b

    invoke-virtual {v3, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_14b

    goto/16 :goto_c6

    .line 404
    :cond_14b
    iget-object v5, v0, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->pages:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_158

    iget-object v5, v0, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->pages:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 405
    :cond_158
    goto/16 :goto_c6

    .line 406
    :cond_15a
    iget-object v1, v0, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->pages:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_166

    .line 407
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaPages;->fallbackEpub(Ljava/util/zip/ZipFile;Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;)V

    goto :goto_168

    .line 409
    :cond_166
    iput-object v6, v0, Lde/telekom/epub/ui/manga/MangaPages$EpubIndex;->cover:Ljava/lang/String;

    .line 411
    :goto_168
    return-object v0
.end method

.method static readingEntries(Ljava/util/zip/ZipFile;)Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/zip/ZipFile;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 191
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->allImageEntries(Ljava/util/zip/ZipFile;)Ljava/util/ArrayList;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_1b

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaPages;->isCoverEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 193
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 195
    :cond_1b
    return-object v0
.end method

.method private static resolvePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 251
    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 252
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 253
    const/16 v0, 0x23

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 254
    const/4 v1, 0x0

    if-ltz v0, :cond_15

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 255
    :cond_15
    const/16 v0, 0x3f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 256
    if-ltz v0, :cond_21

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 258
    :cond_21
    :try_start_21
    const-string v0, "+"

    const-string v2, "%2B"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-static {v0, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_30

    goto :goto_31

    .line 259
    :catchall_30
    move-exception v0

    :goto_31
    nop

    .line 260
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_40

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_51

    :cond_40
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 261
    :goto_51
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 262
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 263
    array-length v0, p0

    const/4 v2, 0x0

    :goto_5c
    if-ge v2, v0, :cond_8c

    aget-object v4, p0, v2

    .line 264
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_89

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6f

    goto :goto_89

    .line 265
    :cond_6f
    const-string v5, ".."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_86

    .line 266
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_89

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_89

    .line 268
    :cond_86
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 263
    :cond_89
    :goto_89
    add-int/lit8 v2, v2, 0x1

    goto :goto_5c

    .line 271
    :cond_8c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 272
    nop

    :goto_92
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_ab

    .line 273
    if-lez v1, :cond_9f

    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 274
    :cond_9f
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    add-int/lit8 v1, v1, 0x1

    goto :goto_92

    .line 276
    :cond_ab
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static rotateCw(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 8

    .line 906
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 908
    :cond_4
    :try_start_4
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 909
    const/high16 v0, 0x42b40000    # 90.0f

    invoke-virtual {v5, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 910
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 911
    if-eqz v0, :cond_26

    if-eq v0, p0, :cond_26

    .line 912
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_25
    .catchall {:try_start_4 .. :try_end_25} :catchall_2a

    .line 913
    return-object v0

    .line 915
    :cond_26
    if-eqz v0, :cond_29

    move-object p0, v0

    :cond_29
    return-object p0

    .line 916
    :catchall_2a
    move-exception v0

    .line 917
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rotate failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 918
    return-object p0
.end method

.method private static tags(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 307
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 308
    if-eqz p0, :cond_5e

    if-nez p1, :cond_a

    goto :goto_5e

    .line 309
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 310
    const/4 v1, 0x0

    .line 311
    :goto_1e
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_5d

    .line 312
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    .line 313
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_48

    .line 314
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 315
    invoke-static {v3}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-nez v4, :cond_45

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_45

    const/16 v4, 0x3a

    if-eq v3, v4, :cond_45

    const/16 v4, 0x5f

    if-ne v3, v4, :cond_48

    .line 316
    :cond_45
    nop

    .line 317
    move v1, v2

    goto :goto_1e

    .line 320
    :cond_48
    const/16 v3, 0x3e

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 321
    if-gez v2, :cond_51

    goto :goto_5d

    .line 322
    :cond_51
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 323
    nop

    .line 324
    move v1, v2

    goto :goto_1e

    .line 325
    :cond_5d
    :goto_5d
    return-object v0

    .line 308
    :cond_5e
    :goto_5e
    return-object v0
.end method

.method private static toGrayscale(Landroid/graphics/Bitmap;)V
    .registers 17

    .line 1046
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 1047
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 1048
    if-lez v8, :cond_7a

    if-gtz v9, :cond_e

    goto/16 :goto_7a

    .line 1050
    :cond_e
    const/16 v10, 0x80

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v0

    mul-int v0, v0, v8

    new-array v0, v0, [I

    .line 1051
    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_1a
    if-ge v12, v9, :cond_79

    .line 1052
    sub-int v1, v9, v12

    invoke-static {v10, v1}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 1053
    mul-int v14, v8, v13

    .line 1054
    array-length v1, v0

    if-ge v1, v14, :cond_29

    new-array v0, v14, [I

    :cond_29
    move-object v15, v0

    .line 1055
    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object v1, v15

    move v3, v8

    move v5, v12

    move v6, v8

    move v7, v13

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1056
    const/4 v0, 0x0

    :goto_37
    if-ge v0, v14, :cond_69

    .line 1057
    aget v1, v15, v0

    .line 1058
    shr-int/lit8 v2, v1, 0x10

    const/16 v3, 0xff

    and-int/2addr v2, v3

    .line 1059
    shr-int/lit8 v4, v1, 0x8

    and-int/2addr v4, v3

    .line 1060
    and-int/2addr v1, v3

    .line 1061
    mul-int/lit8 v2, v2, 0x4d

    mul-int/lit16 v4, v4, 0x96

    add-int/2addr v2, v4

    mul-int/lit8 v1, v1, 0x1d

    add-int/2addr v2, v1

    shr-int/lit8 v1, v2, 0x8

    .line 1062
    sub-int/2addr v1, v10

    mul-int/lit8 v1, v1, 0x76

    div-int/lit8 v1, v1, 0x64

    add-int/2addr v1, v10

    .line 1063
    if-gez v1, :cond_57

    const/4 v1, 0x0

    .line 1064
    :cond_57
    if-le v1, v3, :cond_5a

    goto :goto_5b

    :cond_5a
    move v3, v1

    .line 1065
    :goto_5b
    const/high16 v1, -0x1000000

    shl-int/lit8 v2, v3, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v3, 0x8

    or-int/2addr v1, v2

    or-int/2addr v1, v3

    aput v1, v15, v0

    .line 1056
    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    .line 1067
    :cond_69
    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object v1, v15

    move v3, v8

    move v5, v12

    move v6, v8

    move v7, v13

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1051
    add-int/lit16 v12, v12, 0x80

    move-object v0, v15

    goto :goto_1a

    .line 1069
    :cond_79
    return-void

    .line 1048
    :cond_7a
    :goto_7a
    return-void
.end method
