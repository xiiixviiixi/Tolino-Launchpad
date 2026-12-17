.class Lde/telekom/epub/ui/activities/SearchActivity$SearchInputFieldOnClickListener;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchInputFieldOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchInputFieldOnClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V
    .locals 0

    .line 289
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$SearchInputFieldOnClickListener;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 293
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchInputFieldOnClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInputFromInputMethod(Landroid/os/IBinder;I)V

    .line 294
    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    .line 295
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void
.end method
