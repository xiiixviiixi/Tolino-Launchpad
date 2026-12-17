.class public interface abstract Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;
.super Ljava/lang/Object;
.source "CommandDictionaryUpdateCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DictionaryUpdateCheckListener"
.end annotation


# virtual methods
.method public abstract updateCheckIsFinished(Ljava/util/List;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;Z)V"
        }
    .end annotation
.end method
