.class final Lde/telekom/epub/reader/model/DocumentInfo$1;
.super Ljava/lang/Object;
.source "DocumentInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/model/DocumentInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lde/telekom/epub/reader/model/DocumentInfo;
    .locals 1

    .line 187
    new-instance v0, Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-direct {v0, p1}, Lde/telekom/epub/reader/model/DocumentInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 185
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/model/DocumentInfo$1;->createFromParcel(Landroid/os/Parcel;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lde/telekom/epub/reader/model/DocumentInfo;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 185
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/model/DocumentInfo$1;->newArray(I)[Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object p1

    return-object p1
.end method
