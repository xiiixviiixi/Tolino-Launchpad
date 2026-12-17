.class public final Lde/telekom/epub/business/InotifyKt;
.super Ljava/lang/Object;
.source "Inotify.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0014\n\u0002\u0010\t\n\u0002\u0008\u0005\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0008\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\t\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\n\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u000b\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u000c\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\r\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u000e\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u000f\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0010\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0011\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0012\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0013\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0014\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0015\u001a\u00020\u0016X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0017\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0018\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0019\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u001a\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "IN_ACCESS",
        "",
        "IN_ALL_EVENTS",
        "IN_ATTRIB",
        "IN_CLOSE",
        "IN_CLOSE_NOWRITE",
        "IN_CLOSE_WRITE",
        "IN_CREATE",
        "IN_DELETE",
        "IN_DELETE_SELF",
        "IN_DONT_FOLLOW",
        "IN_EXCL_UNLINK",
        "IN_IGNORED",
        "IN_ISDIR",
        "IN_MASK_ADD",
        "IN_MASK_CREATE",
        "IN_MODIFY",
        "IN_MOVE",
        "IN_MOVED_FROM",
        "IN_MOVED_TO",
        "IN_MOVE_SELF",
        "IN_ONESHOT",
        "",
        "IN_ONLYDIR",
        "IN_OPEN",
        "IN_Q_OVERFLOW",
        "IN_UNMOUNT",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x2
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final IN_ACCESS:I = 0x1

.field public static final IN_ALL_EVENTS:I = 0xfff

.field public static final IN_ATTRIB:I = 0x4

.field public static final IN_CLOSE:I = 0x18

.field public static final IN_CLOSE_NOWRITE:I = 0x10

.field public static final IN_CLOSE_WRITE:I = 0x8

.field public static final IN_CREATE:I = 0x100

.field public static final IN_DELETE:I = 0x200

.field public static final IN_DELETE_SELF:I = 0x400

.field public static final IN_DONT_FOLLOW:I = 0x2000000

.field public static final IN_EXCL_UNLINK:I = 0x4000000

.field public static final IN_IGNORED:I = 0x8000

.field public static final IN_ISDIR:I = 0x40000000

.field public static final IN_MASK_ADD:I = 0x20000000

.field public static final IN_MASK_CREATE:I = 0x10000000

.field public static final IN_MODIFY:I = 0x2

.field public static final IN_MOVE:I = 0xc0

.field public static final IN_MOVED_FROM:I = 0x40

.field public static final IN_MOVED_TO:I = 0x80

.field public static final IN_MOVE_SELF:I = 0x800

.field public static final IN_ONESHOT:J = 0x80000000L

.field public static final IN_ONLYDIR:I = 0x1000000

.field public static final IN_OPEN:I = 0x20

.field public static final IN_Q_OVERFLOW:I = 0x4000

.field public static final IN_UNMOUNT:I = 0x2000
