.class public interface abstract Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDocumentEventListener;
.super Ljava/lang/Object;
.source "RMEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/dom/rmsdk/RMEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RMDocumentEventListener"
.end annotation


# static fields
.field public static final LOAD_STATE_COMPLETE:I = 0x2

.field public static final LOAD_STATE_ERROR:I = 0x3

.field public static final LOAD_STATE_INCOMPLETE:I = 0x1

.field public static final LOAD_STATE_INITIAL:I


# virtual methods
.method public abstract onLoadingStateChanged(I)V
.end method
