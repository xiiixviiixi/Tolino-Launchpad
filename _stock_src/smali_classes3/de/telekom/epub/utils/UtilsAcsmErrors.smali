.class public Lde/telekom/epub/utils/UtilsAcsmErrors;
.super Ljava/lang/Object;
.source "UtilsAcsmErrors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static detectAcsmError(Ljava/lang/String;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 1

    const-string v0, "DW_FULFILL"

    .line 114
    invoke-static {v0, p0}, Lde/telekom/epub/utils/UtilsAcsmErrors;->detectAcsmError(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object p0

    return-object p0
.end method

.method public static detectAcsmError(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 3

    const-string p0, "E_LIC_ALREADY_FULFILLED_BY_ANOTHER_USER"

    .line 128
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 129
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 131
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto/16 :goto_2

    .line 134
    :cond_0
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto/16 :goto_2

    :cond_1
    const-string p0, "E_ADEPT_CORE_USER_NOT_ACTIVATED"

    .line 136
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 137
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 138
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto/16 :goto_2

    .line 140
    :cond_2
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto/16 :goto_2

    :cond_3
    const-string p0, "E_STREAM_ERROR"

    .line 142
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_c

    const-string p0, "E_ADEPT_IO"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_c

    const-string p0, "E_ADEPT_NETWORK"

    .line 143
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_c

    const-string p0, "E_ADEPT_IO_NON_SEQUENTIAL"

    .line 144
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    const-string p0, "E_ADEPT_NO_TOKEN"

    .line 146
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_b

    const-string p0, "W_ADEPT_CORE_INVALID_LOAN_TOKEN"

    .line 147
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_0

    :cond_5
    const-string p0, "W_ADEPT_CORE_EXPIRED"

    .line 149
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 150
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_USAGE_RIGHT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto :goto_2

    :cond_6
    const-string p0, "E_ADEPT_REQUEST_EXPIRED"

    .line 151
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 152
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_EXPIRED_REQUEST:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto :goto_2

    :cond_7
    const-string p0, "E_LIC_ALREADY_RETURNED"

    .line 153
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 154
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_LOAN_CONTENT_ALREADY_RETURNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto :goto_2

    :cond_8
    const-string p0, "W_ADEPT_CORE_NO_LOAN_TOKENS_FOUND"

    .line 155
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 156
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_NO_LOAN_TOKENS:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto :goto_2

    :cond_9
    const-string p0, "W_ADEPT_CORE_LOAN_NOT_ON_RECORD"

    .line 157
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 158
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_LOAN_NOT_ON_RECORD:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto :goto_2

    .line 160
    :cond_a
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_DEFAULT:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto :goto_2

    .line 148
    :cond_b
    :goto_0
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_INVALID_TOKEN:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    goto :goto_2

    .line 145
    :cond_c
    :goto_1
    sget-object p0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_NETWORK_CONNECTION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    :goto_2
    const-string v0, " "

    .line 162
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 163
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, ":"

    .line 164
    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_d

    .line 165
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 167
    :cond_d
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->setDrmWorkflowErrorString(Ljava/lang/String;)V

    return-object p0
.end method

.method public static isAdobeDrmError(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "E_"

    .line 180
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v0, "E_ADEPT"

    .line 181
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "E_LIC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "E_ACT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "E_STREAM_ERROR"

    .line 182
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "E_URLLINK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "E_PACK"

    .line 183
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "E_AUTH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "E_LSGN"

    .line 184
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_0
    const-string v0, "W_ADEPT"

    .line 188
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "LIC_NO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "AUTH_FAILED"

    .line 189
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "ADEPT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method
