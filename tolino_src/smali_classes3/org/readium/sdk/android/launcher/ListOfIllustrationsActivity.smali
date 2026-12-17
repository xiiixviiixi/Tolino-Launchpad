.class public Lorg/readium/sdk/android/launcher/ListOfIllustrationsActivity;
.super Lorg/readium/sdk/android/launcher/NavigationTableActivity;
.source "ListOfIllustrationsActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected getNavigationTable()Lorg/readium/sdk/android/components/navigation/NavigationTable;
    .locals 3

    .line 32
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ListOfIllustrationsActivity;->pckg:Lorg/readium/sdk/android/Package;

    if-eqz v0, :cond_0

    .line 33
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ListOfIllustrationsActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getListOfIllustrations()Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    .line 35
    :cond_1
    new-instance v0, Lorg/readium/sdk/android/components/navigation/NavigationTable;

    const-string v1, "loi"

    const-string v2, ""

    invoke-direct {v0, v1, v2, v2}, Lorg/readium/sdk/android/components/navigation/NavigationTable;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-object v0
.end method
