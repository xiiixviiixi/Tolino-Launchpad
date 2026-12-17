.class Lde/telekom/epub/application/ApplicationPreferencesManager$2;
.super Ljava/lang/Object;
.source "ApplicationPreferencesManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefInt(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$value:I


# direct methods
.method constructor <init>(Lde/telekom/epub/application/ApplicationPreferencesManager;Ljava/lang/String;I)V
    .locals 0

    .line 951
    iput-object p1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$2;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    iput-object p2, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$2;->val$key:Ljava/lang/String;

    iput p3, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$2;->val$value:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 955
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$2;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-static {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->access$000(Lde/telekom/epub/application/ApplicationPreferencesManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$2;->val$key:Ljava/lang/String;

    iget v2, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$2;->val$value:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 956
    iget-object v0, p0, Lde/telekom/epub/application/ApplicationPreferencesManager$2;->this$0:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-static {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->access$000(Lde/telekom/epub/application/ApplicationPreferencesManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
