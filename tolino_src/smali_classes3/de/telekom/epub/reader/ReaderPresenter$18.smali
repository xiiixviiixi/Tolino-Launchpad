.class synthetic Lde/telekom/epub/reader/ReaderPresenter$18;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/ReaderPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$de$telekom$epub$application$Globals$ReaderEngines:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 320
    invoke-static {}, Lde/telekom/epub/application/Globals$ReaderEngines;->values()[Lde/telekom/epub/application/Globals$ReaderEngines;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lde/telekom/epub/reader/ReaderPresenter$18;->$SwitchMap$de$telekom$epub$application$Globals$ReaderEngines:[I

    :try_start_0
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-virtual {v1}, Lde/telekom/epub/application/Globals$ReaderEngines;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lde/telekom/epub/reader/ReaderPresenter$18;->$SwitchMap$de$telekom$epub$application$Globals$ReaderEngines:[I

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-virtual {v1}, Lde/telekom/epub/application/Globals$ReaderEngines;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
