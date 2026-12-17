.class public Lde/telekom/epub/pagebuttons/functionality/GoToHomeFunctionality;
.super Ljava/lang/Object;
.source "GoToHomeFunctionality.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;


# instance fields
.field private currentActivity:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/GoToHomeFunctionality;->currentActivity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public run()V
    .locals 3

    .line 36
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/GoToHomeFunctionality;->currentActivity:Landroid/app/Activity;

    const-class v2, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "android.intent.category.HOME"

    .line 37
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 38
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 41
    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/GoToHomeFunctionality;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 42
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/GoToHomeFunctionality;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/GoToHomeFunctionality;->currentActivity:Landroid/app/Activity;

    return-void
.end method
