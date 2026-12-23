.class public final Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;
.super Ljava/lang/Object;
.source "NativeEpubEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NativeEpubEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Selection"
.end annotation


# instance fields
.field public final boxes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field public final pos0:Ljava/lang/String;

.field public final pos1:Ljava/lang/String;

.field public final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[I>;)V"
        }
    .end annotation

    .line 363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 364
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->text:Ljava/lang/String;

    .line 365
    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->pos0:Ljava/lang/String;

    .line 366
    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->pos1:Ljava/lang/String;

    .line 367
    iput-object p4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;->boxes:Ljava/util/List;

    .line 368
    return-void
.end method
