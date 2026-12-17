.class final Lde/telekom/epub/application/EPubApplication$3;
.super Lfi/iki/elonen/NanoHTTPD;
.source "EPubApplication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/EPubApplication;->startRC()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field inst:Landroid/app/Instrumentation;


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 764
    invoke-direct {p0, p1}, Lfi/iki/elonen/NanoHTTPD;-><init>(I)V

    .line 765
    new-instance p1, Landroid/app/Instrumentation;

    invoke-direct {p1}, Landroid/app/Instrumentation;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    return-void
.end method


# virtual methods
.method public serve(Lfi/iki/elonen/NanoHTTPD$IHTTPSession;)Lfi/iki/elonen/NanoHTTPD$Response;
    .locals 5

    .line 769
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "serve({"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lfi/iki/elonen/NanoHTTPD$IHTTPSession;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lfi/iki/elonen/NanoHTTPD$IHTTPSession;->getQueryParameterString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lfi/iki/elonen/NanoHTTPD$IHTTPSession;->getParms()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 770
    invoke-interface {p1}, Lfi/iki/elonen/NanoHTTPD$IHTTPSession;->getParms()Ljava/util/Map;

    move-result-object p1

    const-string v0, "key"

    .line 771
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string v3, "key=%s"

    .line 772
    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    const/4 v3, -0x1

    .line 774
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "KEYCODE_MOVE_END"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x7

    goto :goto_1

    :sswitch_1
    const-string v0, "KEYCODE_MOVE_HOME"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    goto :goto_1

    :sswitch_2
    const-string v0, "KEYCODE_DPAD_UP"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_3
    const-string v0, "KEYCODE_FORWARD_DEL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x6

    goto :goto_1

    :sswitch_4
    const-string v0, "\r"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :sswitch_5
    const-string v0, "KEYCODE_DEL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_6
    const-string v0, "KEYCODE_DPAD_LEFT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_7
    const-string v1, "KEYCODE_DPAD_DOWN"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_8
    const-string v0, "KEYCODE_DPAD_RIGHT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 803
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    invoke-virtual {v0, p1}, Landroid/app/Instrumentation;->sendStringSync(Ljava/lang/String;)V

    goto :goto_2

    .line 800
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x7a

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_2

    .line 797
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x7b

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_2

    .line 794
    :pswitch_2
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x70

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_2

    .line 791
    :pswitch_3
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x43

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_2

    .line 788
    :pswitch_4
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x13

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_2

    .line 785
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x16

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_2

    .line 782
    :pswitch_6
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x15

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_2

    .line 779
    :pswitch_7
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x14

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    goto :goto_2

    .line 776
    :pswitch_8
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$3;->inst:Landroid/app/Instrumentation;

    const/16 v0, 0x42

    invoke-virtual {p1, v0}, Landroid/app/Instrumentation;->sendKeyDownUpSync(I)V

    :goto_2
    return-object v2

    .line 808
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.action.PAGETURN_FORWARD"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :try_start_0
    const-string/jumbo p1, "www/rc.html"

    .line 810
    invoke-static {p1}, Lde/telekom/epub/utils/StorageUtils;->readStringFromAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/application/EPubApplication$3;->newFixedLengthResponse(Ljava/lang/String;)Lfi/iki/elonen/NanoHTTPD$Response;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 812
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v2

    :sswitch_data_0
    .sparse-switch
        -0xc5d1321 -> :sswitch_8
        -0x8ae6ea1 -> :sswitch_7
        -0x8aaf33c -> :sswitch_6
        -0x26c6e28 -> :sswitch_5
        0xd -> :sswitch_4
        0x1145c83e -> :sswitch_3
        0x15918a98 -> :sswitch_2
        0x1e71d0ba -> :sswitch_1
        0x3287c180 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
