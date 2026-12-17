.class public interface abstract Lde/telekom/epub/business/conditions/ConditionalCall$ConditionalCallListener;
.super Ljava/lang/Object;
.source "ConditionalCall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/conditions/ConditionalCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ConditionalCallListener"
.end annotation


# virtual methods
.method public abstract onConditionFailed(Ljava/lang/Throwable;)V
.end method

.method public abstract onConditionSuccess()V
.end method
