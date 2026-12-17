.class public Lde/telekom/epub/reader/menu/ChapterItem;
.super Ljava/lang/Object;
.source "ChapterItem.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private endPage:I

.field private startPage:I

.field private title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Lde/telekom/epub/reader/menu/ChapterItem$1;

    invoke-direct {v0}, Lde/telekom/epub/reader/menu/ChapterItem$1;-><init>()V

    sput-object v0, Lde/telekom/epub/reader/menu/ChapterItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/menu/ChapterItem;->title:Ljava/lang/String;

    .line 20
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/menu/ChapterItem;->startPage:I

    .line 21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/menu/ChapterItem;->endPage:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ChapterItem;->title:Ljava/lang/String;

    .line 14
    iput p2, p0, Lde/telekom/epub/reader/menu/ChapterItem;->startPage:I

    .line 15
    iput p3, p0, Lde/telekom/epub/reader/menu/ChapterItem;->endPage:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getEndPage()I
    .locals 1

    .line 52
    iget v0, p0, Lde/telekom/epub/reader/menu/ChapterItem;->endPage:I

    return v0
.end method

.method public getStartPage()I
    .locals 1

    .line 48
    iget v0, p0, Lde/telekom/epub/reader/menu/ChapterItem;->startPage:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ChapterItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 26
    iget-object p2, p0, Lde/telekom/epub/reader/menu/ChapterItem;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 27
    iget p2, p0, Lde/telekom/epub/reader/menu/ChapterItem;->startPage:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 28
    iget p2, p0, Lde/telekom/epub/reader/menu/ChapterItem;->endPage:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
