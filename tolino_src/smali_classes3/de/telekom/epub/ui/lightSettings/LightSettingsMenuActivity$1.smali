.class Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$1;
.super Ljava/lang/Object;
.source "LightSettingsMenuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$1;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleClose()V
    .locals 1

    .line 32
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$1;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;->finish()V

    return-void
.end method
