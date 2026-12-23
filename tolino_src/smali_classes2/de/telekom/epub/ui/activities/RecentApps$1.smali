.class Lde/telekom/epub/ui/activities/RecentApps$1;
.super Ljava/lang/Object;
.source "RecentApps.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/RecentApps;->installHeaderButton(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 36
    invoke-static {}, Lde/telekom/epub/ui/activities/RecentApps;->toggle()V

    .line 37
    return-void
.end method
