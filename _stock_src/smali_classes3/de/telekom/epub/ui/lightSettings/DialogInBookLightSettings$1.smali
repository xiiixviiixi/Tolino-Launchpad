.class Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings$1;
.super Ljava/lang/Object;
.source "DialogInBookLightSettings.java"

# interfaces
.implements Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings$1;->this$0:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleClose()V
    .locals 1

    .line 35
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings$1;->this$0:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->dismiss()V

    return-void
.end method
