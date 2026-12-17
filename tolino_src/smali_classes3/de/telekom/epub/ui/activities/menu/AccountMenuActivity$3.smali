.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$3;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 238
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->start(Landroid/content/Context;)V

    return-void
.end method
