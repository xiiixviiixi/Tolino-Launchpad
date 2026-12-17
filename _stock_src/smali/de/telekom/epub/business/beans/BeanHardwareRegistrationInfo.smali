.class public Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;
.super Ljava/lang/Object;
.source "BeanHardwareRegistrationInfo.java"


# instance fields
.field private deviceKey:Ljava/lang/String;

.field private userId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDeviceKey()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;->deviceKey:Ljava/lang/String;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public setDeviceKey(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;->deviceKey:Ljava/lang/String;

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanHardwareRegistrationInfo;->userId:Ljava/lang/String;

    return-void
.end method
