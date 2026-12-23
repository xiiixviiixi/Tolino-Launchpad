.class final Lde/telekom/epub/ui/activities/DictionaryStore$Entry;
.super Ljava/lang/Object;
.source "DictionaryStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DictionaryStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final bookName:Ljava/lang/String;

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DictionaryStore$Entry;->bookName:Ljava/lang/String;

    .line 45
    iput-object p2, p0, Lde/telekom/epub/ui/activities/DictionaryStore$Entry;->text:Ljava/lang/String;

    .line 46
    return-void
.end method
