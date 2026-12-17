.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->showLogoutDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V
    .locals 0

    .line 372
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 375
    new-instance p2, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2;Landroid/content/DialogInterface;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 405
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$2$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
