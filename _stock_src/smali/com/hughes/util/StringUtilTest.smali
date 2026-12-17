.class public Lcom/hughes/util/StringUtilTest;
.super Ljunit/framework/TestCase;
.source "StringUtilTest.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljunit/framework/TestCase;-><init>()V

    return-void
.end method


# virtual methods
.method public testRemove()V
    .locals 8

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "a<!--asdfasdf-->b<!---> -->c<!---->d"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "<!--"

    const/16 v3, 0x10

    .line 30
    invoke-static {v2, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v4

    const-string v5, "-->"

    .line 31
    invoke-static {v5, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v6

    const/4 v7, 0x1

    .line 30
    invoke-static {v0, v4, v6, v7}, Lcom/hughes/util/StringUtil;->remove(Ljava/lang/StringBuilder;Ljava/util/regex/Pattern;Ljava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v4

    const-string v6, "<!--asdfasdf-->"

    .line 28
    invoke-static {v6, v4}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "ab<!---> -->c<!---->d"

    invoke-static {v6, v4}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-static {v2, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v4

    .line 37
    invoke-static {v5, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v6

    .line 36
    invoke-static {v0, v4, v6, v7}, Lcom/hughes/util/StringUtil;->remove(Ljava/lang/StringBuilder;Ljava/util/regex/Pattern;Ljava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v4

    const-string v6, "<!---> -->"

    .line 34
    invoke-static {v6, v4}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-static {v2, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v4

    .line 41
    invoke-static {v5, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v6

    .line 40
    invoke-static {v0, v4, v6, v7}, Lcom/hughes/util/StringUtil;->remove(Ljava/lang/StringBuilder;Ljava/util/regex/Pattern;Ljava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v0

    const-string v4, "<!---->"

    .line 38
    invoke-static {v4, v0}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    invoke-static {v2, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 47
    invoke-static {v5, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 46
    invoke-static {v0, v1, v2}, Lcom/hughes/util/StringUtil;->removeAll(Ljava/lang/StringBuilder;Ljava/util/regex/Pattern;Ljava/util/regex/Pattern;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "abcd"

    .line 44
    invoke-static {v1, v0}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public testURLs()V
    .locals 3

    const-string v0, "asdf< >a%b%c<->asdf"

    .line 66
    invoke-static {v0}, Lcom/hughes/util/StringUtil;->encodeForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "asdf%3C+%3Ea%25b%25c%3C-%3Easdf"

    invoke-static {v2, v1}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-static {v2}, Lcom/hughes/util/StringUtil;->decodeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "r\u00f6ten"

    .line 73
    invoke-static {v0}, Lcom/hughes/util/StringUtil;->encodeForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "r%C3%B6ten"

    invoke-static {v2, v1}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-static {v2}, Lcom/hughes/util/StringUtil;->decodeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "%"

    .line 80
    invoke-static {v0}, Lcom/hughes/util/StringUtil;->encodeForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "%25"

    invoke-static {v2, v1}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-static {v2}, Lcom/hughes/util/StringUtil;->decodeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public testZip()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "abcdabcdabcdabcdabcdabcdabcdabcdabcdabcdabcdabcdabcdabcdabcdabcdabcdabcd"

    .line 52
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 53
    invoke-static {v1}, Lcom/hughes/util/StringUtil;->zipBytes([B)[B

    move-result-object v2

    .line 54
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "zipped "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " bytes to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " bytes."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 56
    array-length v1, v1

    new-array v1, v1, [B

    .line 57
    invoke-static {v2, v1}, Lcom/hughes/util/StringUtil;->unzipFully([B[B)V

    .line 58
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    .line 59
    invoke-static {v0, v2}, Lcom/hughes/util/StringUtilTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
