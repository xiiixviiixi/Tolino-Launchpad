.class Lde/telekom/epub/ui/activities/menu/MenuActivity$2;
.super Ljava/lang/Object;
.source "MenuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/MenuActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V
    .locals 0

    .line 389
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 392
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->access$200(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
