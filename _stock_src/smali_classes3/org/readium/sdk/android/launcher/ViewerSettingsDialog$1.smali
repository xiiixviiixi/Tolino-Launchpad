.class Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$1;
.super Ljava/lang/Object;
.source "ViewerSettingsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$1;->this$0:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 158
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$1;->this$0:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->dismiss()V

    return-void
.end method
