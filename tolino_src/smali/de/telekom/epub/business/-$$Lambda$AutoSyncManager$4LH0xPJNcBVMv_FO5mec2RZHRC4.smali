.class public final synthetic Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$4LH0xPJNcBVMv_FO5mec2RZHRC4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$4LH0xPJNcBVMv_FO5mec2RZHRC4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$4LH0xPJNcBVMv_FO5mec2RZHRC4;

    invoke-direct {v0}, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$4LH0xPJNcBVMv_FO5mec2RZHRC4;-><init>()V

    sput-object v0, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$4LH0xPJNcBVMv_FO5mec2RZHRC4;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$4LH0xPJNcBVMv_FO5mec2RZHRC4;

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

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p1}, Lde/telekom/epub/business/AutoSyncManager;->lambda$4LH0xPJNcBVMv_FO5mec2RZHRC4(Ljava/lang/Throwable;)V

    return-void
.end method
