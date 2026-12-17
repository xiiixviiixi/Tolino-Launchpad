.class public Lde/telekom/epub/business/parser/HomescreenContentValues;
.super Ljava/lang/Object;
.source "HomescreenContentValues.java"


# instance fields
.field public final currentReading:Landroid/content/ContentValues;

.field public final inventoryIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field public final lastBougthIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/ContentValues;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentValues;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lde/telekom/epub/business/parser/HomescreenContentValues;->currentReading:Landroid/content/ContentValues;

    .line 19
    iput-object p2, p0, Lde/telekom/epub/business/parser/HomescreenContentValues;->lastBougthIds:Ljava/util/List;

    .line 20
    iput-object p3, p0, Lde/telekom/epub/business/parser/HomescreenContentValues;->inventoryIds:Ljava/util/List;

    return-void
.end method
