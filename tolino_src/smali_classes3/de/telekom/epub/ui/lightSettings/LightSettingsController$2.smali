.class Lde/telekom/epub/ui/lightSettings/LightSettingsController$2;
.super Ljava/lang/Object;
.source "LightSettingsController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initInfoDialogs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$2;->this$0:Lde/telekom/epub/ui/lightSettings/LightSettingsController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 159
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
