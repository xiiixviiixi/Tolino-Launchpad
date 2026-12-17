.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$G_OOm3PfcL5Df-xptTRCZADzpwU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$G_OOm3PfcL5Df-xptTRCZADzpwU;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$G_OOm3PfcL5Df-xptTRCZADzpwU;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$G_OOm3PfcL5Df-xptTRCZADzpwU;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$G_OOm3PfcL5Df-xptTRCZADzpwU;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->lambda$startDeliverableUpload$2(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;

    move-result-object p1

    return-object p1
.end method
