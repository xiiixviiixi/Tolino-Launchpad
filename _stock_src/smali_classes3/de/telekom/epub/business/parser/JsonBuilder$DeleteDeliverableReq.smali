.class public Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;
.super Ljava/lang/Object;
.source "JsonBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/parser/JsonBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DeleteDeliverableReq"
.end annotation


# instance fields
.field contentDeleteRequest:Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContentDelete()Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;
    .locals 1

    .line 116
    iget-object v0, p0, Lde/telekom/epub/business/parser/JsonBuilder$DeleteDeliverableReq;->contentDeleteRequest:Lde/telekom/epub/business/parser/JsonBuilder$ContentDeleteRequest;

    return-object v0
.end method
