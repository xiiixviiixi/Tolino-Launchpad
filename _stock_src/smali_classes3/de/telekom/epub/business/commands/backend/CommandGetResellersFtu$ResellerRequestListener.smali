.class public interface abstract Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;
.super Ljava/lang/Object;
.source "CommandGetResellersFtu.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ResellerRequestListener"
.end annotation


# virtual methods
.method public abstract onRequestFinished(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;)V"
        }
    .end annotation
.end method
