.class public final Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;
.super Ljava/lang/Object;
.source "NativeEpubEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NativeEpubEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WordBox"
.end annotation


# instance fields
.field public final pos0:Ljava/lang/String;

.field public final pos1:Ljava/lang/String;

.field public final word:Ljava/lang/String;

.field public final x0:I

.field public final x1:I

.field public final y0:I

.field public final y1:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 347
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->word:Ljava/lang/String;

    .line 348
    iput p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->x0:I

    .line 349
    iput p3, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->y0:I

    .line 350
    iput p4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->x1:I

    .line 351
    iput p5, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->y1:I

    .line 352
    iput-object p6, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->pos0:Ljava/lang/String;

    .line 353
    iput-object p7, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->pos1:Ljava/lang/String;

    .line 354
    return-void
.end method
