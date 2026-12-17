.class final synthetic Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "AutoSyncManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function6;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/AutoSyncNotificator;->showNotification(IILjava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1000
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function6<",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Landroid/app/Activity;",
        "Ljava/lang/Integer;",
        "Landroid/app/Notification;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;

    invoke-direct {v0}, Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;-><init>()V

    sput-object v0, Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;->INSTANCE:Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;

    return-void
.end method

.method constructor <init>()V
    .locals 6

    const-class v2, Lde/telekom/epub/utils/StatusNotificationHelper;

    const/4 v1, 0x6

    const-string/jumbo v3, "statusNotifyWithinSeconds"

    const-string/jumbo v4, "statusNotifyWithinSeconds(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;
    .locals 0

    .line 44
    invoke-static/range {p1 .. p6}, Lde/telekom/epub/utils/StatusNotificationHelper;->statusNotifyWithinSeconds(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 44
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    move-object v2, p2

    check-cast v2, Ljava/lang/String;

    move-object v3, p3

    check-cast v3, Ljava/lang/String;

    move-object v4, p4

    check-cast v4, Ljava/lang/String;

    move-object v5, p5

    check-cast v5, Landroid/app/Activity;

    check-cast p6, Ljava/lang/Number;

    invoke-virtual {p6}, Ljava/lang/Number;->intValue()I

    move-result v6

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/business/AutoSyncNotificator$showNotification$func$1;->invoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method
