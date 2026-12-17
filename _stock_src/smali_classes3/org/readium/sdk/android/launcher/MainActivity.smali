.class public Lorg/readium/sdk/android/launcher/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final SPLASHTIME:J = 0x1f4L

.field private static final STOPSPLASH:I


# instance fields
.field private splashHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 38
    new-instance v0, Lorg/readium/sdk/android/launcher/MainActivity$1;

    invoke-direct {v0, p0}, Lorg/readium/sdk/android/launcher/MainActivity$1;-><init>(Lorg/readium/sdk/android/launcher/MainActivity;)V

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/MainActivity;->splashHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 55
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    sget p1, Lorg/readium/sdk/android/launcher/R$layout;->activity_main:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/MainActivity;->setContentView(I)V

    .line 58
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    const/4 v0, 0x0

    .line 59
    iput v0, p1, Landroid/os/Message;->what:I

    .line 60
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/MainActivity;->splashHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method
