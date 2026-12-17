.class public Lcom/hughes/android/util/IntentLauncher;
.super Ljava/lang/Object;
.source "IntentLauncher.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final context:Landroid/content/Context;

.field final intent:Landroid/content/Intent;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/hughes/android/util/IntentLauncher;->context:Landroid/content/Context;

    .line 15
    iput-object p2, p0, Lcom/hughes/android/util/IntentLauncher;->intent:Landroid/content/Intent;

    return-void
.end method

.method private go()V
    .locals 2

    .line 23
    invoke-virtual {p0}, Lcom/hughes/android/util/IntentLauncher;->onGo()V

    .line 24
    iget-object v0, p0, Lcom/hughes/android/util/IntentLauncher;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hughes/android/util/IntentLauncher;->intent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/hughes/android/util/IntentLauncher;->go()V

    return-void
.end method

.method protected onGo()V
    .locals 0

    return-void
.end method
