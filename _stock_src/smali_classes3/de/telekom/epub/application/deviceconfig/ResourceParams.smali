.class public Lde/telekom/epub/application/deviceconfig/ResourceParams;
.super Ljava/lang/Object;
.source "ResourceParams.java"


# instance fields
.field public id:I

.field public position:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Landroid/graphics/Point;I)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lde/telekom/epub/application/deviceconfig/ResourceParams;->position:Landroid/graphics/Point;

    .line 12
    iput p2, p0, Lde/telekom/epub/application/deviceconfig/ResourceParams;->id:I

    return-void
.end method
