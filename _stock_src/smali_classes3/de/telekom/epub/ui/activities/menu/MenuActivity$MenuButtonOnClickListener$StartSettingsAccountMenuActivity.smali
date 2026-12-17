.class Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener$StartSettingsAccountMenuActivity;
.super Ljava/lang/Object;
.source "MenuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StartSettingsAccountMenuActivity"
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener$StartSettingsAccountMenuActivity;->this$1:Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V
    .locals 0

    .line 122
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener$StartSettingsAccountMenuActivity;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;)V

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 2

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener$StartSettingsAccountMenuActivity;->this$1:Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;

    const-class v1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;->access$500(Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;Ljava/lang/Class;)V

    return-void
.end method
