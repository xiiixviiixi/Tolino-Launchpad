.class final Lde/telekom/epub/ui/manga/AniListAuth$Session;
.super Ljava/lang/Object;
.source "AniListAuth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/AniListAuth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;
    }
.end annotation


# instance fields
.field private final app:Landroid/content/Context;

.field private final clientId:Ljava/lang/String;

.field private volatile connected:Z

.field private final listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

.field private volatile running:Z

.field private final secret:Ljava/lang/String;

.field private server:Ljava/net/ServerSocket;

.field private thread:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;)V
    .registers 5

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 238
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    .line 239
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->connected:Z

    .line 244
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->app:Landroid/content/Context;

    .line 245
    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->clientId:Ljava/lang/String;

    .line 246
    iput-object p3, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    .line 247
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->randomSecret()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->secret:Ljava/lang/String;

    .line 248
    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/manga/AniListAuth$Session;)V
    .registers 1

    .line 233
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->serve()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;
    .registers 1

    .line 233
    iget-object p0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Z
    .registers 1

    .line 233
    iget-boolean p0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->connected:Z

    return p0
.end method

.method private closeServer()V
    .registers 3

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->server:Ljava/net/ServerSocket;

    .line 268
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->server:Ljava/net/ServerSocket;

    .line 269
    if-eqz v0, :cond_c

    .line 271
    :try_start_7
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    .line 273
    goto :goto_c

    .line 272
    :catchall_b
    move-exception v0

    .line 275
    :cond_c
    :goto_c
    return-void
.end method

.method private static esc(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 473
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 474
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 475
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4d

    .line 476
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 477
    const/16 v3, 0x26

    if-ne v2, v3, :cond_1f

    const-string v2, "&amp;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 478
    :cond_1f
    const/16 v3, 0x3c

    if-ne v2, v3, :cond_29

    const-string v2, "&lt;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 479
    :cond_29
    const/16 v3, 0x3e

    if-ne v2, v3, :cond_33

    const-string v2, "&gt;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 480
    :cond_33
    const/16 v3, 0x22

    if-ne v2, v3, :cond_3d

    const-string v2, "&quot;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 481
    :cond_3d
    const/16 v3, 0x27

    if-ne v2, v3, :cond_47

    const-string v2, "&#39;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 482
    :cond_47
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 475
    :goto_4a
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 484
    :cond_4d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static formValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 565
    const-string v0, ""

    if-eqz p0, :cond_46

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_46

    .line 566
    :cond_b
    const-string v1, "&"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 567
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_13
    array-length v3, p0

    if-ge v2, v3, :cond_45

    .line 568
    aget-object v3, p0, v2

    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 569
    if-ltz v3, :cond_27

    aget-object v4, p0, v2

    invoke-virtual {v4, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_29

    :cond_27
    aget-object v4, p0, v2

    .line 570
    :goto_29
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_32

    .line 567
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 571
    :cond_32
    if-ltz v3, :cond_3c

    aget-object p0, p0, v2

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 573
    :cond_3c
    :try_start_3c
    const-string p0, "UTF-8"

    invoke-static {v0, p0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_42
    .catchall {:try_start_3c .. :try_end_42} :catchall_43

    return-object p0

    .line 574
    :catchall_43
    move-exception p0

    .line 575
    return-object v0

    .line 578
    :cond_45
    return-object v0

    .line 565
    :cond_46
    :goto_46
    return-object v0
.end method

.method private handleClient(Ljava/net/Socket;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 351
    const/16 v0, 0x1f40

    invoke-virtual {p1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 352
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->readRequest(Ljava/io/InputStream;)Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;

    move-result-object v0

    .line 353
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    .line 354
    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_21

    .line 355
    const-string v0, "Bad request."

    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->htmlPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x190

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->sendResponse(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 356
    return-void

    .line 358
    :cond_21
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->secret:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 359
    iget-object v4, v0, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;->path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4a

    .line 360
    const-string v0, "Page not found."

    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->htmlPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x194

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->sendResponse(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 361
    return-void

    .line 363
    :cond_4a
    const-string v3, "GET"

    iget-object v4, v0, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;->method:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const-string v4, ""

    const/16 v5, 0xc8

    if-eqz v3, :cond_60

    .line 364
    invoke-direct {p0, v4, v1, v2}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->htmlPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v5, v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->sendResponse(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 365
    return-void

    .line 367
    :cond_60
    const-string v3, "POST"

    iget-object v6, v0, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;->method:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_76

    .line 368
    const-string v0, "Method not allowed."

    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->htmlPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x195

    invoke-static {p1, v1, v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->sendResponse(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 369
    return-void

    .line 371
    :cond_76
    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;->body:Ljava/lang/String;

    const-string v3, "token"

    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->formValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 372
    # getter for: Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListAuth;->access$000()Landroid/os/Handler;

    move-result-object v3

    new-instance v6, Lde/telekom/epub/ui/manga/AniListAuth$Session$4;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session$4;-><init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;)V

    invoke-virtual {v3, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 378
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth;->checkViewerBlocking(Ljava/lang/String;)Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    move-result-object v3

    .line 379
    iget-boolean v6, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    const-string v7, "TOLINO_ANILIST"

    if-nez v6, :cond_9a

    .line 380
    const-string p1, "AniList login page closed during token check"

    invoke-static {v7, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    return-void

    .line 383
    :cond_9a
    iget-boolean v6, v3, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->ok:Z

    if-eqz v6, :cond_ec

    .line 384
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth;->cleanToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v6, v3, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->name:Ljava/lang/String;

    invoke-static {v0, v6}, Lde/telekom/epub/ui/manga/AniListStore;->saveToken(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b8

    .line 385
    nop

    .line 386
    const-string v0, "Could not save the token on the Tolino."

    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->htmlPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v5, v1}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->sendResponse(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 387
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->postRejected(Ljava/lang/String;)V

    .line 388
    return-void

    .line 390
    :cond_b8
    iget-object v0, v3, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->name:Ljava/lang/String;

    .line 391
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AniList connected as "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    const/4 v1, 0x1

    invoke-direct {p0, v4, v0, v1}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->htmlPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v5, v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->sendResponse(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 393
    iput-boolean v1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->connected:Z

    .line 394
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    .line 395
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->closeServer()V

    .line 396
    # getter for: Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListAuth;->access$000()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/manga/AniListAuth$Session$5;

    invoke-direct {v0, p0, v3}, Lde/telekom/epub/ui/manga/AniListAuth$Session$5;-><init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 402
    return-void

    .line 404
    :cond_ec
    iget-object v0, v3, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->message:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->htmlPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v5, v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->sendResponse(Ljava/io/OutputStream;ILjava/lang/String;)V

    .line 405
    iget-object p1, v3, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->message:Ljava/lang/String;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->postRejected(Ljava/lang/String;)V

    .line 406
    return-void
.end method

.method private htmlPage(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 7

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 428
    const-string v1, "<!doctype html><html><head><meta charset=\"utf-8\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 429
    const-string v2, "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 430
    const-string v2, "<title>AniList login</title><style>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 431
    const-string v2, "body{font-family:system-ui,Arial,sans-serif;margin:0;padding:24px;background:#fff;color:#111;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 432
    const-string v2, "main{max-width:620px;margin:0 auto;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 433
    const-string v2, "h1{font-size:28px;margin:0 0 14px;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 434
    const-string v2, "p{font-size:19px;line-height:1.45;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 435
    const-string v2, "a.btn,button{display:block;box-sizing:border-box;width:100%;padding:15px 16px;margin:14px 0;"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 436
    const-string v2, "font-size:21px;font-weight:700;text-align:center;border:2px solid #111;"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 437
    const-string v2, "border-radius:0;background:#111;color:#fff;text-decoration:none;cursor:pointer;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 438
    const-string v2, "a.btn.secondary{background:#fff;color:#111;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 439
    const-string v2, "textarea{box-sizing:border-box;width:100%;height:170px;padding:12px;font-size:17px;"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 440
    const-string v2, "border:2px solid #111;border-radius:0;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 441
    const-string v2, ".error{border:2px solid #111;padding:12px;font-size:18px;font-weight:700;margin:12px 0;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 442
    const-string v2, ".ok{font-size:24px;font-weight:700;margin:20px 0;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 443
    const-string v2, "small{font-size:16px;color:#444;line-height:1.4;display:block;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 444
    const-string v2, "</style></head><body><main>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    if-eqz p3, :cond_87

    .line 446
    const-string p1, "<h1>Connected to AniList</h1><p class=\"ok\">Connected as "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 447
    invoke-static {p2}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "</p>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 448
    const-string p2, "<p>You can close this page and return to the Tolino.</p>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_11d

    .line 450
    :cond_87
    const-string p2, "<h1>Connect AniList</h1>"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    if-eqz p1, :cond_a7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_a7

    .line 452
    const-string p2, "<div class=\"error\">"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "</div>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    :cond_a7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "https://anilist.co/api/v2/oauth/authorize?client_id="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->clientId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "&response_type=token"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 455
    const-string p2, "<p><strong>Step 1.</strong> Open the AniList login page on this phone or PC.</p>"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 456
    const-string p3, "<a class=\"btn\" href=\""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 457
    const-string p2, "\" target=\"_blank\" rel=\"noopener\">Open AniList login</a>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 458
    const-string p2, "<p><strong>Step 2.</strong> Sign in and tap <strong>Authorize</strong>. "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 459
    const-string p2, "AniList will show your personal token.</p>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 460
    const-string p2, "<p><strong>Step 3.</strong> Copy the token, paste it below, and tap Save.</p>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 461
    const-string p2, "<form method=\"post\" action=\"/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->secret:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\">"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 462
    const-string p2, "<textarea name=\"token\" autocomplete=\"off\" autocapitalize=\"off\" "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 463
    const-string p2, "autocorrect=\"off\" spellcheck=\"false\" placeholder=\"Paste AniList token here\"></textarea>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 464
    const-string p2, "<button type=\"submit\">Save token</button></form>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 465
    const-string p2, "<small>Keep this page open. This address stops working after 5 minutes. "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 466
    const-string p2, "The token is saved only on your Tolino.</small>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 468
    :goto_11d
    const-string p1, "</main></body></html>"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 469
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private postRejected(Ljava/lang/String;)V
    .registers 4

    .line 409
    # getter for: Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListAuth;->access$000()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/manga/AniListAuth$Session$6;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/AniListAuth$Session$6;-><init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 415
    return-void
.end method

.method private randomSecret()Ljava/lang/String;
    .registers 6

    .line 418
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    .line 419
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 420
    const/4 v2, 0x0

    :goto_b
    const/16 v3, 0xa

    if-ge v2, v3, :cond_23

    .line 421
    const-string v3, "abcdefghjkmnpqrstuvwxyz23456789"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 420
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 423
    :cond_23
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readRequest(Ljava/io/InputStream;)Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;
    .registers 14

    .line 516
    const-string v0, "UTF-8"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 517
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 518
    :goto_a
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x4

    const/16 v8, 0x4000

    const/4 v9, 0x1

    if-ge v5, v8, :cond_3f

    .line 519
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v5

    .line 520
    if-gez v5, :cond_1c

    return-object v1

    .line 521
    :cond_1c
    invoke-virtual {v2, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 522
    const/16 v10, 0xd

    if-eqz v4, :cond_25

    if-ne v4, v6, :cond_2a

    :cond_25
    if-ne v5, v10, :cond_2a

    add-int/lit8 v4, v4, 0x1

    goto :goto_3b

    .line 523
    :cond_2a
    if-eq v4, v9, :cond_2f

    const/4 v11, 0x3

    if-ne v4, v11, :cond_36

    :cond_2f
    const/16 v11, 0xa

    if-ne v5, v11, :cond_36

    add-int/lit8 v4, v4, 0x1

    goto :goto_3b

    .line 524
    :cond_36
    if-ne v5, v10, :cond_3a

    const/4 v4, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v4, 0x0

    .line 525
    :goto_3b
    if-ne v4, v7, :cond_3e

    goto :goto_3f

    .line 526
    :cond_3e
    goto :goto_a

    .line 527
    :cond_3f
    :goto_3f
    if-eq v4, v7, :cond_42

    return-object v1

    .line 528
    :cond_42
    new-instance v4, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    invoke-direct {v4, v2, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 529
    const-string v2, "\r\n"

    invoke-virtual {v4, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 530
    array-length v4, v2

    if-nez v4, :cond_55

    return-object v1

    .line 531
    :cond_55
    aget-object v4, v2, v3

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 532
    array-length v5, v4

    if-ge v5, v6, :cond_61

    return-object v1

    .line 533
    :cond_61
    aget-object v5, v4, v3

    .line 534
    aget-object v4, v4, v9

    .line 535
    const/16 v6, 0x3f

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 536
    if-ltz v6, :cond_71

    invoke-virtual {v4, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 537
    :cond_71
    nop

    .line 538
    const/4 v6, 0x0

    :goto_73
    array-length v7, v2

    if-ge v9, v7, :cond_a4

    .line 539
    aget-object v7, v2, v9

    .line 540
    const/16 v10, 0x3a

    invoke-virtual {v7, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    .line 541
    if-gtz v10, :cond_81

    goto :goto_a1

    .line 542
    :cond_81
    invoke-virtual {v7, v3, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 543
    const-string v12, "Content-Length"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11
    :try_end_8f
    .catchall {:try_start_3 .. :try_end_8f} :catchall_c5

    if-eqz v11, :cond_a1

    .line 545
    add-int/lit8 v10, v10, 0x1

    :try_start_93
    invoke-virtual {v7, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_9f
    .catchall {:try_start_93 .. :try_end_9f} :catchall_a0

    .line 547
    goto :goto_a1

    .line 546
    :catchall_a0
    move-exception v7

    .line 538
    :cond_a1
    :goto_a1
    add-int/lit8 v9, v9, 0x1

    goto :goto_73

    .line 550
    :cond_a4
    if-ltz v6, :cond_c4

    if-le v6, v8, :cond_a9

    goto :goto_c4

    .line 551
    :cond_a9
    :try_start_a9
    new-array v2, v6, [B

    .line 552
    const/4 v7, 0x0

    .line 553
    :goto_ac
    if-ge v7, v6, :cond_b9

    .line 554
    sub-int v8, v6, v7

    invoke-virtual {p0, v2, v7, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v8

    .line 555
    if-gtz v8, :cond_b7

    goto :goto_b9

    .line 556
    :cond_b7
    add-int/2addr v7, v8

    .line 557
    goto :goto_ac

    .line 558
    :cond_b9
    :goto_b9
    new-instance p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v2, v3, v7, v0}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-direct {p0, v5, v4, v6}, Lde/telekom/epub/ui/manga/AniListAuth$Session$Request;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c3
    .catchall {:try_start_a9 .. :try_end_c3} :catchall_c5

    return-object p0

    .line 550
    :cond_c4
    :goto_c4
    return-object v1

    .line 559
    :catchall_c5
    move-exception p0

    .line 560
    return-object v1
.end method

.method private static sendResponse(Ljava/io/OutputStream;ILjava/lang/String;)V
    .registers 6

    .line 489
    const-string v0, "UTF-8"

    :try_start_2
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 490
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP/1.1 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xc8

    if-ne p1, v2, :cond_1c

    const-string p1, " OK"

    goto :goto_1e

    :cond_1c
    const-string p1, " Error"

    :goto_1e
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\nContent-Type: text/html; charset=utf-8\r\nCache-Control: no-store\r\nConnection: close\r\nContent-Length: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length v1, p2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\r\n\r\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 495
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 496
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 497
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_44
    .catchall {:try_start_2 .. :try_end_44} :catchall_45

    .line 499
    goto :goto_46

    .line 498
    :catchall_45
    move-exception p0

    .line 500
    :goto_46
    return-void
.end method

.method private serve()V
    .registers 12

    .line 278
    const-string v0, "AniList phone token page stopped"

    const-string v1, "TOLINO_ANILIST"

    .line 280
    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->app:Landroid/content/Context;

    invoke-static {v3}, Lde/telekom/epub/ui/manga/AniListAuth;->localIpAddress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 281
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_21

    .line 282
    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    const-string v4, "Connect the Tolino to Wi-Fi first.\n\nThe phone and the Tolino must use the same Wi-Fi network."

    # invokes: Lde/telekom/epub/ui/manga/AniListAuth;->postError(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V
    invoke-static {v3, v4}, Lde/telekom/epub/ui/manga/AniListAuth;->access$200(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V

    .line 284
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_117

    .line 344
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    .line 345
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->closeServer()V

    .line 346
    nop

    .line 285
    return-void

    .line 287
    :cond_21
    :try_start_21
    new-instance v4, Ljava/net/ServerSocket;

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    const/4 v6, 0x4

    invoke-direct {v4, v2, v6, v5}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    .line 288
    iput-object v4, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->server:Ljava/net/ServerSocket;

    .line 289
    iget-boolean v5, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    if-nez v5, :cond_3b

    .line 290
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->closeServer()V
    :try_end_34
    .catchall {:try_start_21 .. :try_end_34} :catchall_117

    .line 344
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    .line 345
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->closeServer()V

    .line 346
    nop

    .line 291
    return-void

    .line 293
    :cond_3b
    const/16 v5, 0x1f4

    :try_start_3d
    invoke-virtual {v4, v5}, Ljava/net/ServerSocket;->setSoTimeout(I)V

    .line 294
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "http://"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v4}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->secret:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_6d
    .catchall {:try_start_3d .. :try_end_6d} :catchall_117

    .line 295
    nop

    .line 296
    const/4 v5, 0x1

    :try_start_6f
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AniList phone token page started on port "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    # getter for: Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListAuth;->access$000()Landroid/os/Handler;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/ui/manga/AniListAuth$Session$2;

    invoke-direct {v7, p0, v3}, Lde/telekom/epub/ui/manga/AniListAuth$Session$2;-><init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 303
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/32 v8, 0x493e0

    add-long/2addr v6, v8

    .line 304
    :goto_9d
    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    if-eqz v3, :cond_10f

    .line 305
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    cmp-long v3, v8, v6

    if-lez v3, :cond_b8

    .line 306
    # getter for: Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListAuth;->access$000()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lde/telekom/epub/ui/manga/AniListAuth$Session$3;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session$3;-><init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 312
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z
    :try_end_b7
    .catchall {:try_start_6f .. :try_end_b7} :catchall_115

    .line 313
    goto :goto_10f

    .line 317
    :cond_b8
    :try_start_b8
    invoke-virtual {v4}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v3
    :try_end_bc
    .catch Ljava/net/SocketTimeoutException; {:try_start_b8 .. :try_end_bc} :catch_10d
    .catchall {:try_start_b8 .. :try_end_bc} :catchall_f1

    .line 323
    nop

    .line 324
    if-nez v3, :cond_c0

    goto :goto_9d

    .line 326
    :cond_c0
    :try_start_c0
    invoke-direct {p0, v3}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->handleClient(Ljava/net/Socket;)V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_c9

    .line 331
    :try_start_c3
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_c6
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_c7

    .line 333
    :goto_c6
    goto :goto_e4

    .line 332
    :catchall_c7
    move-exception v3

    .line 334
    goto :goto_e4

    .line 327
    :catchall_c9
    move-exception v8

    .line 328
    :try_start_ca
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "AniList phone page request failed: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e0
    .catchall {:try_start_ca .. :try_end_e0} :catchall_ea

    .line 331
    :try_start_e0
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_e3
    .catchall {:try_start_e0 .. :try_end_e3} :catchall_c7

    goto :goto_c6

    .line 335
    :goto_e4
    :try_start_e4
    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->connected:Z
    :try_end_e6
    .catchall {:try_start_e4 .. :try_end_e6} :catchall_115

    if-eqz v3, :cond_e9

    goto :goto_10f

    .line 336
    :cond_e9
    goto :goto_9d

    .line 330
    :catchall_ea
    move-exception v4

    .line 331
    :try_start_eb
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_ef

    .line 333
    goto :goto_f0

    .line 332
    :catchall_ef
    move-exception v3

    .line 334
    :goto_f0
    :try_start_f0
    throw v4

    .line 320
    :catchall_f1
    move-exception v3

    .line 321
    iget-boolean v4, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    if-eqz v4, :cond_10c

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AniList phone page accept failed: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10c
    .catchall {:try_start_f0 .. :try_end_10c} :catchall_115

    .line 322
    :cond_10c
    goto :goto_10f

    .line 318
    :catch_10d
    move-exception v3

    .line 319
    goto :goto_9d

    .line 344
    :cond_10f
    :goto_10f
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    .line 345
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->closeServer()V

    .line 346
    goto :goto_141

    .line 337
    :catchall_115
    move-exception v3

    goto :goto_119

    :catchall_117
    move-exception v3

    const/4 v5, 0x0

    .line 338
    :goto_119
    :try_start_119
    iget-boolean v4, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    if-eqz v4, :cond_13a

    .line 339
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AniList phone page failed: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    const-string v4, "Could not start the phone page.\n\nCheck Wi-Fi and try again."

    # invokes: Lde/telekom/epub/ui/manga/AniListAuth;->postError(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V
    invoke-static {v3, v4}, Lde/telekom/epub/ui/manga/AniListAuth;->access$200(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V
    :try_end_13a
    .catchall {:try_start_119 .. :try_end_13a} :catchall_145

    .line 344
    :cond_13a
    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    .line 345
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->closeServer()V

    .line 346
    if-eqz v5, :cond_144

    :goto_141
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    :cond_144
    return-void

    .line 344
    :catchall_145
    move-exception v3

    iput-boolean v2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    .line 345
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->closeServer()V

    .line 346
    if-eqz v5, :cond_150

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    :cond_150
    goto :goto_152

    :goto_151
    throw v3

    :goto_152
    goto :goto_151
.end method


# virtual methods
.method start()V
    .registers 4

    .line 251
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/manga/AniListAuth$Session$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session$1;-><init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;)V

    const-string v2, "AniListLoginPage"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->thread:Ljava/lang/Thread;

    .line 257
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 258
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 259
    return-void
.end method

.method stop()V
    .registers 2

    .line 262
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session;->running:Z

    .line 263
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->closeServer()V

    .line 264
    return-void
.end method
