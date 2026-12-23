.class Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$2;
.super Ljava/lang/Object;
.source "AppearanceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$2;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 110
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;

    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$2;->val$index:I

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->setMode(Landroid/content/Context;I)V

    .line 111
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;

    # invokes: Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->build()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/AppearanceActivity;)V

    .line 112
    return-void
.end method
