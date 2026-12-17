.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$T2eIT65T9XdI4sWJnSPKZXlCnvM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Throwable;

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Throwable;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$T2eIT65T9XdI4sWJnSPKZXlCnvM;->f$0:Ljava/lang/Throwable;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$T2eIT65T9XdI4sWJnSPKZXlCnvM;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$T2eIT65T9XdI4sWJnSPKZXlCnvM;->f$0:Ljava/lang/Throwable;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$T2eIT65T9XdI4sWJnSPKZXlCnvM;->f$1:Landroid/app/Activity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->lambda$showUiErrorDialog$0(Ljava/lang/Throwable;Landroid/app/Activity;)V

    return-void
.end method
