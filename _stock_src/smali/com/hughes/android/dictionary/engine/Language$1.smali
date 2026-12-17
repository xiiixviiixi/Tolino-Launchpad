.class final Lcom/hughes/android/dictionary/engine/Language$1;
.super Lcom/hughes/android/dictionary/engine/Language;
.source "Language.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/Language;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/util/Locale;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 202
    invoke-direct {p0, p1, p2, v0}, Lcom/hughes/android/dictionary/engine/Language;-><init>(Ljava/util/Locale;Ljava/lang/String;Lcom/hughes/android/dictionary/engine/Language$1;)V

    return-void
.end method


# virtual methods
.method public getDefaultNormalizerRules()Ljava/lang/String;
    .locals 1

    const-string v0, ":: Lower; \'ae\' > \'\u00e4\'; \'oe\' > \'\u00f6\'; \'ue\' > \'\u00fc\'; \'\u00df\' > \'ss\'; "

    return-object v0
.end method
