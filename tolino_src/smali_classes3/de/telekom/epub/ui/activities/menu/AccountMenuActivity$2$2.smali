.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$2;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 225
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
