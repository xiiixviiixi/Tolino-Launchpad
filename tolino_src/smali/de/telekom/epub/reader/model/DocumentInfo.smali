.class public Lde/telekom/epub/reader/model/DocumentInfo;
.super Ljava/lang/Object;
.source "DocumentInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;

.field public static final INTENT_EXTRA:Ljava/lang/String; = "documentInfo"


# instance fields
.field private abstact:Ljava/lang/String;

.field private authorName:Ljava/lang/String;

.field private bookTitle:Ljava/lang/String;

.field private cf1:Ljava/lang/String;

.field private cf2:Ljava/lang/String;

.field private chapterData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private columnGap:I

.field private contentPath:Ljava/lang/String;

.field private coverUrl:Ljava/lang/String;

.field private currentDisplayedPageNumber:I

.field private deliverableIdSanitized:Ljava/lang/String;

.field private documentPublishingType:I

.field private documentType:I

.field private encryptionType:Lde/telekom/epub/reader/model/EncryptionType;

.field private expireDate:Ljava/lang/Long;

.field private fontSize:F

.field private fontType:Ljava/lang/String;

.field private fontWeight:I

.field private isSkotiContent:Z

.field private iv:[B

.field private koboDrm:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lastReadingDate:J

.field private lastReadingPosition:Ljava/lang/String;

.field private letterSpace:I

.field private lineHeight:F

.field private locationString:Ljava/lang/String;

.field private orientation:I

.field private pageCount:I

.field private pageMargin:I

.field private password:[B

.field private pkDeliverable:J

.field private purchaseDate:J

.field private readerEngine:I

.field private skotiStableBookId:Ljava/lang/String;

.field private textAlignType:Ljava/lang/String;

.field private wordSpace:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 185
    new-instance v0, Lde/telekom/epub/reader/model/DocumentInfo$1;

    invoke-direct {v0}, Lde/telekom/epub/reader/model/DocumentInfo$1;-><init>()V

    sput-object v0, Lde/telekom/epub/reader/model/DocumentInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 4

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->bookTitle:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->authorName:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->deliverableIdSanitized:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->coverUrl:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingPosition:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->contentPath:Ljava/lang/String;

    const/4 v1, 0x1

    .line 30
    iput v1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->currentDisplayedPageNumber:I

    .line 31
    iput v1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageCount:I

    .line 32
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->abstact:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->locationString:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v2, v0, [B

    .line 35
    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->iv:[B

    new-array v2, v0, [B

    .line 36
    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->password:[B

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->iv:[B

    .line 148
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->password:[B

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->documentPublishingType:I

    .line 150
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->bookTitle:Ljava/lang/String;

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->authorName:Ljava/lang/String;

    .line 152
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->deliverableIdSanitized:Ljava/lang/String;

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->coverUrl:Ljava/lang/String;

    .line 154
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    iput-wide v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pkDeliverable:J

    .line 155
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->readerEngine:I

    .line 156
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingPosition:Ljava/lang/String;

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->contentPath:Ljava/lang/String;

    .line 158
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-static {v2}, Lde/telekom/epub/reader/model/EncryptionType;->valueOf(I)Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->encryptionType:Lde/telekom/epub/reader/model/EncryptionType;

    .line 159
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->currentDisplayedPageNumber:I

    .line 160
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageCount:I

    .line 161
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    iput-wide v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingDate:J

    .line 162
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    iput-wide v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->purchaseDate:J

    .line 163
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->documentType:I

    .line 164
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontSize:F

    .line 165
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontType:Ljava/lang/String;

    .line 166
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lineHeight:F

    .line 167
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->textAlignType:Ljava/lang/String;

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->columnGap:I

    .line 169
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontWeight:I

    .line 170
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->letterSpace:I

    .line 171
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->wordSpace:I

    .line 172
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageMargin:I

    .line 173
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->expireDate:Ljava/lang/Long;

    .line 174
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->abstact:Ljava/lang/String;

    .line 175
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->orientation:I

    .line 176
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->cf1:Ljava/lang/String;

    .line 177
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->cf2:Ljava/lang/String;

    .line 178
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-ne v2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent:Z

    .line 179
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->skotiStableBookId:Ljava/lang/String;

    .line 180
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->locationString:Ljava/lang/String;

    .line 181
    const-class v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;)Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->chapterData:Ljava/util/Map;

    .line 182
    const-class v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->koboDrm:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;ILde/telekom/epub/reader/model/EncryptionType;)V
    .locals 3

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->bookTitle:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->authorName:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->deliverableIdSanitized:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->coverUrl:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingPosition:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->contentPath:Ljava/lang/String;

    const/4 v1, 0x1

    .line 30
    iput v1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->currentDisplayedPageNumber:I

    .line 31
    iput v1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageCount:I

    .line 32
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->abstact:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->locationString:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v2, v0, [B

    .line 35
    iput-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->iv:[B

    new-array v0, v0, [B

    .line 36
    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->password:[B

    .line 76
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->currentDisplayedPageNumber:I

    .line 78
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingPosition:Ljava/lang/String;

    .line 81
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 82
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->contentPath:Ljava/lang/String;

    .line 84
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v0

    if-le v0, v1, :cond_2

    .line 85
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageCount:I

    .line 87
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAbstract()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 88
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAbstract()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->abstact:Ljava/lang/String;

    .line 90
    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->bookTitle:Ljava/lang/String;

    .line 91
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->authorName:Ljava/lang/String;

    .line 92
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->deliverableIdSanitized:Ljava/lang/String;

    .line 93
    iput p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->readerEngine:I

    .line 94
    iput-object p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->encryptionType:Lde/telekom/epub/reader/model/EncryptionType;

    .line 95
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->coverUrl:Ljava/lang/String;

    .line 96
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/business/types/PublishingType;->getIntValue()I

    move-result p2

    goto :goto_0

    :cond_4
    const/4 p2, -0x1

    :goto_0
    iput p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->documentPublishingType:I

    .line 97
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide p2

    iput-wide p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pkDeliverable:J

    .line 98
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide p2

    iput-wide p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingDate:J

    .line 99
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPurchaseDate()J

    move-result-wide p2

    iput-wide p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->purchaseDate:J

    .line 100
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result p2

    iput p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->documentType:I

    .line 101
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->expireDate:Ljava/lang/Long;

    .line 102
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/model/DocumentInfo;->getStorageLocationStringFromDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->locationString:Ljava/lang/String;

    .line 104
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLitesViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p2

    .line 105
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result p3

    iput p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontSize:F

    .line 106
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontType:Ljava/lang/String;

    .line 107
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getLineHeight()F

    move-result p3

    iput p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lineHeight:F

    .line 108
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getTextAlign()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->textAlignType:Ljava/lang/String;

    .line 109
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getColumnGap()I

    move-result p3

    iput p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->columnGap:I

    .line 110
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontWeight()I

    move-result p3

    iput p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontWeight:I

    .line 111
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getLetterSpace()I

    move-result p3

    iput p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->letterSpace:I

    .line 112
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getWordSpace()I

    move-result p3

    iput p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->wordSpace:I

    .line 113
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getPageMargin()I

    move-result p3

    iput p3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageMargin:I

    .line 114
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result p2

    iput p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->orientation:I

    .line 115
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isSkotiContent()Z

    move-result p2

    iput-boolean p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent:Z

    .line 116
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiStableBookId()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->skotiStableBookId:Ljava/lang/String;

    .line 117
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiChaptersData()Ljava/util/List;

    move-result-object p2

    invoke-direct {p0, p2}, Lde/telekom/epub/reader/model/DocumentInfo;->getChapterInfo(Ljava/util/List;)Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->chapterData:Ljava/util/Map;

    .line 118
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/model/DocumentInfo;->getKoboDrmKeys(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->koboDrm:Ljava/util/Map;

    return-void
.end method

.method private getChapterInfo(Ljava/util/List;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 122
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 123
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/skoti/persistence/SkotiChapterData;

    .line 124
    invoke-virtual {v1}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getChapterNr()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getWordCount()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getKoboDrmKeys(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 130
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 131
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->getDownloadInfoForDeliverable(J)Lde/telekom/epub/persistence/db/DownloadInfo;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 133
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DownloadInfo;->getDrmKeys()Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_0

    new-array p1, v3, [Ljava/lang/Object;

    const-string v1, "DownloadInfo.getDrmKeys returns null"

    .line 135
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-array v0, v2, [Ljava/lang/Object;

    .line 138
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "Added %s kobo drm keys to DocumentInfo"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v0, p1

    goto :goto_0

    :cond_1
    new-array v1, v2, [Ljava/lang/Object;

    .line 141
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v1, v3

    const-string p1, "DownloadInfo for %s is null"

    invoke-static {p1, v1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-object v0
.end method

.method private getStorageLocationStringFromDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    .line 242
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne v1, v2, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 244
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFromReseller()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 245
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getResellersHandshakeString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 243
    :cond_1
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isStoredOnExternalSdCard()Z

    move-result p1

    if-eqz p1, :cond_2

    const p1, 0x7f0e03fd

    goto :goto_1

    :cond_2
    const p1, 0x7f0e03fe

    :goto_1
    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    move-object v0, p1

    goto :goto_3

    :catch_0
    move-exception p1

    .line 248
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_3
    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAbstact()Ljava/lang/String;
    .locals 1

    .line 419
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->abstact:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthorName()Ljava/lang/String;
    .locals 1

    .line 300
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->authorName:Ljava/lang/String;

    return-object v0
.end method

.method public getBookTitle()Ljava/lang/String;
    .locals 1

    .line 296
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->bookTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getCf1()Ljava/lang/String;
    .locals 1

    .line 276
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->cf1:Ljava/lang/String;

    return-object v0
.end method

.method public getCf2()Ljava/lang/String;
    .locals 1

    .line 284
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->cf2:Ljava/lang/String;

    return-object v0
.end method

.method public getChapterData()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->chapterData:Ljava/util/Map;

    return-object v0
.end method

.method public getContentPath()Ljava/lang/String;
    .locals 1

    .line 324
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->contentPath:Ljava/lang/String;

    return-object v0
.end method

.method public getCoverUrl()Ljava/lang/String;
    .locals 1

    .line 308
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentDisplayedPageNumber()I
    .locals 1

    .line 335
    iget v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->currentDisplayedPageNumber:I

    return v0
.end method

.method public getDeliverableIdSanitized()Ljava/lang/String;
    .locals 1

    .line 304
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->deliverableIdSanitized:Ljava/lang/String;

    return-object v0
.end method

.method public getDocumentPublishingType()I
    .locals 1

    .line 292
    iget v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->documentPublishingType:I

    return v0
.end method

.method public getDocumentType()I
    .locals 1

    .line 351
    iget v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->documentType:I

    return v0
.end method

.method public getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;
    .locals 1

    .line 328
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->encryptionType:Lde/telekom/epub/reader/model/EncryptionType;

    return-object v0
.end method

.method public getExpireDate()Ljava/lang/Long;
    .locals 1

    .line 394
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->expireDate:Ljava/lang/Long;

    return-object v0
.end method

.method public getIv()[B
    .locals 2

    .line 258
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->iv:[B

    array-length v1, v0

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    return-object v0
.end method

.method public getKoboDrm()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->koboDrm:Ljava/util/Map;

    return-object v0
.end method

.method public getLastReadingDate()J
    .locals 2

    .line 343
    iget-wide v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingDate:J

    return-wide v0
.end method

.method public getLastReadingPosition()Ljava/lang/String;
    .locals 1

    .line 320
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingPosition:Ljava/lang/String;

    return-object v0
.end method

.method public getLocationString()Ljava/lang/String;
    .locals 1

    .line 423
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->locationString:Ljava/lang/String;

    return-object v0
.end method

.method public getPageCount()I
    .locals 1

    .line 339
    iget v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageCount:I

    return v0
.end method

.method public getPassword()[B
    .locals 1

    .line 265
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->password:[B

    if-eqz v0, :cond_0

    array-length v0, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 268
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->password:[B

    return-object v0
.end method

.method public getPkDeliverable()J
    .locals 2

    .line 312
    iget-wide v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pkDeliverable:J

    return-wide v0
.end method

.method public getPurchaseDate()J
    .locals 2

    .line 347
    iget-wide v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->purchaseDate:J

    return-wide v0
.end method

.method public getReaderEngine()I
    .locals 1

    .line 316
    iget v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->readerEngine:I

    return v0
.end method

.method public getSkotiStableBookId()Ljava/lang/String;
    .locals 1

    .line 272
    iget-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->skotiStableBookId:Ljava/lang/String;

    return-object v0
.end method

.method public getStoredViewingConfigFromBook()Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 12

    .line 415
    new-instance v11, Lde/telekom/epub/reader/model/ViewingConfig;

    iget-object v1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->textAlignType:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontType:Ljava/lang/String;

    iget v3, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontSize:F

    iget v4, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lineHeight:F

    iget v5, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontWeight:I

    iget v6, p0, Lde/telekom/epub/reader/model/DocumentInfo;->letterSpace:I

    iget v7, p0, Lde/telekom/epub/reader/model/DocumentInfo;->wordSpace:I

    iget v8, p0, Lde/telekom/epub/reader/model/DocumentInfo;->columnGap:I

    iget v9, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageMargin:I

    iget v10, p0, Lde/telekom/epub/reader/model/DocumentInfo;->orientation:I

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Ljava/lang/String;Ljava/lang/String;FFIIIIII)V

    return-object v11
.end method

.method public isSkotiContent()Z
    .locals 1

    .line 254
    iget-boolean v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent:Z

    return v0
.end method

.method public setCf1(Ljava/lang/String;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->cf1:Ljava/lang/String;

    return-void
.end method

.method public setCf2(Ljava/lang/String;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->cf2:Ljava/lang/String;

    return-void
.end method

.method public setChapterData(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->chapterData:Ljava/util/Map;

    return-void
.end method

.method public setContentPath(Ljava/lang/String;)V
    .locals 0

    .line 363
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->contentPath:Ljava/lang/String;

    return-void
.end method

.method public setCurrentDisplayedPageNumber(I)V
    .locals 0

    .line 374
    iput p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->currentDisplayedPageNumber:I

    return-void
.end method

.method public setEncryptionType(Lde/telekom/epub/reader/model/EncryptionType;)V
    .locals 0

    .line 367
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->encryptionType:Lde/telekom/epub/reader/model/EncryptionType;

    return-void
.end method

.method public setExpireDate(Ljava/lang/Long;)V
    .locals 0

    .line 398
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->expireDate:Ljava/lang/Long;

    return-void
.end method

.method public setIv([B)V
    .locals 0

    .line 382
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->iv:[B

    return-void
.end method

.method public setLastReadingDate(J)V
    .locals 0

    .line 390
    iput-wide p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingDate:J

    return-void
.end method

.method public setLastReadingPosition(Ljava/lang/String;)V
    .locals 0

    .line 359
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingPosition:Ljava/lang/String;

    return-void
.end method

.method public setPageCount(I)V
    .locals 0

    .line 378
    iput p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageCount:I

    return-void
.end method

.method public setPassword([B)V
    .locals 0

    .line 386
    iput-object p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->password:[B

    return-void
.end method

.method public setReaderEngine(I)V
    .locals 0

    .line 355
    iput p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->readerEngine:I

    return-void
.end method

.method public storeViewingConfigForBook(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 402
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontSize:F

    .line 403
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontType:Ljava/lang/String;

    .line 404
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getTextAlign()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->textAlignType:Ljava/lang/String;

    .line 405
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLineHeight()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lineHeight:F

    .line 406
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getColumnGap()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->columnGap:I

    .line 407
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontWeight()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontWeight:I

    .line 408
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLetterSpace()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->letterSpace:I

    .line 409
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getWordSpace()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->wordSpace:I

    .line 410
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getPageMargin()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageMargin:I

    .line 411
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/model/DocumentInfo;->orientation:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 201
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->iv:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 202
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->password:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 203
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->documentPublishingType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 204
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->bookTitle:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 205
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->authorName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 206
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->deliverableIdSanitized:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 207
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->coverUrl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 208
    iget-wide v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pkDeliverable:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 209
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->readerEngine:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 210
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingPosition:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 211
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->contentPath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 212
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->encryptionType:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/EncryptionType;->getValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 213
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->currentDisplayedPageNumber:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 214
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageCount:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 215
    iget-wide v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lastReadingDate:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 216
    iget-wide v0, p0, Lde/telekom/epub/reader/model/DocumentInfo;->purchaseDate:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 217
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->documentType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 218
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontSize:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 219
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 220
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->lineHeight:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 221
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->textAlignType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 222
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->columnGap:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 223
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->fontWeight:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 224
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->letterSpace:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 225
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->wordSpace:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 226
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->pageMargin:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 227
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->expireDate:Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 228
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->abstact:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 229
    iget p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->orientation:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 230
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->cf1:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 231
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->cf2:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 232
    iget-boolean p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 233
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->skotiStableBookId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 234
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->locationString:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 235
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->chapterData:Ljava/util/Map;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 236
    iget-object p2, p0, Lde/telekom/epub/reader/model/DocumentInfo;->koboDrm:Ljava/util/Map;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    return-void
.end method
