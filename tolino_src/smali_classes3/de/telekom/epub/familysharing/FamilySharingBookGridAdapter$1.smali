.class Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;
.super Ljava/lang/Object;
.source "FamilySharingBookGridAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->initCoverImage(Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic val$parent:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;->val$parent:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 186
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;->val$parent:Landroid/view/ViewGroup;

    invoke-static {v0, v1, v2, p1}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->access$000(Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;Landroid/view/View;)V

    return-void
.end method
