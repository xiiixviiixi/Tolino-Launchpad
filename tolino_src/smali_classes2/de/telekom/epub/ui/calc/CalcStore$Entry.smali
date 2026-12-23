.class final Lde/telekom/epub/ui/calc/CalcStore$Entry;
.super Ljava/lang/Object;
.source "CalcStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/calc/CalcStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field expr:Ljava/lang/String;

.field index:I

.field result:Ljava/lang/String;

.field time:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
