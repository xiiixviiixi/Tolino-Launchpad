.class final Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SourceEntry"
.end annotation


# instance fields
.field final installed:Z

.field final note:Ljava/lang/String;

.field final src:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;ZLjava/lang/String;)V
    .registers 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->src:Lorg/json/JSONObject;

    .line 53
    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->installed:Z

    .line 54
    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$SourceEntry;->note:Ljava/lang/String;

    .line 55
    return-void
.end method
