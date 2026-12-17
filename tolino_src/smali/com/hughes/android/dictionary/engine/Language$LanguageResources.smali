.class public final Lcom/hughes/android/dictionary/engine/Language$LanguageResources;
.super Ljava/lang/Object;
.source "Language.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/Language;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LanguageResources"
.end annotation


# instance fields
.field public final englishName:Ljava/lang/String;

.field public final flagId:I

.field public final nameId:I


# direct methods
.method private constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, p2, v0}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;II)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;->englishName:Ljava/lang/String;

    .line 35
    iput p2, p0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;->nameId:I

    .line 36
    iput p3, p0, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;->flagId:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/hughes/android/dictionary/engine/Language$1;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/Language$LanguageResources;-><init>(Ljava/lang/String;I)V

    return-void
.end method
