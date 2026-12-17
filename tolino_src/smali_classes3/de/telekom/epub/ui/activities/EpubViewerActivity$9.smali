.class synthetic Lde/telekom/epub/ui/activities/EpubViewerActivity$9;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$de$telekom$epub$reader$model$EncryptionType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1992
    invoke-static {}, Lde/telekom/epub/reader/model/EncryptionType;->values()[Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$9;->$SwitchMap$de$telekom$epub$reader$model$EncryptionType:[I

    :try_start_0
    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->TOLINO_ENCRYPTION:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$9;->$SwitchMap$de$telekom$epub$reader$model$EncryptionType:[I

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$9;->$SwitchMap$de$telekom$epub$reader$model$EncryptionType:[I

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/EncryptionType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
