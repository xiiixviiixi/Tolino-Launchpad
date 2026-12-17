.class public Lorg/readium/sdk/android/components/navigation/NavigationPoint;
.super Lorg/readium/sdk/android/components/navigation/NavigationElement;
.source "NavigationPoint.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NavigationPoint"


# instance fields
.field private content:Ljava/lang/String;

.field private relativePosition:D


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;D)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;-><init>(Ljava/lang/String;)V

    .line 29
    iput-object p2, p0, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->content:Ljava/lang/String;

    .line 30
    iput-wide p3, p0, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->relativePosition:D

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getRelativePosition()D
    .locals 2

    .line 42
    iget-wide v0, p0, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->relativePosition:D

    return-wide v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->content:Ljava/lang/String;

    return-void
.end method
