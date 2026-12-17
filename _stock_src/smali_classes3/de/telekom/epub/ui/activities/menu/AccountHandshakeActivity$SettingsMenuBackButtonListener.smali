.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingsMenuBackButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V
    .locals 0

    .line 389
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V
    .locals 0

    .line 389
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 393
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$302(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Z)Z

    .line 394
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$900(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 395
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->finish()V

    goto :goto_0

    .line 397
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$500(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    :goto_0
    return-void
.end method
