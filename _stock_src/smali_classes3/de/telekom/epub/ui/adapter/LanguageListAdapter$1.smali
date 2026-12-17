.class Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;
.super Ljava/lang/Object;
.source "LanguageListAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

.field final synthetic val$language:Ljava/util/Locale;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/LanguageListAdapter;Ljava/util/Locale;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;->val$language:Ljava/util/Locale;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 204
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;->val$language:Ljava/util/Locale;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->access$102(Lde/telekom/epub/ui/adapter/LanguageListAdapter;Ljava/util/Locale;)Ljava/util/Locale;

    .line 205
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/LanguageListAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
