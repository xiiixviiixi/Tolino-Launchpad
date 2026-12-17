.class Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;
.super Ljava/lang/Object;
.source "SkotiJournalLogger.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/skoti/utils/SkotiJournalLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DelayedReadingTimeRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

.field private final tmpPagination:Lde/telekom/epub/reader/model/Pagination;

.field private final tmpStableBookId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;Ljava/lang/String;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;->this$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    iput-object p2, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;->tmpStableBookId:Ljava/lang/String;

    .line 147
    iput-object p3, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;->tmpPagination:Lde/telekom/epub/reader/model/Pagination;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 152
    iget-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;->this$0:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    iget-object v1, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;->tmpStableBookId:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;->tmpPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->access$000(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;Ljava/lang/String;Lde/telekom/epub/reader/model/Pagination;)V

    return-void
.end method
