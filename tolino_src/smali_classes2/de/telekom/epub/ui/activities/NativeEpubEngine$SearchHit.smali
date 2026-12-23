.class public final Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;
.super Ljava/lang/Object;
.source "NativeEpubEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NativeEpubEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SearchHit"
.end annotation


# instance fields
.field public final page:I

.field public final pos0:Ljava/lang/String;

.field public final pos1:Ljava/lang/String;

.field public final text:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 378
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;->page:I

    .line 379
    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;->pos0:Ljava/lang/String;

    .line 380
    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;->pos1:Ljava/lang/String;

    .line 381
    iput-object p4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;->text:Ljava/lang/String;

    .line 382
    return-void
.end method
