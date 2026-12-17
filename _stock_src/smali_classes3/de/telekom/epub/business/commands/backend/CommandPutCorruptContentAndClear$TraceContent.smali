.class public Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;
.super Ljava/lang/Object;
.source "CommandPutCorruptContentAndClear.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TraceContent"
.end annotation


# instance fields
.field public contents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
