.class public Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;
.super Ljava/lang/Object;
.source "JsonBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/parser/JsonBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContentDeleteRequest"
.end annotation


# instance fields
.field content:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/JsonBuilder$Content;",
            ">;"
        }
    .end annotation
.end field

.field deleteAll:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContentList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/parser/JsonBuilder$Content;",
            ">;"
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;->content:Ljava/util/List;

    return-object v0
.end method
