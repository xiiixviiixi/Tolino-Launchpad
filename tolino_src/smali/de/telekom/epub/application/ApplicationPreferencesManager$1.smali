.class Lde/telekom/epub/application/ApplicationPreferencesManager$1;
.super Ljava/lang/Object;
.source "ApplicationPreferencesManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBoolean(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$value:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/application/ApplicationPreferencesManager;Ljava/lang/String;Z)V
    .locals 0

    .line 824
    iput-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$1;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    iput-object p2, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$1;->val$key:Ljava/lang/String;

    iput-boolean p3, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$1;->val$value:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 828
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$1;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-static {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->access$000(Lde/telekom/epub/application/ApplicationPreferencesManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$1;->val$key:Ljava/lang/String;

    iget-boolean v2, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$1;->val$value:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 829
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$1;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-static {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->access$000(Lde/telekom/epub/application/ApplicationPreferencesManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
