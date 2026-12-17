.class interface abstract Lde/telekom/epub/business/InotifyAPI;
.super Ljava/lang/Object;
.source "Inotify.kt"

# interfaces
.implements Lcom/sun/jna/Library;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/InotifyAPI$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008b\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H&J\"\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\u0003H&J\u0008\u0010\t\u001a\u00020\u0003H&J\u0018\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u0003H&J \u0010\u000c\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0003H&\u00a8\u0006\u0011"
    }
    d2 = {
        "Lde/telekom/epub/business/InotifyAPI;",
        "Lcom/sun/jna/Library;",
        "close",
        "",
        "fd",
        "inotify_add_watch",
        "pathname",
        "",
        "mask",
        "inotify_init",
        "inotify_rm_watch",
        "wd",
        "read",
        "buf",
        "Lcom/sun/jna/Pointer;",
        "size",
        "Companion",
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
.field public static final Companion:Lde/telekom/epub/business/InotifyAPI$Companion;

.field public static final EVENT_SIZE:I = 0x10

.field public static final NAME_MAX:I = 0xff


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lde/telekom/epub/business/InotifyAPI$Companion;->$$INSTANCE:Lde/telekom/epub/business/InotifyAPI$Companion;

    sput-object v0, Lde/telekom/epub/business/InotifyAPI;->Companion:Lde/telekom/epub/business/InotifyAPI$Companion;

    return-void
.end method


# virtual methods
.method public abstract close(I)I
.end method

.method public abstract inotify_add_watch(ILjava/lang/String;I)I
.end method

.method public abstract inotify_init()I
.end method

.method public abstract inotify_rm_watch(II)I
.end method

.method public abstract read(ILcom/sun/jna/Pointer;I)I
.end method
