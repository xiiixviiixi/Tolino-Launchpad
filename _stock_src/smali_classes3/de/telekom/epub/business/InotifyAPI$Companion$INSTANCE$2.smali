.class final Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Inotify.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/InotifyAPI$Companion;-><clinit>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lde/telekom/epub/business/InotifyAPI;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        "Lde/telekom/epub/business/InotifyAPI;"
    }
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;

    invoke-direct {v0}, Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;-><init>()V

    sput-object v0, Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;->INSTANCE:Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lde/telekom/epub/business/InotifyAPI;
    .locals 2

    .line 55
    const-class v0, Lde/telekom/epub/business/InotifyAPI;

    const-string v1, "c"

    invoke-static {v1, v0}, Lcom/sun/jna/Native;->loadLibrary(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Lde/telekom/epub/business/InotifyAPI;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type de.telekom.epub.business.InotifyAPI"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lde/telekom/epub/business/InotifyAPI$Companion$INSTANCE$2;->invoke()Lde/telekom/epub/business/InotifyAPI;

    move-result-object v0

    return-object v0
.end method
