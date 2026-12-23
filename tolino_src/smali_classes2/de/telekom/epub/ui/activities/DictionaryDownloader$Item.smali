.class final Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;
.super Ljava/lang/Object;
.source "DictionaryDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DictionaryDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final detail:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->id:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->name:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->detail:Ljava/lang/String;

    .line 40
    iput-object p4, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->url:Ljava/lang/String;

    .line 41
    return-void
.end method
