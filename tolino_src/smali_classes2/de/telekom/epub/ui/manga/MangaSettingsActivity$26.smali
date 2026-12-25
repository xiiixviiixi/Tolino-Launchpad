.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->doInstall(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

.field final synthetic val$cachedLanguages:Lorg/json/JSONArray;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$sos:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1135
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->val$cachedLanguages:Lorg/json/JSONArray;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->val$id:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->val$sos:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1138
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->val$cachedLanguages:Lorg/json/JSONArray;

    .line 1139
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_e

    .line 1140
    :cond_a
    invoke-static {}, Lde/telekom/epub/ui/manga/RakuClient;->settingsLanguages()Lorg/json/JSONArray;

    move-result-object v0

    .line 1142
    :cond_e
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->val$id:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->val$sos:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/manga/RakuClient;->installSource(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v1

    .line 1143
    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->ok()Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 1144
    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/RakuClient$Resp;->obj()Lorg/json/JSONObject;

    move-result-object v2

    .line 1145
    if-eqz v2, :cond_4c

    const-string v3, "type"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "selection_required"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 1146
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    const-string v4, "languages"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->pickLanguages(Lorg/json/JSONArray;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    invoke-static {v3, v2, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$3900(Lde/telekom/epub/ui/manga/MangaSettingsActivity;Lorg/json/JSONArray;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1147
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_4c

    .line 1148
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->val$id:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->val$sos:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/manga/RakuClient;->installSource(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)Lde/telekom/epub/ui/manga/RakuClient$Resp;

    move-result-object v1

    .line 1152
    :cond_4c
    nop

    .line 1153
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$1700(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity$26$1;-><init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity$26;Lde/telekom/epub/ui/manga/RakuClient$Resp;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1166
    return-void
.end method
