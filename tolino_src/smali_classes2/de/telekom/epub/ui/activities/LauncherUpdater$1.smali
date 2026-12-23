.class Lde/telekom/epub/ui/activities/LauncherUpdater$1;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater;->installInfoButton(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 161
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 164
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->checkManual(Landroid/app/Activity;)V

    .line 165
    return-void
.end method
