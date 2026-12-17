.class Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity$1;
.super Ljava/lang/Object;
.source "AccountChangeShopActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->finish()V

    return-void
.end method
