.class public Lorg/readium/sdk/android/components/navigation/NavigationTable;
.super Lorg/readium/sdk/android/components/navigation/NavigationElement;
.source "NavigationTable.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NavigationTable"


# instance fields
.field private final sourceHref:Ljava/lang/String;

.field private final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 29
    invoke-direct {p0, p2}, Lorg/readium/sdk/android/components/navigation/NavigationElement;-><init>(Ljava/lang/String;)V

    .line 30
    iput-object p1, p0, Lorg/readium/sdk/android/components/navigation/NavigationTable;->type:Ljava/lang/String;

    .line 31
    iput-object p3, p0, Lorg/readium/sdk/android/components/navigation/NavigationTable;->sourceHref:Ljava/lang/String;

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", title: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", sourceHref: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "NavigationTable"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public getSourceHref()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lorg/readium/sdk/android/components/navigation/NavigationTable;->sourceHref:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lorg/readium/sdk/android/components/navigation/NavigationTable;->type:Ljava/lang/String;

    return-object v0
.end method
