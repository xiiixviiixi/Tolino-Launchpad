.class public Lorg/readium/sdk/android/components/navigation/NavigationElement;
.super Ljava/lang/Object;
.source "NavigationElement.java"


# instance fields
.field protected final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            ">;"
        }
    .end annotation
.end field

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lorg/readium/sdk/android/components/navigation/NavigationElement;->title:Ljava/lang/String;

    .line 32
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/readium/sdk/android/components/navigation/NavigationElement;->children:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public appendChild(Lorg/readium/sdk/android/components/navigation/NavigationElement;)V
    .locals 1

    .line 44
    iget-object v0, p0, Lorg/readium/sdk/android/components/navigation/NavigationElement;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            ">;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lorg/readium/sdk/android/components/navigation/NavigationElement;->children:Ljava/util/List;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lorg/readium/sdk/android/components/navigation/NavigationElement;->title:Ljava/lang/String;

    return-object v0
.end method
