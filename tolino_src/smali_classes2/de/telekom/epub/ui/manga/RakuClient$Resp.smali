.class final Lde/telekom/epub/ui/manga/RakuClient$Resp;
.super Ljava/lang/Object;
.source "RakuClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/RakuClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Resp"
.end annotation


# instance fields
.field final body:Ljava/lang/String;

.field final code:I

.field final error:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->code:I

    .line 31
    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->error:Ljava/lang/String;

    .line 33
    return-void
.end method


# virtual methods
.method arr()Lorg/json/JSONArray;
    .registers 3

    .line 49
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_8

    const-string v1, ""

    :cond_8
    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-object v0

    .line 50
    :catchall_c
    move-exception v0

    .line 51
    const/4 v0, 0x0

    return-object v0
.end method

.method message()Ljava/lang/String;
    .registers 5

    .line 56
    const-string v0, ""

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->error:Ljava/lang/String;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->error:Ljava/lang/String;

    return-object v0

    .line 58
    :cond_f
    :try_start_f
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    if-nez v2, :cond_16

    move-object v2, v0

    :cond_16
    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 59
    const-string v2, "message"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 60
    if-eqz v2, :cond_28

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_28

    return-object v2

    .line 61
    :cond_28
    const-string v2, "error"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 62
    if-eqz v1, :cond_37

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_34
    .catchall {:try_start_f .. :try_end_34} :catchall_38

    if-lez v2, :cond_37

    return-object v1

    .line 64
    :cond_37
    goto :goto_39

    .line 63
    :catchall_38
    move-exception v1

    .line 65
    :goto_39
    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_3e

    goto :goto_42

    :cond_3e
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 66
    :goto_42
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa0

    if-le v1, v2, :cond_4f

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 67
    :cond_4f
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_56

    goto :goto_6b

    :cond_56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6b
    return-object v0
.end method

.method obj()Lorg/json/JSONObject;
    .registers 3

    .line 41
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->body:Ljava/lang/String;

    if-nez v1, :cond_8

    const-string v1, ""

    :cond_8
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-object v0

    .line 42
    :catchall_c
    move-exception v0

    .line 43
    const/4 v0, 0x0

    return-object v0
.end method

.method ok()Z
    .registers 3

    .line 36
    iget v0, p0, Lde/telekom/epub/ui/manga/RakuClient$Resp;->code:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_c

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method
