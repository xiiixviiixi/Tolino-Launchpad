.class public abstract Lde/telekom/epub/business/beans/BeanBookmark;
.super Ljava/lang/Object;
.source "BeanBookmark.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final BOOKMAR_TYPE_COMMENT:I = 0x1

.field public static final BOOKMAR_TYPE_DOGEAR:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getBookmarkPrimaryKey()J
.end method

.method public abstract getBookmarkType()I
.end method

.method public abstract getDocumentPosition()Ljava/lang/String;
.end method
