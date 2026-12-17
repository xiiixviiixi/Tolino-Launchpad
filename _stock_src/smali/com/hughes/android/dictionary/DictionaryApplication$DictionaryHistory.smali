.class final Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryHistory;
.super Ljava/lang/Object;
.source "DictionaryApplication.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/DictionaryApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DictionaryHistory"
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x4335c652a39c65ccL


# instance fields
.field final dictionaryLinks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/DictionaryLink;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hughes/android/dictionary/DictionaryApplication$DictionaryHistory;->dictionaryLinks:Ljava/util/List;

    return-void
.end method
