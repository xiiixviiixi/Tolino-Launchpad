.class public Lde/telekom/epub/pagebuttons/functionality/GoToBrowserFunctionality;
.super Ljava/lang/Object;
.source "GoToBrowserFunctionality.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/GoToBrowserFunctionality;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method

.method public run()V
    .locals 4

    .line 39
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/GoToBrowserFunctionality;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lde/telekom/epub/pagebuttons/functionality/GoToBrowserFunctionality;->context:Landroid/content/Context;

    const-class v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
