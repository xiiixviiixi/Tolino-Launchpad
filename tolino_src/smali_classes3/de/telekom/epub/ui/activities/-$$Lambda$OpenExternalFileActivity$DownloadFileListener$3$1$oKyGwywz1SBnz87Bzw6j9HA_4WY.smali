.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$oKyGwywz1SBnz87Bzw6j9HA_4WY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$oKyGwywz1SBnz87Bzw6j9HA_4WY;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$oKyGwywz1SBnz87Bzw6j9HA_4WY;

    invoke-direct {v0}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$oKyGwywz1SBnz87Bzw6j9HA_4WY;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$oKyGwywz1SBnz87Bzw6j9HA_4WY;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$oKyGwywz1SBnz87Bzw6j9HA_4WY;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->lambda$run$0(Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method
