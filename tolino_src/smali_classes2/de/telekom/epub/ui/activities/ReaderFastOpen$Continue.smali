.class Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;
.super Ljava/lang/Object;
.source "ReaderFastOpen.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field private final iv:[B

.field private final pw:[B


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;[B[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->activity:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->pw:[B

    iput-object p3, p0, Lde/telekom/epub/ui/activities/ReaderFastOpen$Continue;->iv:[B

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    return-void
.end method
