.class Lde/telekom/epub/application/ApplicationPreferencesManager$4;
.super Ljava/lang/Object;
.source "ApplicationPreferencesManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefString(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/ApplicationPreferencesManager;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1200
    iput-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$4;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    iput-object p2, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$4;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$4;->val$value:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1204
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$4;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-static {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->access$000(Lde/telekom/epub/application/ApplicationPreferencesManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$4;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$4;->val$value:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1205
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$4;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-static {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->access$000(Lde/telekom/epub/application/ApplicationPreferencesManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
