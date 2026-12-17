.class public Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;
.super Ljava/lang/Object;
.source "RxBus.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/RxBus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EventRxAuthFinished"
.end annotation


# instance fields
.field private final successful:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-boolean p1, p0, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;->successful:Z

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .locals 1

    .line 30
    iget-boolean v0, p0, Lde/telekom/epub/utils/RxBus$EventRxAuthFinished;->successful:Z

    return v0
.end method
