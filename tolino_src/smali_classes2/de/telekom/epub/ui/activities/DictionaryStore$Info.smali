.class final Lde/telekom/epub/ui/activities/DictionaryStore$Info;
.super Ljava/lang/Object;
.source "DictionaryStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DictionaryStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Info"
.end annotation


# instance fields
.field final base:Ljava/lang/String;

.field final bookName:Ljava/lang/String;

.field final enabled:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->base:Ljava/lang/String;

    .line 34
    iput-object p2, p0, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->bookName:Ljava/lang/String;

    .line 35
    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/DictionaryStore$Info;->enabled:Z

    .line 36
    return-void
.end method
