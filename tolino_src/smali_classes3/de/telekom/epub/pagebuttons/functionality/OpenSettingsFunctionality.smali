.class public Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;
.super Ljava/lang/Object;
.source "OpenSettingsFunctionality.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;


# static fields
.field public static final LIGHT_SETTINGS:I


# instance fields
.field private context:Landroid/content/Context;

.field private selectedSubsetting:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 26
    iput v0, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->selectedSubsetting:I

    .line 35
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 26
    iput v0, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->selectedSubsetting:I

    .line 49
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->context:Landroid/content/Context;

    .line 50
    iput p2, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->selectedSubsetting:I

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public run()V
    .locals 3

    .line 63
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->context:Landroid/content/Context;

    const-class v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsMenuActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 65
    iget v1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->selectedSubsetting:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->context:Landroid/content/Context;

    const-class v2, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :cond_1
    :goto_0
    const/high16 v1, 0x10000000

    .line 71
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 72
    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
