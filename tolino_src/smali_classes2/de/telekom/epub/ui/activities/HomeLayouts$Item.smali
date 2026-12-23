.class final Lde/telekom/epub/ui/activities/HomeLayouts$Item;
.super Ljava/lang/Object;
.source "HomeLayouts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeLayouts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field author:Ljava/lang/String;

.field book:Lde/telekom/epub/business/beans/BeanDeliverable;

.field pct:I

.field title:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HomeLayouts$1;)V
    .registers 2

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeLayouts$Item;-><init>()V

    return-void
.end method
