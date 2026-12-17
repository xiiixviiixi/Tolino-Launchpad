.class public Lde/telekom/epub/business/parser/JsonBuilder$Content;
.super Ljava/lang/Object;
.source "JsonBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/parser/JsonBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Content"
.end annotation


# instance fields
.field deliverableId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "deliverableId"
    .end annotation
.end field

.field transactionId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "transactionId"
    .end annotation
.end field

.field uuid:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "uuid"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDeliverableId()Ljava/lang/String;
    .locals 1

    .line 140
    iget-object v0, p0, Lde/telekom/epub/business/parser/JsonBuilder$Content;->deliverableId:Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 137
    iget-object v0, p0, Lde/telekom/epub/business/parser/JsonBuilder$Content;->uuid:Ljava/lang/String;

    return-object v0
.end method
