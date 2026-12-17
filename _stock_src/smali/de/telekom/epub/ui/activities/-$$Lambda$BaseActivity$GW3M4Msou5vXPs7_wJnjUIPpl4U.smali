.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$GW3M4Msou5vXPs7_wJnjUIPpl4U;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$GW3M4Msou5vXPs7_wJnjUIPpl4U;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$GW3M4Msou5vXPs7_wJnjUIPpl4U;->f$1:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$GW3M4Msou5vXPs7_wJnjUIPpl4U;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$GW3M4Msou5vXPs7_wJnjUIPpl4U;->f$1:Lde/telekom/epub/business/TransferHandle;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->lambda$startBaseUpload$5(Landroid/app/Activity;Lde/telekom/epub/business/TransferHandle;)V

    return-void
.end method
