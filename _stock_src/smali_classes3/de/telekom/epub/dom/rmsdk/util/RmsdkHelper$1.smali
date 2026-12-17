.class final Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper$1;
.super Ljava/lang/Object;
.source "RmsdkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->createDeviceXmlFileAsync(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 146
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->createDeviceXmlFile(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 148
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "device.xml created"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 150
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "device.xml creation failed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
