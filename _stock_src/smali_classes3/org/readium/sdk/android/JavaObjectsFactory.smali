.class public Lorg/readium/sdk/android/JavaObjectsFactory;
.super Ljava/lang/Object;
.source "JavaObjectsFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addElementToParent(Lorg/readium/sdk/android/components/navigation/NavigationElement;Lorg/readium/sdk/android/components/navigation/NavigationElement;)V
    .locals 0

    .line 90
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->appendChild(Lorg/readium/sdk/android/components/navigation/NavigationElement;)V

    return-void
.end method

.method private static addManifestItemToList(Ljava/util/List;Lorg/readium/sdk/android/ManifestItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/ManifestItem;",
            ">;",
            "Lorg/readium/sdk/android/ManifestItem;",
            ")V"
        }
    .end annotation

    .line 119
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static addSpineItemToList(Ljava/util/List;Lorg/readium/sdk/android/SpineItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/SpineItem;",
            ">;",
            "Lorg/readium/sdk/android/SpineItem;",
            ")V"
        }
    .end annotation

    .line 75
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static createManifestItem(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/ManifestItem;
    .locals 1

    .line 110
    new-instance v0, Lorg/readium/sdk/android/ManifestItem;

    invoke-direct {v0, p0, p1}, Lorg/readium/sdk/android/ManifestItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static createManifestItemList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/ManifestItem;",
            ">;"
        }
    .end annotation

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method private static createNavigationPoint(Ljava/lang/String;Ljava/lang/String;D)Lorg/readium/sdk/android/components/navigation/NavigationPoint;
    .locals 1

    .line 85
    new-instance v0, Lorg/readium/sdk/android/components/navigation/NavigationPoint;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/readium/sdk/android/components/navigation/NavigationPoint;-><init>(Ljava/lang/String;Ljava/lang/String;D)V

    return-object v0
.end method

.method private static createNavigationTable(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/components/navigation/NavigationTable;
    .locals 1

    .line 80
    new-instance v0, Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-direct {v0, p0, p1, p2}, Lorg/readium/sdk/android/components/navigation/NavigationTable;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static createSpineItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;II)Lorg/readium/sdk/android/SpineItem;
    .locals 15

    .line 66
    new-instance v14, Lorg/readium/sdk/android/SpineItem;

    move-object v0, v14

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move-object/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Lorg/readium/sdk/android/SpineItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;II)V

    return-object v14
.end method

.method private static createSpineItemList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/SpineItem;",
            ">;"
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method
