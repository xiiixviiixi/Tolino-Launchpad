.class public interface abstract Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;
.super Ljava/lang/Object;
.source "BookmarkBrowserDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BookmarkBrowserStorageListener"
.end annotation


# virtual methods
.method public abstract onBookmarkBrowserCreationCanceled()V
.end method

.method public abstract onBookmarkBrowserInserted(J)V
.end method

.method public abstract onBookmarkBrowserUpdated(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
.end method
