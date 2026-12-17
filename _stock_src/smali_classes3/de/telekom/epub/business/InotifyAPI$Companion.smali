.class public final Lde/telekom/epub/business/InotifyAPI$Companion;
.super Ljava/lang/Object;
.source "Inotify.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/InotifyAPI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0005\u001a\u00020\u00068FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\t\u0010\n\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lde/telekom/epub/business/InotifyAPI$Companion;",
        "",
        "()V",
        "EVENT_SIZE",
        "",
        "INSTANCE",
        "Lde/telekom/epub/business/InotifyAPI;",
        "getINSTANCE",
        "()Lde/telekom/epub/business/InotifyAPI;",
        "INSTANCE$delegate",
        "Lkotlin/Lazy;",
        "NAME_MAX",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lde/telekom/epub/business/InotifyAPI$Companion;

.field public static final EVENT_SIZE:I = 0x10

.field private static final INSTANCE$delegate:Lkotlin/Lazy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Lazy<",
            "Lde/telekom/epub/business/InotifyAPI;",
            ">;"
        }
    .end annotation
.end field

.field public static final NAME_MAX:I = 0xff


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/InotifyAPI$Companion;

    invoke-direct {v0}, Lde/telekom/epub/business/InotifyAPI$Companion;-><init>()V

    sput-object v0, Lde/telekom/epub/business/InotifyAPI$Companion;->$$INSTANCE:Lde/telekom/epub/business/InotifyAPI$Companion;

    .line 54
    sget-object v0, Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;->INSTANCE:Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/InotifyAPI$Companion;->INSTANCE$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getINSTANCE()Lde/telekom/epub/business/InotifyAPI;
    .locals 1

    .line 54
    sget-object v0, Lde/telekom/epub/business/InotifyAPI$Companion;->INSTANCE$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/InotifyAPI;

    return-object v0
.end method
