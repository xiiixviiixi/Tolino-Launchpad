.class Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$1;
.super Ljava/lang/Object;
.source "AppearanceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;)V
    .registers 2

    .line 55
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 56
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->finish()V

    return-void
.end method
