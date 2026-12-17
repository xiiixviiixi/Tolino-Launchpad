.class public Lde/telekom/epub/ui/dialog/WifiDialog;
.super Landroid/app/Dialog;
.source "WifiDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/text/TextWatcher;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;
    }
.end annotation


# static fields
.field private static final ANONYMOUS_IDENTITY_NAME:Ljava/lang/String; = "anonymous_identity"

.field public static final BUTTON_FORGET:I = -0x3

.field public static final BUTTON_SUBMIT:I = -0x1

.field public static final BUTTON_SUBMIT_HIGHLIGHTED:I = 0x11111111

.field public static final BUTTON_SUBMIT_WPS:I = -0x5f5f5f60

.field private static final CA_CERT_NAME:Ljava/lang/String; = "ca_cert"

.field private static final CLIENT_CERT_NAME:Ljava/lang/String; = "client_cert"

.field private static final EAP_NAME:Ljava/lang/String; = "eap"

.field private static final ENTERPRISE_FIELD_CLASS_NAME:Ljava/lang/String; = "android.net.wifi.WifiConfiguration$EnterpriseField"

.field private static final GET_VALUE_METHOD_NAME:Ljava/lang/String; = "value"

.field private static final IDENTITY_NAME:Ljava/lang/String; = "identity"

.field private static final KEYSTORE_SPACE:Ljava/lang/String; = "keystore://"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PASSWORD_NAME:Ljava/lang/String; = "password"

.field private static final PHASE2_NAME:Ljava/lang/String; = "phase2"

.field private static final PRIVATE_KEY_NAME:Ljava/lang/String; = "private_key"

.field private static final SET_VALUE_METHOD_NAME:Ljava/lang/String; = "setValue"

.field public static final TAB_PASSWORD:I = 0x1

.field public static final TAB_WPS:I = 0x2


# instance fields
.field private WPS_CONNECTION_TIMEOUT:I

.field private WPS_TIMER_COUNTDOWN_INTERVAL:I

.field final connected:Z

.field final edit:Z

.field private final mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

.field private mEapAnonymous:Landroid/widget/TextView;

.field private mEapCaCert:Landroid/widget/Spinner;

.field private mEapIdentity:Landroid/widget/TextView;

.field private mEapMethod:Landroid/widget/Spinner;

.field private mEapUserCert:Landroid/widget/Spinner;

.field private mListener:Landroid/content/DialogInterface$OnClickListener;

.field private mPassword:Landroid/widget/EditText;

.field private mPhase2:Landroid/widget/Spinner;

.field private mSecurity:I

.field private mSsid:Landroid/widget/TextView;

.field tabHeaderLayout:Landroid/widget/LinearLayout;

.field tabPassword:Lde/telekom/epub/ui/views/TelekomButton;

.field tabWPS:Lde/telekom/epub/ui/views/TelekomButton;

.field private wpsCounterDownTimer:Landroid/os/CountDownTimer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 145
    const-class v0, Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/dialog/WifiDialog;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 226
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 147
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->wpsCounterDownTimer:Landroid/os/CountDownTimer;

    const/16 v0, 0x7530

    .line 148
    iput v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->WPS_CONNECTION_TIMEOUT:I

    const/16 v0, 0x3e8

    .line 149
    iput v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->WPS_TIMER_COUNTDOWN_INTERVAL:I

    .line 150
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->tabPassword:Lde/telekom/epub/ui/views/TelekomButton;

    .line 151
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->tabWPS:Lde/telekom/epub/ui/views/TelekomButton;

    .line 152
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->tabHeaderLayout:Landroid/widget/LinearLayout;

    .line 227
    iput-boolean p4, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->edit:Z

    .line 228
    iput-boolean p5, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->connected:Z

    .line 229
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mListener:Landroid/content/DialogInterface$OnClickListener;

    .line 230
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-nez p3, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 231
    :cond_0
    invoke-virtual {p3}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result p1

    :goto_0
    iput p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSecurity:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/WifiDialog;)Z
    .locals 0

    .line 85
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->isValid()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/WifiDialog;I)Landroid/widget/Button;
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/WifiDialog;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->resetWifi()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/WifiDialog;)Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    .line 85
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/WifiDialog;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->startWPSTimeout()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/dialog/WifiDialog;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->failedWPS()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/dialog/WifiDialog;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->startWPS()V

    return-void
.end method

.method private addRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 236
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0157

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080456

    .line 237
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f08069c

    .line 238
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private failedWPS()V
    .locals 2

    .line 950
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/dialog/WifiDialog$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/WifiDialog$7;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private getButton(I)Landroid/widget/Button;
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f080717

    .line 262
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    return-object p1

    :cond_0
    const v0, 0x11111111

    if-ne p1, v0, :cond_1

    const p1, 0x7f080718

    .line 264
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    return-object p1

    :cond_1
    const/4 v0, -0x3

    if-ne p1, v0, :cond_2

    const p1, 0x7f080715

    .line 266
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    return-object p1

    :cond_2
    const/4 v0, -0x2

    if-ne p1, v0, :cond_3

    const p1, 0x7f080716

    .line 268
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    return-object p1

    :cond_3
    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "return null pointer"

    .line 270
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private hideKeyboard(Landroid/view/View;)V
    .locals 2

    .line 911
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 912
    invoke-virtual {p1}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method private isValid()Z
    .locals 1

    .line 418
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->validate()V

    const/4 v0, -0x1

    .line 419
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Button;->isEnabled()Z

    move-result v0

    return v0
.end method

.method private loadCertificates(Landroid/widget/Spinner;Ljava/lang/String;)V
    .locals 5

    .line 424
    invoke-static {}, Lde/telekom/epub/utils/wifi/KeyStore;->getInstance()Lde/telekom/epub/utils/wifi/KeyStore;

    move-result-object v0

    invoke-virtual {v0, p2}, Lde/telekom/epub/utils/wifi/KeyStore;->saw(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 425
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0e0557

    .line 426
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p2, :cond_1

    .line 428
    array-length v4, p2

    if-nez v4, :cond_0

    goto :goto_0

    .line 433
    :cond_0
    array-length v4, p2

    add-int/2addr v4, v3

    new-array v4, v4, [Ljava/lang/String;

    .line 434
    aput-object v1, v4, v2

    .line 435
    array-length v1, p2

    invoke-static {p2, v2, v4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    :cond_1
    :goto_0
    new-array v4, v3, [Ljava/lang/String;

    aput-object v1, v4, v2

    .line 439
    :goto_1
    new-instance p2, Landroid/widget/ArrayAdapter;

    const v1, 0x1090008

    invoke-direct {p2, v0, v1, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v0, 0x1090009

    .line 440
    invoke-virtual {p2, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 441
    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method public static requireKeyStore(Landroid/net/wifi/WifiConfiguration;)Z
    .locals 6

    .line 160
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x12

    if-lt v0, v2, :cond_0

    .line 161
    sget-object p0, Lde/telekom/epub/ui/dialog/WifiDialog;->LOG_TAG:Ljava/lang/String;

    const-string v0, "cert handling not (yet?) ported for Build.VERSION.SDK_INT >= 18 !"

    invoke-static {p0, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 165
    :cond_0
    const-class v0, Landroid/net/wifi/WifiConfiguration;

    const-string v2, "android.net.wifi.WifiConfiguration$EnterpriseField"

    invoke-static {v0, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getInnerClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string/jumbo v2, "value"

    .line 168
    invoke-static {v0, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 170
    const-class v2, Landroid/net/wifi/WifiConfiguration;

    const-string v3, "ca_cert"

    invoke-static {v2, v3}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 171
    const-class v3, Landroid/net/wifi/WifiConfiguration;

    const-string v4, "client_cert"

    invoke-static {v3, v4}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 172
    const-class v4, Landroid/net/wifi/WifiConfiguration;

    const-string v5, "private_key"

    invoke-static {v4, v5}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 174
    invoke-static {v2, v0, p0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 175
    invoke-static {v4, v0, p0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 176
    invoke-static {v3, v0, p0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const/4 v0, 0x3

    new-array v3, v0, [Ljava/lang/String;

    aput-object v2, v3, v1

    const/4 v2, 0x1

    aput-object v4, v3, v2

    const/4 v4, 0x2

    aput-object p0, v3, v4

    const/4 p0, 0x0

    :goto_0
    if-ge p0, v0, :cond_2

    .line 181
    aget-object v4, v3, p0

    if-eqz v4, :cond_1

    const-string v5, "keystore://"

    .line 182
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v2

    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method private resetWifi()V
    .locals 5

    .line 985
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x0

    .line 986
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 987
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lde/telekom/epub/ui/dialog/WifiDialog$8;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog$8;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;Landroid/net/wifi/WifiManager;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private selectTabView(I)V
    .locals 10

    const v0, 0x7f080550

    .line 796
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f08071a

    .line 797
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    const v2, 0x7f08071e

    .line 798
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    const v4, 0x7f080717

    const/16 v5, 0x8

    const/4 v6, 0x1

    const v7, 0x7f080718

    const/4 v8, 0x0

    if-eq p1, v6, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v9, 0x2

    if-ne p1, v9, :cond_2

    .line 820
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->tabPassword:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {p1, v8}, Lde/telekom/epub/ui/views/TelekomButton;->setSelected(Z)V

    .line 821
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->tabWPS:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {p1, v6}, Lde/telekom/epub/ui/views/TelekomButton;->setSelected(Z)V

    .line 823
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 824
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 825
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const p1, 0x7f08071f

    .line 827
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    const v0, 0x7f070190

    .line 828
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 829
    invoke-virtual {p1, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    const v0, 0x7f080720

    .line 831
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0e0629

    .line 832
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    .line 833
    invoke-virtual {v0, v8}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 835
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/view/View;->setEnabled(Z)V

    .line 836
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 839
    invoke-virtual {p0, v7}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/View;->setEnabled(Z)V

    .line 840
    invoke-virtual {p0, v7}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 841
    invoke-virtual {p0, v7}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/dialog/WifiDialog$4;

    invoke-direct {v2, p0, p1, v0}, Lde/telekom/epub/ui/dialog/WifiDialog$4;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;Landroid/widget/ImageView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 801
    :cond_1
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->tabPassword:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {p1, v6}, Lde/telekom/epub/ui/views/TelekomButton;->setSelected(Z)V

    .line 802
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->tabWPS:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {p1, v8}, Lde/telekom/epub/ui/views/TelekomButton;->setSelected(Z)V

    .line 804
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 805
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 806
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 808
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/View;->setEnabled(Z)V

    .line 809
    invoke-virtual {p0, v7}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/View;->setEnabled(Z)V

    .line 810
    invoke-virtual {p0, v7}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 811
    invoke-virtual {p0, v7}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/dialog/WifiDialog$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/WifiDialog$3;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    .line 615
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 616
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 617
    new-instance p2, Lde/telekom/epub/ui/dialog/WifiDialog$2;

    invoke-direct {p2, p0, p3, p1}, Lde/telekom/epub/ui/dialog/WifiDialog$2;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;Landroid/content/DialogInterface$OnClickListener;I)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 626
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method private setCertificate(Landroid/widget/Spinner;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 631
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "keystore://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    if-eqz p3, :cond_0

    .line 632
    invoke-virtual {p3, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 633
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p3, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/dialog/WifiDialog;->setSelection(Landroid/widget/Spinner;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private setSelection(Landroid/widget/Spinner;Ljava/lang/String;)V
    .locals 3

    if-eqz p2, :cond_1

    .line 640
    invoke-virtual {p1}, Landroid/widget/Spinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v0

    check-cast v0, Landroid/widget/ArrayAdapter;

    .line 641
    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    .line 642
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 643
    invoke-virtual {p1, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private showKeyboard(Landroid/view/View;)V
    .locals 2

    const p1, 0x7f080476

    .line 916
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 917
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x1

    .line 918
    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method private showSecurityFields()V
    .locals 11

    .line 670
    iget v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSecurity:I

    const/16 v1, 0x8

    const v2, 0x7f080550

    if-nez v0, :cond_0

    .line 671
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 674
    :cond_0
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 676
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    const/4 v3, -0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v0, :cond_2

    const v0, 0x7f080476

    .line 677
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    .line 678
    invoke-virtual {v0, p0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 679
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    new-instance v6, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;

    invoke-direct {v6, p0, v5}, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;Lde/telekom/epub/ui/dialog/WifiDialog$1;)V

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    const v0, 0x7f080615

    .line 680
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    invoke-virtual {v6, p0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 681
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 682
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    const v6, 0x80001

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 684
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v0

    if-eq v0, v3, :cond_1

    .line 685
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    const v6, 0x7f0e056b

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setHint(I)V

    .line 687
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v6, "input_method"

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_2

    const-string v0, "SettingsWifiActivity"

    const-string/jumbo v6, "toggleSoftInput forced by showSecurityFields"

    .line 691
    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 694
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v6, 0x5

    invoke-virtual {v0, v6}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 698
    :cond_2
    iget v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSecurity:I

    const v6, 0x7f080299

    const/4 v7, 0x3

    if-eq v0, v7, :cond_3

    .line 699
    invoke-virtual {p0, v6}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 702
    :cond_3
    invoke-virtual {p0, v6}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 704
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapMethod:Landroid/widget/Spinner;

    if-nez v0, :cond_a

    const v0, 0x7f08044a

    .line 705
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapMethod:Landroid/widget/Spinner;

    const v0, 0x7f08047a

    .line 706
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPhase2:Landroid/widget/Spinner;

    const v0, 0x7f080166

    .line 707
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapCaCert:Landroid/widget/Spinner;

    const v0, 0x7f080693

    .line 708
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapUserCert:Landroid/widget/Spinner;

    const v0, 0x7f08038c

    .line 709
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapIdentity:Landroid/widget/TextView;

    const v0, 0x7f080083

    .line 710
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapAnonymous:Landroid/widget/TextView;

    .line 712
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapCaCert:Landroid/widget/Spinner;

    const-string v1, "CACERT_"

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->loadCertificates(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 713
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapUserCert:Landroid/widget/Spinner;

    const-string v2, "USRPKEY_"

    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->loadCertificates(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 715
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v0

    if-eq v0, v3, :cond_a

    .line 716
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 718
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x12

    if-lt v3, v6, :cond_9

    .line 719
    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 720
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v3

    if-eq v3, v4, :cond_6

    const/4 v4, 0x2

    if-eq v3, v4, :cond_5

    if-eq v3, v7, :cond_4

    const-string v3, "PEAP"

    goto :goto_0

    :cond_4
    const-string v3, "PWD"

    goto :goto_0

    :cond_5
    const-string v3, "TTLS"

    goto :goto_0

    :cond_6
    const-string v3, "TLS"

    .line 733
    :goto_0
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v4

    if-eq v4, v7, :cond_8

    const/4 v6, 0x4

    if-eq v4, v6, :cond_7

    const-string v4, "-"

    goto :goto_1

    :cond_7
    const-string v4, "GTC"

    goto :goto_1

    :cond_8
    const-string v4, "MSCHAPV2"

    .line 743
    :goto_1
    sget-object v6, Lde/telekom/epub/ui/dialog/WifiDialog;->LOG_TAG:Ljava/lang/String;

    const-string v7, "cert handling not (yet?) ported for Build.VERSION.SDK_INT >= 18 !"

    invoke-static {v6, v7}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 746
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getIdentity()Ljava/lang/String;

    move-result-object v6

    .line 747
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v0

    move-object v7, v5

    goto :goto_2

    .line 749
    :cond_9
    const-class v3, Landroid/net/wifi/WifiConfiguration;

    const-string v4, "android.net.wifi.WifiConfiguration$EnterpriseField"

    invoke-static {v3, v4}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getInnerClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string/jumbo v4, "value"

    .line 751
    invoke-static {v3, v4}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 753
    const-class v4, Landroid/net/wifi/WifiConfiguration;

    const-string v5, "eap"

    invoke-static {v4, v5}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 754
    const-class v5, Landroid/net/wifi/WifiConfiguration;

    const-string v6, "phase2"

    invoke-static {v5, v6}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 755
    const-class v6, Landroid/net/wifi/WifiConfiguration;

    const-string v7, "ca_cert"

    invoke-static {v6, v7}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 756
    const-class v7, Landroid/net/wifi/WifiConfiguration;

    const-string v8, "private_key"

    invoke-static {v7, v8}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 758
    const-class v8, Landroid/net/wifi/WifiConfiguration;

    const-string v9, "identity"

    invoke-static {v8, v9}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    .line 759
    const-class v9, Landroid/net/wifi/WifiConfiguration;

    const-string v10, "anonymous_identity"

    invoke-static {v9, v10}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    .line 762
    invoke-static {v4, v3, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 763
    invoke-static {v5, v3, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 764
    invoke-static {v6, v3, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 765
    invoke-static {v7, v3, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 766
    invoke-static {v8, v3, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 767
    invoke-static {v9, v3, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v8

    .line 771
    :goto_2
    iget-object v8, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapMethod:Landroid/widget/Spinner;

    invoke-direct {p0, v8, v3}, Lde/telekom/epub/ui/dialog/WifiDialog;->setSelection(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 772
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPhase2:Landroid/widget/Spinner;

    invoke-direct {p0, v3, v4}, Lde/telekom/epub/ui/dialog/WifiDialog;->setSelection(Landroid/widget/Spinner;Ljava/lang/String;)V

    .line 773
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapCaCert:Landroid/widget/Spinner;

    invoke-direct {p0, v3, v1, v5}, Lde/telekom/epub/ui/dialog/WifiDialog;->setCertificate(Landroid/widget/Spinner;Ljava/lang/String;Ljava/lang/String;)V

    .line 774
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapUserCert:Landroid/widget/Spinner;

    invoke-direct {p0, v1, v2, v7}, Lde/telekom/epub/ui/dialog/WifiDialog;->setCertificate(Landroid/widget/Spinner;Ljava/lang/String;Ljava/lang/String;)V

    .line 775
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapIdentity:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 776
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapAnonymous:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a
    return-void
.end method

.method private startWPS()V
    .locals 4

    .line 922
    new-instance v0, Landroid/net/wifi/WpsInfo;

    invoke-direct {v0}, Landroid/net/wifi/WpsInfo;-><init>()V

    const/4 v1, 0x0

    .line 923
    iput v1, v0, Landroid/net/wifi/WpsInfo;->setup:I

    .line 924
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v2

    const-string/jumbo v3, "wifi"

    if-eqz v2, :cond_0

    .line 925
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 926
    new-instance v2, Lde/telekom/epub/ui/dialog/WifiDialog$6;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/dialog/WifiDialog$6;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    invoke-virtual {v1, v0, v2}, Landroid/net/wifi/WifiManager;->startWps(Landroid/net/wifi/WpsInfo;Landroid/net/wifi/WifiManager$WpsCallback;)V

    goto :goto_0

    :cond_0
    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "is KitKat"

    .line 944
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 945
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    invoke-static {v1, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->startWpsPbc(Landroid/net/wifi/WifiManager;Landroid/net/wifi/WpsInfo;)V

    :goto_0
    return-void
.end method

.method private startWPSTimeout()V
    .locals 7

    .line 856
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->wpsCounterDownTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 857
    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->wpsCounterDownTimer:Landroid/os/CountDownTimer;

    .line 858
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/dialog/WifiDialog$5;

    iget v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->WPS_CONNECTION_TIMEOUT:I

    int-to-long v3, v1

    iget v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->WPS_TIMER_COUNTDOWN_INTERVAL:I

    int-to-long v5, v1

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/dialog/WifiDialog$5;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;JJ)V

    .line 865
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/WifiDialog$5;->start()Landroid/os/CountDownTimer;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->wpsCounterDownTimer:Landroid/os/CountDownTimer;

    return-void
.end method

.method private validate()V
    .locals 5

    .line 784
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSsid:Landroid/widget/TextView;

    const v1, 0x11111111

    const/4 v2, -0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/TextView;->length()I

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 785
    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v0

    if-ne v0, v2, :cond_4

    :cond_1
    iget v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSecurity:I

    if-ne v0, v3, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    .line 786
    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    iget v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSecurity:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    const/16 v4, 0x8

    if-ge v0, v4, :cond_4

    .line 787
    :cond_3
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 788
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 790
    :cond_4
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 791
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_0
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 248
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->validate()V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public dismiss()V
    .locals 0

    .line 583
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->stopWPSTimeout()V

    .line 584
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method public getConfig()Landroid/net/wifi/WifiConfiguration;
    .locals 20

    move-object/from16 v0, p0

    .line 279
    iget-object v1, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v1

    if-eq v1, v3, :cond_0

    iget-boolean v1, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->edit:Z

    if-nez v1, :cond_0

    return-object v2

    .line 283
    :cond_0
    new-instance v1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v1}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 285
    iget-object v4, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    const/4 v5, 0x1

    if-nez v4, :cond_1

    .line 286
    iget-object v3, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSsid:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->convertToQuotedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 288
    iput-boolean v5, v1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    goto :goto_0

    .line 289
    :cond_1
    invoke-virtual {v4}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v4

    if-ne v4, v3, :cond_2

    .line 290
    iget-object v3, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v3}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->convertToQuotedString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    goto :goto_0

    .line 292
    :cond_2
    iget-object v3, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v3}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v3

    iput v3, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 295
    :goto_0
    iget v3, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSecurity:I

    const/4 v4, 0x0

    if-eqz v3, :cond_1e

    const/16 v6, 0x22

    if-eq v3, v5, :cond_19

    const/4 v7, 0x2

    if-eq v3, v7, :cond_15

    const/4 v6, 0x3

    if-eq v3, v6, :cond_3

    return-object v2

    .line 331
    :cond_3
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v2, v7}, Ljava/util/BitSet;->set(I)V

    .line 332
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v2, v6}, Ljava/util/BitSet;->set(I)V

    .line 334
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapMethod:Landroid/widget/Spinner;

    invoke-virtual {v8}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 335
    iget-object v8, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPhase2:Landroid/widget/Spinner;

    invoke-virtual {v8}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v8

    if-nez v8, :cond_4

    move-object v8, v3

    goto :goto_1

    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPhase2:Landroid/widget/Spinner;

    invoke-virtual {v9}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 336
    :goto_1
    iget-object v9, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapCaCert:Landroid/widget/Spinner;

    invoke-virtual {v9}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v9

    if-nez v9, :cond_5

    move-object v9, v3

    goto :goto_2

    :cond_5
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "keystore://CACERT_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapCaCert:Landroid/widget/Spinner;

    .line 337
    invoke-virtual {v10}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 338
    :goto_2
    iget-object v10, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapUserCert:Landroid/widget/Spinner;

    invoke-virtual {v10}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v10

    if-nez v10, :cond_6

    move-object v10, v3

    goto :goto_3

    :cond_6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "keystore://USRCERT_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapUserCert:Landroid/widget/Spinner;

    .line 339
    invoke-virtual {v11}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 340
    :goto_3
    iget-object v11, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapUserCert:Landroid/widget/Spinner;

    invoke-virtual {v11}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v11

    if-nez v11, :cond_7

    move-object v11, v3

    goto :goto_4

    :cond_7
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "keystore://USRPKEY_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapUserCert:Landroid/widget/Spinner;

    .line 341
    invoke-virtual {v12}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 342
    :goto_4
    iget-object v12, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapIdentity:Landroid/widget/TextView;

    invoke-virtual {v12}, Landroid/widget/TextView;->length()I

    move-result v12

    if-nez v12, :cond_8

    move-object v12, v3

    goto :goto_5

    :cond_8
    iget-object v12, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapIdentity:Landroid/widget/TextView;

    invoke-virtual {v12}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v12

    invoke-interface {v12}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v12

    .line 343
    :goto_5
    iget-object v13, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapAnonymous:Landroid/widget/TextView;

    invoke-virtual {v13}, Landroid/widget/TextView;->length()I

    move-result v13

    if-nez v13, :cond_9

    goto :goto_6

    :cond_9
    iget-object v3, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mEapAnonymous:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 344
    :goto_6
    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v14, 0x12

    if-lt v13, v14, :cond_12

    .line 345
    new-instance v9, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v9}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>()V

    const-string v10, "PEAP"

    .line 346
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-virtual {v9, v4}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    goto :goto_7

    :cond_a
    const-string v10, "TLS"

    .line 347
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-virtual {v9, v5}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    goto :goto_7

    :cond_b
    const-string v5, "TTLS"

    .line 348
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-virtual {v9, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    goto :goto_7

    :cond_c
    const-string v5, "PWD"

    .line 349
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {v9, v6}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    :cond_d
    :goto_7
    const-string v2, "-"

    .line 350
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-virtual {v9, v4}, Landroid/net/wifi/WifiEnterpriseConfig;->setPhase2Method(I)V

    goto :goto_8

    :cond_e
    const-string v2, "MSCHAPV2"

    .line 351
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-virtual {v9, v6}, Landroid/net/wifi/WifiEnterpriseConfig;->setPhase2Method(I)V

    goto :goto_8

    :cond_f
    const-string v2, "GTC"

    .line 352
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    const/4 v2, 0x4

    invoke-virtual {v9, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->setPhase2Method(I)V

    .line 353
    :cond_10
    :goto_8
    sget-object v2, Lde/telekom/epub/ui/dialog/WifiDialog;->LOG_TAG:Ljava/lang/String;

    const-string v4, "cert handling not (yet?) ported for Build.VERSION.SDK_INT >= 18 !"

    invoke-static {v2, v4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    invoke-virtual {v9, v12}, Landroid/net/wifi/WifiEnterpriseConfig;->setIdentity(Ljava/lang/String;)V

    .line 357
    invoke-virtual {v9, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 358
    iget-object v2, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->length()I

    move-result v2

    if-eqz v2, :cond_11

    .line 359
    iget-object v2, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->setPassword(Ljava/lang/String;)V

    .line 361
    :cond_11
    iput-object v9, v1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    goto/16 :goto_9

    .line 363
    :cond_12
    const-class v6, Landroid/net/wifi/WifiConfiguration;

    const-string v7, "android.net.wifi.WifiConfiguration$EnterpriseField"

    invoke-static {v6, v7}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getInnerClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "setValue"

    .line 364
    invoke-static {v6, v7}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 365
    const-class v7, Landroid/net/wifi/WifiConfiguration;

    const-string v13, "eap"

    invoke-static {v7, v13}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 366
    const-class v13, Landroid/net/wifi/WifiConfiguration;

    const-string v14, "phase2"

    invoke-static {v13, v14}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    .line 367
    const-class v14, Landroid/net/wifi/WifiConfiguration;

    const-string v15, "ca_cert"

    invoke-static {v14, v15}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v14

    .line 368
    const-class v15, Landroid/net/wifi/WifiConfiguration;

    const-string v4, "client_cert"

    invoke-static {v15, v4}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 370
    const-class v15, Landroid/net/wifi/WifiConfiguration;

    const-string v5, "private_key"

    invoke-static {v15, v5}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 372
    const-class v15, Landroid/net/wifi/WifiConfiguration;

    const-string v0, "identity"

    invoke-static {v15, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 373
    const-class v15, Landroid/net/wifi/WifiConfiguration;

    move-object/from16 v18, v3

    const-string v3, "anonymous_identity"

    invoke-static {v15, v3}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 375
    const-class v15, Landroid/net/wifi/WifiConfiguration;

    move-object/from16 v19, v3

    const-string v3, "password"

    invoke-static {v15, v3}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFieldAttributeFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    move-object/from16 v17, v3

    const/4 v15, 0x1

    new-array v3, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object v2, v3, v16

    .line 377
    invoke-static {v7, v6, v1, v3}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    new-array v2, v15, [Ljava/lang/Object;

    .line 378
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "auth="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v16

    invoke-static {v13, v6, v1, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v9, v2, v16

    .line 379
    invoke-static {v14, v6, v1, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v10, v2, v16

    .line 380
    invoke-static {v4, v6, v1, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v11, v2, v16

    .line 381
    invoke-static {v5, v6, v1, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v12, v2, v16

    .line 382
    invoke-static {v0, v6, v1, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    new-array v0, v15, [Ljava/lang/Object;

    aput-object v18, v0, v16

    move-object/from16 v2, v19

    .line 383
    invoke-static {v2, v6, v1, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    move-object/from16 v0, p0

    .line 384
    iget-object v2, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->length()I

    move-result v2

    if-eqz v2, :cond_13

    new-array v2, v15, [Ljava/lang/Object;

    .line 385
    iget-object v3, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v16

    move-object/from16 v3, v17

    invoke-static {v3, v6, v1, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setObject(Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 402
    :cond_13
    :goto_9
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_14

    sget-object v2, Lde/telekom/epub/ui/dialog/WifiDialog;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getConfig  SECURITY_EAP  config:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14
    return-object v1

    .line 318
    :cond_15
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 319
    iget-object v2, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->length()I

    move-result v2

    if-eqz v2, :cond_17

    .line 320
    iget-object v2, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[0-9A-Fa-f]{64}"

    .line 321
    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 322
    iput-object v2, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_a

    .line 324
    :cond_16
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 327
    :cond_17
    :goto_a
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_18

    sget-object v2, Lde/telekom/epub/ui/dialog/WifiDialog;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getConfig  SECURITY_PSK  config:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18
    return-object v1

    .line 301
    :cond_19
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 302
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 303
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 304
    iget-object v2, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->length()I

    move-result v2

    if-eqz v2, :cond_1d

    .line 305
    iget-object v2, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->length()I

    move-result v2

    .line 306
    iget-object v3, v0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xa

    if-eq v2, v4, :cond_1a

    const/16 v4, 0x1a

    if-eq v2, v4, :cond_1a

    const/16 v4, 0x3a

    if-ne v2, v4, :cond_1b

    :cond_1a
    const-string v4, "[0-9A-Fa-f]*"

    .line 308
    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 309
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    goto :goto_b

    :cond_1b
    const/4 v4, 0x5

    if-eq v2, v4, :cond_1c

    const/16 v4, 0xd

    if-eq v2, v4, :cond_1c

    const/16 v4, 0x1d

    if-ne v2, v4, :cond_1d

    .line 312
    :cond_1c
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    :cond_1d
    :goto_b
    return-object v1

    .line 297
    :cond_1e
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v2, v4}, Ljava/util/BitSet;->set(I)V

    return-object v1
.end method

.method public isEdit()Z
    .locals 1

    .line 413
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->edit:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 450
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    check-cast p1, Landroid/widget/CheckBox;

    .line 451
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x90

    goto :goto_0

    :cond_0
    const/16 p1, 0x80

    :goto_0
    or-int/lit8 p1, p1, 0x1

    .line 450
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 453
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    .line 454
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mPassword:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 463
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0156

    .line 465
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->setContentView(I)V

    .line 467
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 468
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 470
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    const v2, 0x11111111

    const v3, 0x7f0e0558

    const/4 v4, 0x0

    const/4 v5, -0x1

    if-nez v1, :cond_1

    const v0, 0x7f0e0555

    .line 471
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->setTitle(Ljava/lang/CharSequence;)V

    const v0, 0x7f080679

    .line 472
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f080632

    .line 473
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSsid:Landroid/widget/TextView;

    .line 474
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 475
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    const-string v0, "SettingsWifiActivity"

    const-string/jumbo v1, "toggleSoftInput by onCreate"

    .line 479
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_0
    const v0, 0x7f08054f

    .line 483
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    invoke-virtual {v0, p0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 484
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 485
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-direct {p0, v2, p1, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    goto/16 :goto_1

    .line 487
    :cond_1
    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->setTitle(Ljava/lang/CharSequence;)V

    const v1, 0x7f08071a

    .line 488
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 489
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 490
    iget-object v6, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v6}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v6

    if-nez v6, :cond_2

    const-string/jumbo v6, "wifi"

    .line 492
    invoke-virtual {p1, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/WifiManager;

    const-string v7, "connectivity"

    .line 493
    invoke-virtual {p1, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/ConnectivityManager;

    const/4 v8, 0x1

    .line 494
    invoke-virtual {v7, v8}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v7

    .line 495
    iget-object v8, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v6}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v6

    invoke-virtual {v7}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v7

    invoke-virtual {v8, v6, v7}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->update(Landroid/net/wifi/WifiInfo;Landroid/net/NetworkInfo$DetailedState;)V

    .line 496
    iget-object v6, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v6}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v6

    .line 503
    :cond_2
    iget-object v7, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v7}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getLevel()I

    move-result v7

    .line 504
    iget-object v8, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v8}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_3

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_IS_LARGE_SCREEN()Z

    move-result v8

    if-eqz v8, :cond_5

    :cond_3
    const v8, 0x7f020011

    .line 505
    invoke-virtual {v0, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v8

    const v9, 0x7f0e055a

    .line 506
    invoke-virtual {p1, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    .line 507
    invoke-virtual {v10}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result v10

    aget-object v8, v8, v10

    .line 506
    invoke-direct {p0, v1, v9, v8}, Lde/telekom/epub/ui/dialog/WifiDialog;->addRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V

    if-eq v7, v5, :cond_4

    const v8, 0x7f020012

    .line 510
    invoke-virtual {v0, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    const v8, 0x7f0e055b

    .line 511
    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    aget-object v0, v0, v7

    invoke-direct {p0, v1, v8, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->addRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_5

    const v8, 0x7f0e055c

    .line 516
    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 517
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "Mbps"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 516
    invoke-direct {p0, v1, v8, v9}, Lde/telekom/epub/ui/dialog/WifiDialog;->addRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v0

    if-eqz v0, :cond_5

    const v8, 0x7f0e0559

    .line 521
    invoke-virtual {p1, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 522
    invoke-static {v0}, Landroid/text/format/Formatter;->formatIpAddress(I)Ljava/lang/String;

    move-result-object v0

    .line 521
    invoke-direct {p0, v1, v8, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->addRow(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V

    .line 527
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v0

    if-eq v0, v5, :cond_6

    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->edit:Z

    if-eqz v0, :cond_7

    .line 528
    :cond_6
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->showSecurityFields()V

    .line 531
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->edit:Z

    if-eqz v0, :cond_9

    .line 532
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->connected:Z

    if-eqz v0, :cond_8

    const v0, 0x7f0e0571

    .line 534
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mListener:Landroid/content/DialogInterface$OnClickListener;

    .line 533
    invoke-direct {p0, v5, v0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    .line 537
    :cond_8
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mListener:Landroid/content/DialogInterface$OnClickListener;

    .line 536
    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_0

    :cond_9
    if-nez v6, :cond_a

    if-eq v7, v5, :cond_a

    .line 541
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-direct {p0, v2, v0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 546
    :cond_a
    :goto_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->connected:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mAccessPoint:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v0

    if-eq v0, v5, :cond_c

    :cond_b
    const/4 v0, -0x3

    const v1, 0x7f0e0087

    .line 547
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-direct {p0, v0, p1, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 552
    :cond_c
    :goto_1
    new-instance p1, Lde/telekom/epub/ui/dialog/WifiDialog$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/dialog/WifiDialog$1;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    const/4 v0, -0x2

    .line 565
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 566
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    const v2, 0x7f0e0180

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(I)V

    .line 567
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 569
    invoke-direct {p0, v5}, Lde/telekom/epub/ui/dialog/WifiDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 570
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->validate()V

    :cond_d
    const v0, 0x7f080719

    .line 573
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 592
    iput p3, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->mSecurity:I

    .line 593
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->showSecurityFields()V

    .line 594
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->validate()V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public setTitle(I)V
    .locals 1

    const v0, 0x7f08071c

    .line 665
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    const v0, 0x7f08071c

    .line 656
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public show()V
    .locals 0

    .line 578
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public showWPSView()V
    .locals 4

    const v0, 0x7f080679

    .line 875
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0e058e

    .line 876
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->setTitle(I)V

    const v0, 0x7f080550

    .line 877
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v2, 0x7f08071a

    .line 878
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const v3, 0x7f08071e

    .line 879
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 881
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 882
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 883
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v2, 0x7f08071f

    .line 885
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const v3, 0x7f070190

    .line 886
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 887
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    const v2, 0x7f080720

    .line 889
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f0e0629

    .line 890
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    .line 891
    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    const v2, 0x7f080717

    .line 893
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 894
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    const v1, 0x7f080718

    .line 896
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 897
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 898
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 899
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->startWPS()V

    .line 900
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-nez v0, :cond_0

    .line 901
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->startWPSTimeout()V

    .line 904
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    .line 906
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/WifiDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_1
    return-void
.end method

.method public stopWPSTimeout()V
    .locals 1

    .line 869
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog;->wpsCounterDownTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 870
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    :cond_0
    return-void
.end method
