.class public Lcom/ibm/icu/impl/LocaleIDs;
.super Ljava/lang/Object;
.source "LocaleIDs.java"


# static fields
.field private static _countries:[Ljava/lang/String;

.field private static _countries3:[Ljava/lang/String;

.field private static _deprecatedCountries:[Ljava/lang/String;

.field private static _languages:[Ljava/lang/String;

.field private static _languages3:[Ljava/lang/String;

.field private static _obsoleteCountries:[Ljava/lang/String;

.field private static _obsoleteCountries3:[Ljava/lang/String;

.field private static _obsoleteLanguages:[Ljava/lang/String;

.field private static _obsoleteLanguages3:[Ljava/lang/String;

.field private static _replacementCountries:[Ljava/lang/String;

.field private static _replacementLanguages:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findIndex([Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    .line 129
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 130
    aget-object v1, p0, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static getCurrentCountryID(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 518
    invoke-static {}, Lcom/ibm/icu/impl/LocaleIDs;->initCountryTables()V

    .line 519
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_deprecatedCountries:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 521
    sget-object p0, Lcom/ibm/icu/impl/LocaleIDs;->_replacementCountries:[Ljava/lang/String;

    aget-object p0, p0, v0

    :cond_0
    return-object p0
.end method

.method public static getCurrentLanguageID(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 527
    invoke-static {}, Lcom/ibm/icu/impl/LocaleIDs;->initLanguageTables()V

    .line 528
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteLanguages:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 530
    sget-object p0, Lcom/ibm/icu/impl/LocaleIDs;->_replacementLanguages:[Ljava/lang/String;

    aget-object p0, p0, v0

    :cond_0
    return-object p0
.end method

.method public static getISO3Country(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 52
    invoke-static {}, Lcom/ibm/icu/impl/LocaleIDs;->initCountryTables()V

    .line 54
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_countries:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 56
    sget-object p0, Lcom/ibm/icu/impl/LocaleIDs;->_countries3:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0

    .line 58
    :cond_0
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteCountries:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    .line 60
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteCountries3:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static getISO3Language(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 76
    invoke-static {}, Lcom/ibm/icu/impl/LocaleIDs;->initLanguageTables()V

    .line 78
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_languages:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 80
    sget-object p0, Lcom/ibm/icu/impl/LocaleIDs;->_languages3:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0

    .line 82
    :cond_0
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteLanguages:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    .line 84
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteLanguages3:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static getISOCountries()[Ljava/lang/String;
    .locals 1

    .line 26
    invoke-static {}, Lcom/ibm/icu/impl/LocaleIDs;->initCountryTables()V

    .line 27
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_countries:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static getISOLanguages()[Ljava/lang/String;
    .locals 1

    .line 39
    invoke-static {}, Lcom/ibm/icu/impl/LocaleIDs;->initLanguageTables()V

    .line 40
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_languages:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static initCountryTables()V
    .locals 35

    .line 377
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_countries:[Ljava/lang/String;

    if-nez v0, :cond_1

    const/16 v0, 0xf6

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "AD"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "AE"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "AF"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "AG"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "AI"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "AL"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "AM"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    const-string v2, "AN"

    const/4 v10, 0x7

    aput-object v2, v1, v10

    const-string v2, "AO"

    const/16 v11, 0x8

    aput-object v2, v1, v11

    const-string v2, "AQ"

    const/16 v12, 0x9

    aput-object v2, v1, v12

    const-string v2, "AR"

    const/16 v13, 0xa

    aput-object v2, v1, v13

    const-string v2, "AS"

    const/16 v14, 0xb

    aput-object v2, v1, v14

    const-string v2, "AT"

    const/16 v15, 0xc

    aput-object v2, v1, v15

    const-string v2, "AU"

    const/16 v16, 0xd

    aput-object v2, v1, v16

    const-string v2, "AW"

    const/16 v17, 0xe

    aput-object v2, v1, v17

    const-string v2, "AX"

    const/16 v18, 0xf

    aput-object v2, v1, v18

    const-string v2, "AZ"

    const/16 v19, 0x10

    aput-object v2, v1, v19

    const-string v2, "BA"

    const/16 v20, 0x11

    aput-object v2, v1, v20

    const-string v2, "BB"

    const/16 v21, 0x12

    aput-object v2, v1, v21

    const-string v2, "BD"

    const/16 v22, 0x13

    aput-object v2, v1, v22

    const-string v2, "BE"

    const/16 v23, 0x14

    aput-object v2, v1, v23

    const/16 v2, 0x15

    const-string v24, "BF"

    aput-object v24, v1, v2

    const/16 v2, 0x16

    const-string v24, "BG"

    aput-object v24, v1, v2

    const/16 v2, 0x17

    const-string v24, "BH"

    aput-object v24, v1, v2

    const/16 v2, 0x18

    const-string v24, "BI"

    aput-object v24, v1, v2

    const/16 v2, 0x19

    const-string v24, "BJ"

    aput-object v24, v1, v2

    const/16 v2, 0x1a

    const-string v24, "BL"

    aput-object v24, v1, v2

    const/16 v2, 0x1b

    const-string v24, "BM"

    aput-object v24, v1, v2

    const/16 v2, 0x1c

    const-string v24, "BN"

    aput-object v24, v1, v2

    const/16 v2, 0x1d

    const-string v24, "BO"

    aput-object v24, v1, v2

    const/16 v2, 0x1e

    const-string v24, "BR"

    aput-object v24, v1, v2

    const/16 v2, 0x1f

    const-string v24, "BS"

    aput-object v24, v1, v2

    const/16 v2, 0x20

    const-string v24, "BT"

    aput-object v24, v1, v2

    const/16 v2, 0x21

    const-string v24, "BV"

    aput-object v24, v1, v2

    const/16 v2, 0x22

    const-string v24, "BW"

    aput-object v24, v1, v2

    const/16 v2, 0x23

    const-string v24, "BY"

    aput-object v24, v1, v2

    const/16 v2, 0x24

    const-string v24, "BZ"

    aput-object v24, v1, v2

    const/16 v2, 0x25

    const-string v24, "CA"

    aput-object v24, v1, v2

    const/16 v2, 0x26

    const-string v24, "CC"

    aput-object v24, v1, v2

    const/16 v2, 0x27

    const-string v24, "CD"

    aput-object v24, v1, v2

    const/16 v2, 0x28

    const-string v24, "CF"

    aput-object v24, v1, v2

    const/16 v2, 0x29

    const-string v24, "CG"

    aput-object v24, v1, v2

    const/16 v2, 0x2a

    const-string v24, "CH"

    aput-object v24, v1, v2

    const/16 v2, 0x2b

    const-string v24, "CI"

    aput-object v24, v1, v2

    const/16 v2, 0x2c

    const-string v24, "CK"

    aput-object v24, v1, v2

    const/16 v2, 0x2d

    const-string v24, "CL"

    aput-object v24, v1, v2

    const/16 v2, 0x2e

    const-string v24, "CM"

    aput-object v24, v1, v2

    const/16 v2, 0x2f

    const-string v24, "CN"

    aput-object v24, v1, v2

    const/16 v2, 0x30

    const-string v24, "CO"

    aput-object v24, v1, v2

    const/16 v2, 0x31

    const-string v24, "CR"

    aput-object v24, v1, v2

    const/16 v2, 0x32

    const-string v24, "CU"

    aput-object v24, v1, v2

    const/16 v2, 0x33

    const-string v24, "CV"

    aput-object v24, v1, v2

    const/16 v2, 0x34

    const-string v24, "CX"

    aput-object v24, v1, v2

    const/16 v2, 0x35

    const-string v24, "CY"

    aput-object v24, v1, v2

    const/16 v2, 0x36

    const-string v24, "CZ"

    aput-object v24, v1, v2

    const/16 v2, 0x37

    const-string v24, "DE"

    aput-object v24, v1, v2

    const/16 v2, 0x38

    const-string v24, "DJ"

    aput-object v24, v1, v2

    const/16 v2, 0x39

    const-string v24, "DK"

    aput-object v24, v1, v2

    const/16 v2, 0x3a

    const-string v24, "DM"

    aput-object v24, v1, v2

    const/16 v2, 0x3b

    const-string v24, "DO"

    aput-object v24, v1, v2

    const/16 v2, 0x3c

    const-string v24, "DZ"

    aput-object v24, v1, v2

    const/16 v2, 0x3d

    const-string v24, "EC"

    aput-object v24, v1, v2

    const/16 v2, 0x3e

    const-string v24, "EE"

    aput-object v24, v1, v2

    const/16 v2, 0x3f

    const-string v24, "EG"

    aput-object v24, v1, v2

    const/16 v2, 0x40

    const-string v24, "EH"

    aput-object v24, v1, v2

    const/16 v2, 0x41

    const-string v24, "ER"

    aput-object v24, v1, v2

    const/16 v2, 0x42

    const-string v24, "ES"

    aput-object v24, v1, v2

    const/16 v2, 0x43

    const-string v24, "ET"

    aput-object v24, v1, v2

    const/16 v2, 0x44

    const-string v24, "FI"

    aput-object v24, v1, v2

    const/16 v2, 0x45

    const-string v24, "FJ"

    aput-object v24, v1, v2

    const/16 v2, 0x46

    const-string v24, "FK"

    aput-object v24, v1, v2

    const/16 v2, 0x47

    const-string v24, "FM"

    aput-object v24, v1, v2

    const/16 v2, 0x48

    const-string v24, "FO"

    aput-object v24, v1, v2

    const/16 v2, 0x49

    const-string v24, "FR"

    aput-object v24, v1, v2

    const/16 v2, 0x4a

    const-string v24, "GA"

    aput-object v24, v1, v2

    const/16 v2, 0x4b

    const-string v24, "GB"

    aput-object v24, v1, v2

    const/16 v2, 0x4c

    const-string v24, "GD"

    aput-object v24, v1, v2

    const/16 v2, 0x4d

    const-string v24, "GE"

    aput-object v24, v1, v2

    const/16 v2, 0x4e

    const-string v24, "GF"

    aput-object v24, v1, v2

    const/16 v2, 0x4f

    const-string v24, "GG"

    aput-object v24, v1, v2

    const/16 v2, 0x50

    const-string v24, "GH"

    aput-object v24, v1, v2

    const/16 v2, 0x51

    const-string v24, "GI"

    aput-object v24, v1, v2

    const/16 v2, 0x52

    const-string v24, "GL"

    aput-object v24, v1, v2

    const/16 v2, 0x53

    const-string v24, "GM"

    aput-object v24, v1, v2

    const/16 v2, 0x54

    const-string v24, "GN"

    aput-object v24, v1, v2

    const/16 v2, 0x55

    const-string v24, "GP"

    aput-object v24, v1, v2

    const/16 v2, 0x56

    const-string v24, "GQ"

    aput-object v24, v1, v2

    const/16 v2, 0x57

    const-string v24, "GR"

    aput-object v24, v1, v2

    const/16 v2, 0x58

    const-string v24, "GS"

    aput-object v24, v1, v2

    const/16 v2, 0x59

    const-string v24, "GT"

    aput-object v24, v1, v2

    const/16 v2, 0x5a

    const-string v24, "GU"

    aput-object v24, v1, v2

    const/16 v2, 0x5b

    const-string v24, "GW"

    aput-object v24, v1, v2

    const/16 v2, 0x5c

    const-string v24, "GY"

    aput-object v24, v1, v2

    const/16 v2, 0x5d

    const-string v24, "HK"

    aput-object v24, v1, v2

    const/16 v2, 0x5e

    const-string v24, "HM"

    aput-object v24, v1, v2

    const/16 v2, 0x5f

    const-string v24, "HN"

    aput-object v24, v1, v2

    const/16 v2, 0x60

    const-string v24, "HR"

    aput-object v24, v1, v2

    const/16 v2, 0x61

    const-string v24, "HT"

    aput-object v24, v1, v2

    const/16 v2, 0x62

    const-string v24, "HU"

    aput-object v24, v1, v2

    const/16 v2, 0x63

    const-string v24, "ID"

    aput-object v24, v1, v2

    const/16 v2, 0x64

    const-string v24, "IE"

    aput-object v24, v1, v2

    const/16 v2, 0x65

    const-string v24, "IL"

    aput-object v24, v1, v2

    const/16 v2, 0x66

    const-string v24, "IM"

    aput-object v24, v1, v2

    const/16 v2, 0x67

    const-string v24, "IN"

    aput-object v24, v1, v2

    const/16 v2, 0x68

    const-string v24, "IO"

    aput-object v24, v1, v2

    const/16 v2, 0x69

    const-string v24, "IQ"

    aput-object v24, v1, v2

    const/16 v2, 0x6a

    const-string v24, "IR"

    aput-object v24, v1, v2

    const/16 v2, 0x6b

    const-string v24, "IS"

    aput-object v24, v1, v2

    const/16 v2, 0x6c

    const-string v24, "IT"

    aput-object v24, v1, v2

    const/16 v2, 0x6d

    const-string v24, "JE"

    aput-object v24, v1, v2

    const/16 v2, 0x6e

    const-string v24, "JM"

    aput-object v24, v1, v2

    const/16 v2, 0x6f

    const-string v24, "JO"

    aput-object v24, v1, v2

    const/16 v2, 0x70

    const-string v24, "JP"

    aput-object v24, v1, v2

    const/16 v2, 0x71

    const-string v24, "KE"

    aput-object v24, v1, v2

    const/16 v2, 0x72

    const-string v24, "KG"

    aput-object v24, v1, v2

    const/16 v2, 0x73

    const-string v24, "KH"

    aput-object v24, v1, v2

    const/16 v2, 0x74

    const-string v24, "KI"

    aput-object v24, v1, v2

    const/16 v2, 0x75

    const-string v24, "KM"

    aput-object v24, v1, v2

    const/16 v2, 0x76

    const-string v24, "KN"

    aput-object v24, v1, v2

    const/16 v2, 0x77

    const-string v24, "KP"

    aput-object v24, v1, v2

    const/16 v2, 0x78

    const-string v24, "KR"

    aput-object v24, v1, v2

    const/16 v2, 0x79

    const-string v24, "KW"

    aput-object v24, v1, v2

    const/16 v2, 0x7a

    const-string v24, "KY"

    aput-object v24, v1, v2

    const/16 v2, 0x7b

    const-string v24, "KZ"

    aput-object v24, v1, v2

    const/16 v2, 0x7c

    const-string v24, "LA"

    aput-object v24, v1, v2

    const/16 v2, 0x7d

    const-string v24, "LB"

    aput-object v24, v1, v2

    const/16 v2, 0x7e

    const-string v24, "LC"

    aput-object v24, v1, v2

    const/16 v2, 0x7f

    const-string v24, "LI"

    aput-object v24, v1, v2

    const/16 v2, 0x80

    const-string v24, "LK"

    aput-object v24, v1, v2

    const/16 v2, 0x81

    const-string v24, "LR"

    aput-object v24, v1, v2

    const/16 v2, 0x82

    const-string v24, "LS"

    aput-object v24, v1, v2

    const/16 v2, 0x83

    const-string v24, "LT"

    aput-object v24, v1, v2

    const/16 v2, 0x84

    const-string v24, "LU"

    aput-object v24, v1, v2

    const/16 v2, 0x85

    const-string v24, "LV"

    aput-object v24, v1, v2

    const/16 v2, 0x86

    const-string v24, "LY"

    aput-object v24, v1, v2

    const/16 v2, 0x87

    const-string v24, "MA"

    aput-object v24, v1, v2

    const/16 v2, 0x88

    const-string v24, "MC"

    aput-object v24, v1, v2

    const/16 v2, 0x89

    const-string v24, "MD"

    aput-object v24, v1, v2

    const/16 v2, 0x8a

    const-string v24, "ME"

    aput-object v24, v1, v2

    const/16 v2, 0x8b

    const-string v24, "MF"

    aput-object v24, v1, v2

    const/16 v2, 0x8c

    const-string v24, "MG"

    aput-object v24, v1, v2

    const/16 v2, 0x8d

    const-string v24, "MH"

    aput-object v24, v1, v2

    const/16 v2, 0x8e

    const-string v24, "MK"

    aput-object v24, v1, v2

    const/16 v2, 0x8f

    const-string v24, "ML"

    aput-object v24, v1, v2

    const/16 v2, 0x90

    const-string v24, "MM"

    aput-object v24, v1, v2

    const/16 v2, 0x91

    const-string v24, "MN"

    aput-object v24, v1, v2

    const/16 v2, 0x92

    const-string v24, "MO"

    aput-object v24, v1, v2

    const/16 v2, 0x93

    const-string v24, "MP"

    aput-object v24, v1, v2

    const/16 v2, 0x94

    const-string v24, "MQ"

    aput-object v24, v1, v2

    const/16 v2, 0x95

    const-string v24, "MR"

    aput-object v24, v1, v2

    const/16 v2, 0x96

    const-string v24, "MS"

    aput-object v24, v1, v2

    const/16 v2, 0x97

    const-string v24, "MT"

    aput-object v24, v1, v2

    const/16 v2, 0x98

    const-string v24, "MU"

    aput-object v24, v1, v2

    const/16 v2, 0x99

    const-string v24, "MV"

    aput-object v24, v1, v2

    const/16 v2, 0x9a

    const-string v24, "MW"

    aput-object v24, v1, v2

    const/16 v2, 0x9b

    const-string v24, "MX"

    aput-object v24, v1, v2

    const/16 v2, 0x9c

    const-string v24, "MY"

    aput-object v24, v1, v2

    const/16 v2, 0x9d

    const-string v24, "MZ"

    aput-object v24, v1, v2

    const/16 v2, 0x9e

    const-string v24, "NA"

    aput-object v24, v1, v2

    const/16 v2, 0x9f

    const-string v24, "NC"

    aput-object v24, v1, v2

    const/16 v2, 0xa0

    const-string v24, "NE"

    aput-object v24, v1, v2

    const/16 v2, 0xa1

    const-string v24, "NF"

    aput-object v24, v1, v2

    const/16 v2, 0xa2

    const-string v24, "NG"

    aput-object v24, v1, v2

    const/16 v2, 0xa3

    const-string v24, "NI"

    aput-object v24, v1, v2

    const/16 v2, 0xa4

    const-string v24, "NL"

    aput-object v24, v1, v2

    const/16 v2, 0xa5

    const-string v24, "NO"

    aput-object v24, v1, v2

    const/16 v2, 0xa6

    const-string v24, "NP"

    aput-object v24, v1, v2

    const/16 v2, 0xa7

    const-string v24, "NR"

    aput-object v24, v1, v2

    const/16 v2, 0xa8

    const-string v24, "NU"

    aput-object v24, v1, v2

    const/16 v2, 0xa9

    const-string v24, "NZ"

    aput-object v24, v1, v2

    const/16 v2, 0xaa

    const-string v24, "OM"

    aput-object v24, v1, v2

    const/16 v2, 0xab

    const-string v24, "PA"

    aput-object v24, v1, v2

    const/16 v2, 0xac

    const-string v24, "PE"

    aput-object v24, v1, v2

    const/16 v2, 0xad

    const-string v24, "PF"

    aput-object v24, v1, v2

    const/16 v2, 0xae

    const-string v24, "PG"

    aput-object v24, v1, v2

    const/16 v2, 0xaf

    const-string v24, "PH"

    aput-object v24, v1, v2

    const/16 v2, 0xb0

    const-string v24, "PK"

    aput-object v24, v1, v2

    const/16 v2, 0xb1

    const-string v24, "PL"

    aput-object v24, v1, v2

    const/16 v2, 0xb2

    const-string v24, "PM"

    aput-object v24, v1, v2

    const/16 v2, 0xb3

    const-string v24, "PN"

    aput-object v24, v1, v2

    const/16 v2, 0xb4

    const-string v24, "PR"

    aput-object v24, v1, v2

    const/16 v2, 0xb5

    const-string v24, "PS"

    aput-object v24, v1, v2

    const/16 v2, 0xb6

    const-string v24, "PT"

    aput-object v24, v1, v2

    const/16 v2, 0xb7

    const-string v24, "PW"

    aput-object v24, v1, v2

    const/16 v2, 0xb8

    const-string v24, "PY"

    aput-object v24, v1, v2

    const/16 v2, 0xb9

    const-string v24, "QA"

    aput-object v24, v1, v2

    const/16 v2, 0xba

    const-string v24, "RE"

    aput-object v24, v1, v2

    const/16 v2, 0xbb

    const-string v24, "RO"

    aput-object v24, v1, v2

    const/16 v2, 0xbc

    const-string v24, "RS"

    aput-object v24, v1, v2

    const/16 v2, 0xbd

    const-string v24, "RU"

    aput-object v24, v1, v2

    const/16 v2, 0xbe

    const-string v24, "RW"

    aput-object v24, v1, v2

    const/16 v2, 0xbf

    const-string v24, "SA"

    aput-object v24, v1, v2

    const/16 v2, 0xc0

    const-string v24, "SB"

    aput-object v24, v1, v2

    const/16 v2, 0xc1

    const-string v24, "SC"

    aput-object v24, v1, v2

    const/16 v2, 0xc2

    const-string v24, "SD"

    aput-object v24, v1, v2

    const/16 v2, 0xc3

    const-string v24, "SE"

    aput-object v24, v1, v2

    const/16 v2, 0xc4

    const-string v24, "SG"

    aput-object v24, v1, v2

    const/16 v2, 0xc5

    const-string v24, "SH"

    aput-object v24, v1, v2

    const/16 v2, 0xc6

    const-string v24, "SI"

    aput-object v24, v1, v2

    const/16 v2, 0xc7

    const-string v24, "SJ"

    aput-object v24, v1, v2

    const/16 v2, 0xc8

    const-string v24, "SK"

    aput-object v24, v1, v2

    const/16 v2, 0xc9

    const-string v24, "SL"

    aput-object v24, v1, v2

    const/16 v2, 0xca

    const-string v24, "SM"

    aput-object v24, v1, v2

    const/16 v2, 0xcb

    const-string v24, "SN"

    aput-object v24, v1, v2

    const/16 v2, 0xcc

    const-string v24, "SO"

    aput-object v24, v1, v2

    const/16 v2, 0xcd

    const-string v24, "SR"

    aput-object v24, v1, v2

    const/16 v2, 0xce

    const-string v24, "ST"

    aput-object v24, v1, v2

    const/16 v2, 0xcf

    const-string v24, "SV"

    aput-object v24, v1, v2

    const/16 v2, 0xd0

    const-string v24, "SY"

    aput-object v24, v1, v2

    const/16 v2, 0xd1

    const-string v24, "SZ"

    aput-object v24, v1, v2

    const/16 v2, 0xd2

    const-string v24, "TC"

    aput-object v24, v1, v2

    const/16 v2, 0xd3

    const-string v24, "TD"

    aput-object v24, v1, v2

    const/16 v2, 0xd4

    const-string v24, "TF"

    aput-object v24, v1, v2

    const/16 v2, 0xd5

    const-string v24, "TG"

    aput-object v24, v1, v2

    const/16 v2, 0xd6

    const-string v24, "TH"

    aput-object v24, v1, v2

    const/16 v2, 0xd7

    const-string v24, "TJ"

    aput-object v24, v1, v2

    const/16 v2, 0xd8

    const-string v24, "TK"

    aput-object v24, v1, v2

    const/16 v2, 0xd9

    const-string v24, "TL"

    aput-object v24, v1, v2

    const/16 v2, 0xda

    const-string v24, "TM"

    aput-object v24, v1, v2

    const/16 v2, 0xdb

    const-string v24, "TN"

    aput-object v24, v1, v2

    const/16 v2, 0xdc

    const-string v24, "TO"

    aput-object v24, v1, v2

    const/16 v2, 0xdd

    const-string v24, "TR"

    aput-object v24, v1, v2

    const/16 v2, 0xde

    const-string v24, "TT"

    aput-object v24, v1, v2

    const/16 v2, 0xdf

    const-string v24, "TV"

    aput-object v24, v1, v2

    const/16 v2, 0xe0

    const-string v24, "TW"

    aput-object v24, v1, v2

    const/16 v2, 0xe1

    const-string v24, "TZ"

    aput-object v24, v1, v2

    const/16 v2, 0xe2

    const-string v24, "UA"

    aput-object v24, v1, v2

    const/16 v2, 0xe3

    const-string v24, "UG"

    aput-object v24, v1, v2

    const/16 v2, 0xe4

    const-string v24, "UM"

    aput-object v24, v1, v2

    const/16 v2, 0xe5

    const-string v24, "US"

    aput-object v24, v1, v2

    const/16 v2, 0xe6

    const-string v24, "UY"

    aput-object v24, v1, v2

    const/16 v2, 0xe7

    const-string v24, "UZ"

    aput-object v24, v1, v2

    const/16 v2, 0xe8

    const-string v24, "VA"

    aput-object v24, v1, v2

    const/16 v2, 0xe9

    const-string v24, "VC"

    aput-object v24, v1, v2

    const/16 v2, 0xea

    const-string v24, "VE"

    aput-object v24, v1, v2

    const/16 v2, 0xeb

    const-string v24, "VG"

    aput-object v24, v1, v2

    const/16 v2, 0xec

    const-string v24, "VI"

    aput-object v24, v1, v2

    const/16 v2, 0xed

    const-string v24, "VN"

    aput-object v24, v1, v2

    const/16 v2, 0xee

    const-string v24, "VU"

    aput-object v24, v1, v2

    const/16 v2, 0xef

    const-string v24, "WF"

    aput-object v24, v1, v2

    const/16 v2, 0xf0

    const-string v24, "WS"

    aput-object v24, v1, v2

    const/16 v2, 0xf1

    const-string v24, "YE"

    aput-object v24, v1, v2

    const/16 v2, 0xf2

    const-string v24, "YT"

    aput-object v24, v1, v2

    const/16 v2, 0xf3

    const-string v24, "ZA"

    aput-object v24, v1, v2

    const/16 v2, 0xf4

    const-string v24, "ZM"

    aput-object v24, v1, v2

    const/16 v2, 0xf5

    const-string v24, "ZW"

    aput-object v24, v1, v2

    const-string v25, "FX"

    const-string v26, "CS"

    const-string v27, "RO"

    const-string v28, "TP"

    const-string v29, "YU"

    const-string v30, "ZR"

    .line 422
    filled-new-array/range {v25 .. v30}, [Ljava/lang/String;

    move-result-object v2

    const-string v24, "BU"

    const-string v25, "CS"

    const-string v26, "DY"

    const-string v27, "FX"

    const-string v28, "HV"

    const-string v29, "NH"

    const-string v30, "RH"

    const-string v31, "TP"

    const-string v32, "YU"

    const-string v33, "ZR"

    .line 426
    filled-new-array/range {v24 .. v33}, [Ljava/lang/String;

    move-result-object v24

    const-string v25, "MM"

    const-string v26, "RS"

    const-string v27, "BJ"

    const-string v28, "FR"

    const-string v29, "BF"

    const-string v30, "VU"

    const-string v31, "ZW"

    const-string v32, "TL"

    const-string v33, "RS"

    const-string v34, "CD"

    .line 429
    filled-new-array/range {v25 .. v34}, [Ljava/lang/String;

    move-result-object v25

    new-array v0, v0, [Ljava/lang/String;

    const-string v26, "AND"

    aput-object v26, v0, v3

    const-string v3, "ARE"

    aput-object v3, v0, v4

    const-string v3, "AFG"

    aput-object v3, v0, v5

    const-string v3, "ATG"

    aput-object v3, v0, v6

    const-string v3, "AIA"

    aput-object v3, v0, v7

    const-string v3, "ALB"

    aput-object v3, v0, v8

    const-string v3, "ARM"

    aput-object v3, v0, v9

    const-string v3, "ANT"

    aput-object v3, v0, v10

    const-string v3, "AGO"

    aput-object v3, v0, v11

    const-string v3, "ATA"

    aput-object v3, v0, v12

    const-string v3, "ARG"

    aput-object v3, v0, v13

    const-string v3, "ASM"

    aput-object v3, v0, v14

    const-string v3, "AUT"

    aput-object v3, v0, v15

    const-string v3, "AUS"

    aput-object v3, v0, v16

    const-string v3, "ABW"

    aput-object v3, v0, v17

    const-string v3, "ALA"

    aput-object v3, v0, v18

    const-string v3, "AZE"

    aput-object v3, v0, v19

    const-string v3, "BIH"

    aput-object v3, v0, v20

    const-string v3, "BRB"

    aput-object v3, v0, v21

    const-string v3, "BGD"

    aput-object v3, v0, v22

    const-string v3, "BEL"

    aput-object v3, v0, v23

    const/16 v3, 0x15

    const-string v4, "BFA"

    aput-object v4, v0, v3

    const/16 v3, 0x16

    const-string v4, "BGR"

    aput-object v4, v0, v3

    const/16 v3, 0x17

    const-string v4, "BHR"

    aput-object v4, v0, v3

    const/16 v3, 0x18

    const-string v4, "BDI"

    aput-object v4, v0, v3

    const/16 v3, 0x19

    const-string v4, "BEN"

    aput-object v4, v0, v3

    const/16 v3, 0x1a

    const-string v4, "BLM"

    aput-object v4, v0, v3

    const/16 v3, 0x1b

    const-string v4, "BMU"

    aput-object v4, v0, v3

    const/16 v3, 0x1c

    const-string v4, "BRN"

    aput-object v4, v0, v3

    const/16 v3, 0x1d

    const-string v4, "BOL"

    aput-object v4, v0, v3

    const/16 v3, 0x1e

    const-string v4, "BRA"

    aput-object v4, v0, v3

    const/16 v3, 0x1f

    const-string v4, "BHS"

    aput-object v4, v0, v3

    const/16 v3, 0x20

    const-string v4, "BTN"

    aput-object v4, v0, v3

    const/16 v3, 0x21

    const-string v4, "BVT"

    aput-object v4, v0, v3

    const/16 v3, 0x22

    const-string v4, "BWA"

    aput-object v4, v0, v3

    const/16 v3, 0x23

    const-string v4, "BLR"

    aput-object v4, v0, v3

    const/16 v3, 0x24

    const-string v4, "BLZ"

    aput-object v4, v0, v3

    const/16 v3, 0x25

    const-string v4, "CAN"

    aput-object v4, v0, v3

    const/16 v3, 0x26

    const-string v4, "CCK"

    aput-object v4, v0, v3

    const/16 v3, 0x27

    const-string v4, "COD"

    aput-object v4, v0, v3

    const/16 v3, 0x28

    const-string v4, "CAF"

    aput-object v4, v0, v3

    const/16 v3, 0x29

    const-string v4, "COG"

    aput-object v4, v0, v3

    const/16 v3, 0x2a

    const-string v4, "CHE"

    aput-object v4, v0, v3

    const/16 v3, 0x2b

    const-string v4, "CIV"

    aput-object v4, v0, v3

    const/16 v3, 0x2c

    const-string v4, "COK"

    aput-object v4, v0, v3

    const/16 v3, 0x2d

    const-string v4, "CHL"

    aput-object v4, v0, v3

    const/16 v3, 0x2e

    const-string v4, "CMR"

    aput-object v4, v0, v3

    const/16 v3, 0x2f

    const-string v4, "CHN"

    aput-object v4, v0, v3

    const/16 v3, 0x30

    const-string v4, "COL"

    aput-object v4, v0, v3

    const/16 v3, 0x31

    const-string v4, "CRI"

    aput-object v4, v0, v3

    const/16 v3, 0x32

    const-string v4, "CUB"

    aput-object v4, v0, v3

    const/16 v3, 0x33

    const-string v4, "CPV"

    aput-object v4, v0, v3

    const/16 v3, 0x34

    const-string v4, "CXR"

    aput-object v4, v0, v3

    const/16 v3, 0x35

    const-string v4, "CYP"

    aput-object v4, v0, v3

    const/16 v3, 0x36

    const-string v4, "CZE"

    aput-object v4, v0, v3

    const/16 v3, 0x37

    const-string v4, "DEU"

    aput-object v4, v0, v3

    const/16 v3, 0x38

    const-string v4, "DJI"

    aput-object v4, v0, v3

    const/16 v3, 0x39

    const-string v4, "DNK"

    aput-object v4, v0, v3

    const/16 v3, 0x3a

    const-string v4, "DMA"

    aput-object v4, v0, v3

    const/16 v3, 0x3b

    const-string v4, "DOM"

    aput-object v4, v0, v3

    const/16 v3, 0x3c

    const-string v4, "DZA"

    aput-object v4, v0, v3

    const/16 v3, 0x3d

    const-string v4, "ECU"

    aput-object v4, v0, v3

    const/16 v3, 0x3e

    const-string v4, "EST"

    aput-object v4, v0, v3

    const/16 v3, 0x3f

    const-string v4, "EGY"

    aput-object v4, v0, v3

    const/16 v3, 0x40

    const-string v4, "ESH"

    aput-object v4, v0, v3

    const/16 v3, 0x41

    const-string v4, "ERI"

    aput-object v4, v0, v3

    const/16 v3, 0x42

    const-string v4, "ESP"

    aput-object v4, v0, v3

    const/16 v3, 0x43

    const-string v4, "ETH"

    aput-object v4, v0, v3

    const/16 v3, 0x44

    const-string v4, "FIN"

    aput-object v4, v0, v3

    const/16 v3, 0x45

    const-string v4, "FJI"

    aput-object v4, v0, v3

    const/16 v3, 0x46

    const-string v4, "FLK"

    aput-object v4, v0, v3

    const/16 v3, 0x47

    const-string v4, "FSM"

    aput-object v4, v0, v3

    const/16 v3, 0x48

    const-string v4, "FRO"

    aput-object v4, v0, v3

    const/16 v3, 0x49

    const-string v4, "FRA"

    aput-object v4, v0, v3

    const/16 v3, 0x4a

    const-string v4, "GAB"

    aput-object v4, v0, v3

    const/16 v3, 0x4b

    const-string v4, "GBR"

    aput-object v4, v0, v3

    const/16 v3, 0x4c

    const-string v4, "GRD"

    aput-object v4, v0, v3

    const/16 v3, 0x4d

    const-string v4, "GEO"

    aput-object v4, v0, v3

    const/16 v3, 0x4e

    const-string v4, "GUF"

    aput-object v4, v0, v3

    const/16 v3, 0x4f

    const-string v4, "GGY"

    aput-object v4, v0, v3

    const/16 v3, 0x50

    const-string v4, "GHA"

    aput-object v4, v0, v3

    const/16 v3, 0x51

    const-string v4, "GIB"

    aput-object v4, v0, v3

    const/16 v3, 0x52

    const-string v4, "GRL"

    aput-object v4, v0, v3

    const/16 v3, 0x53

    const-string v4, "GMB"

    aput-object v4, v0, v3

    const/16 v3, 0x54

    const-string v4, "GIN"

    aput-object v4, v0, v3

    const/16 v3, 0x55

    const-string v4, "GLP"

    aput-object v4, v0, v3

    const/16 v3, 0x56

    const-string v4, "GNQ"

    aput-object v4, v0, v3

    const/16 v3, 0x57

    const-string v4, "GRC"

    aput-object v4, v0, v3

    const/16 v3, 0x58

    const-string v4, "SGS"

    aput-object v4, v0, v3

    const/16 v3, 0x59

    const-string v4, "GTM"

    aput-object v4, v0, v3

    const/16 v3, 0x5a

    const-string v4, "GUM"

    aput-object v4, v0, v3

    const/16 v3, 0x5b

    const-string v4, "GNB"

    aput-object v4, v0, v3

    const/16 v3, 0x5c

    const-string v4, "GUY"

    aput-object v4, v0, v3

    const/16 v3, 0x5d

    const-string v4, "HKG"

    aput-object v4, v0, v3

    const/16 v3, 0x5e

    const-string v4, "HMD"

    aput-object v4, v0, v3

    const/16 v3, 0x5f

    const-string v4, "HND"

    aput-object v4, v0, v3

    const/16 v3, 0x60

    const-string v4, "HRV"

    aput-object v4, v0, v3

    const/16 v3, 0x61

    const-string v4, "HTI"

    aput-object v4, v0, v3

    const/16 v3, 0x62

    const-string v4, "HUN"

    aput-object v4, v0, v3

    const/16 v3, 0x63

    const-string v4, "IDN"

    aput-object v4, v0, v3

    const/16 v3, 0x64

    const-string v4, "IRL"

    aput-object v4, v0, v3

    const/16 v3, 0x65

    const-string v4, "ISR"

    aput-object v4, v0, v3

    const/16 v3, 0x66

    const-string v4, "IMN"

    aput-object v4, v0, v3

    const/16 v3, 0x67

    const-string v4, "IND"

    aput-object v4, v0, v3

    const/16 v3, 0x68

    const-string v4, "IOT"

    aput-object v4, v0, v3

    const/16 v3, 0x69

    const-string v4, "IRQ"

    aput-object v4, v0, v3

    const/16 v3, 0x6a

    const-string v4, "IRN"

    aput-object v4, v0, v3

    const/16 v3, 0x6b

    const-string v4, "ISL"

    aput-object v4, v0, v3

    const/16 v3, 0x6c

    const-string v4, "ITA"

    aput-object v4, v0, v3

    const/16 v3, 0x6d

    const-string v4, "JEY"

    aput-object v4, v0, v3

    const/16 v3, 0x6e

    const-string v4, "JAM"

    aput-object v4, v0, v3

    const/16 v3, 0x6f

    const-string v4, "JOR"

    aput-object v4, v0, v3

    const/16 v3, 0x70

    const-string v4, "JPN"

    aput-object v4, v0, v3

    const/16 v3, 0x71

    const-string v4, "KEN"

    aput-object v4, v0, v3

    const/16 v3, 0x72

    const-string v4, "KGZ"

    aput-object v4, v0, v3

    const/16 v3, 0x73

    const-string v4, "KHM"

    aput-object v4, v0, v3

    const/16 v3, 0x74

    const-string v4, "KIR"

    aput-object v4, v0, v3

    const/16 v3, 0x75

    const-string v4, "COM"

    aput-object v4, v0, v3

    const/16 v3, 0x76

    const-string v4, "KNA"

    aput-object v4, v0, v3

    const/16 v3, 0x77

    const-string v4, "PRK"

    aput-object v4, v0, v3

    const/16 v3, 0x78

    const-string v4, "KOR"

    aput-object v4, v0, v3

    const/16 v3, 0x79

    const-string v4, "KWT"

    aput-object v4, v0, v3

    const/16 v3, 0x7a

    const-string v4, "CYM"

    aput-object v4, v0, v3

    const/16 v3, 0x7b

    const-string v4, "KAZ"

    aput-object v4, v0, v3

    const/16 v3, 0x7c

    const-string v4, "LAO"

    aput-object v4, v0, v3

    const/16 v3, 0x7d

    const-string v4, "LBN"

    aput-object v4, v0, v3

    const/16 v3, 0x7e

    const-string v4, "LCA"

    aput-object v4, v0, v3

    const/16 v3, 0x7f

    const-string v4, "LIE"

    aput-object v4, v0, v3

    const/16 v3, 0x80

    const-string v4, "LKA"

    aput-object v4, v0, v3

    const/16 v3, 0x81

    const-string v4, "LBR"

    aput-object v4, v0, v3

    const/16 v3, 0x82

    const-string v4, "LSO"

    aput-object v4, v0, v3

    const/16 v3, 0x83

    const-string v4, "LTU"

    aput-object v4, v0, v3

    const/16 v3, 0x84

    const-string v4, "LUX"

    aput-object v4, v0, v3

    const/16 v3, 0x85

    const-string v4, "LVA"

    aput-object v4, v0, v3

    const/16 v3, 0x86

    const-string v4, "LBY"

    aput-object v4, v0, v3

    const/16 v3, 0x87

    const-string v4, "MAR"

    aput-object v4, v0, v3

    const/16 v3, 0x88

    const-string v4, "MCO"

    aput-object v4, v0, v3

    const/16 v3, 0x89

    const-string v4, "MDA"

    aput-object v4, v0, v3

    const/16 v3, 0x8a

    const-string v4, "MNE"

    aput-object v4, v0, v3

    const/16 v3, 0x8b

    const-string v4, "MAF"

    aput-object v4, v0, v3

    const/16 v3, 0x8c

    const-string v4, "MDG"

    aput-object v4, v0, v3

    const/16 v3, 0x8d

    const-string v4, "MHL"

    aput-object v4, v0, v3

    const/16 v3, 0x8e

    const-string v4, "MKD"

    aput-object v4, v0, v3

    const/16 v3, 0x8f

    const-string v4, "MLI"

    aput-object v4, v0, v3

    const/16 v3, 0x90

    const-string v4, "MMR"

    aput-object v4, v0, v3

    const/16 v3, 0x91

    const-string v4, "MNG"

    aput-object v4, v0, v3

    const/16 v3, 0x92

    const-string v4, "MAC"

    aput-object v4, v0, v3

    const/16 v3, 0x93

    const-string v4, "MNP"

    aput-object v4, v0, v3

    const/16 v3, 0x94

    const-string v4, "MTQ"

    aput-object v4, v0, v3

    const/16 v3, 0x95

    const-string v4, "MRT"

    aput-object v4, v0, v3

    const/16 v3, 0x96

    const-string v4, "MSR"

    aput-object v4, v0, v3

    const/16 v3, 0x97

    const-string v4, "MLT"

    aput-object v4, v0, v3

    const/16 v3, 0x98

    const-string v4, "MUS"

    aput-object v4, v0, v3

    const/16 v3, 0x99

    const-string v4, "MDV"

    aput-object v4, v0, v3

    const/16 v3, 0x9a

    const-string v4, "MWI"

    aput-object v4, v0, v3

    const/16 v3, 0x9b

    const-string v4, "MEX"

    aput-object v4, v0, v3

    const/16 v3, 0x9c

    const-string v4, "MYS"

    aput-object v4, v0, v3

    const/16 v3, 0x9d

    const-string v4, "MOZ"

    aput-object v4, v0, v3

    const/16 v3, 0x9e

    const-string v4, "NAM"

    aput-object v4, v0, v3

    const/16 v3, 0x9f

    const-string v4, "NCL"

    aput-object v4, v0, v3

    const/16 v3, 0xa0

    const-string v4, "NER"

    aput-object v4, v0, v3

    const/16 v3, 0xa1

    const-string v4, "NFK"

    aput-object v4, v0, v3

    const/16 v3, 0xa2

    const-string v4, "NGA"

    aput-object v4, v0, v3

    const/16 v3, 0xa3

    const-string v4, "NIC"

    aput-object v4, v0, v3

    const/16 v3, 0xa4

    const-string v4, "NLD"

    aput-object v4, v0, v3

    const/16 v3, 0xa5

    const-string v4, "NOR"

    aput-object v4, v0, v3

    const/16 v3, 0xa6

    const-string v4, "NPL"

    aput-object v4, v0, v3

    const/16 v3, 0xa7

    const-string v4, "NRU"

    aput-object v4, v0, v3

    const/16 v3, 0xa8

    const-string v4, "NIU"

    aput-object v4, v0, v3

    const/16 v3, 0xa9

    const-string v4, "NZL"

    aput-object v4, v0, v3

    const/16 v3, 0xaa

    const-string v4, "OMN"

    aput-object v4, v0, v3

    const/16 v3, 0xab

    const-string v4, "PAN"

    aput-object v4, v0, v3

    const/16 v3, 0xac

    const-string v4, "PER"

    aput-object v4, v0, v3

    const/16 v3, 0xad

    const-string v4, "PYF"

    aput-object v4, v0, v3

    const/16 v3, 0xae

    const-string v4, "PNG"

    aput-object v4, v0, v3

    const/16 v3, 0xaf

    const-string v4, "PHL"

    aput-object v4, v0, v3

    const/16 v3, 0xb0

    const-string v4, "PAK"

    aput-object v4, v0, v3

    const/16 v3, 0xb1

    const-string v4, "POL"

    aput-object v4, v0, v3

    const/16 v3, 0xb2

    const-string v4, "SPM"

    aput-object v4, v0, v3

    const/16 v3, 0xb3

    const-string v4, "PCN"

    aput-object v4, v0, v3

    const/16 v3, 0xb4

    const-string v4, "PRI"

    aput-object v4, v0, v3

    const/16 v3, 0xb5

    const-string v4, "PSE"

    aput-object v4, v0, v3

    const/16 v3, 0xb6

    const-string v4, "PRT"

    aput-object v4, v0, v3

    const/16 v3, 0xb7

    const-string v4, "PLW"

    aput-object v4, v0, v3

    const/16 v3, 0xb8

    const-string v4, "PRY"

    aput-object v4, v0, v3

    const/16 v3, 0xb9

    const-string v4, "QAT"

    aput-object v4, v0, v3

    const/16 v3, 0xba

    const-string v4, "REU"

    aput-object v4, v0, v3

    const/16 v3, 0xbb

    const-string v4, "ROU"

    aput-object v4, v0, v3

    const/16 v3, 0xbc

    const-string v4, "SRB"

    aput-object v4, v0, v3

    const/16 v3, 0xbd

    const-string v4, "RUS"

    aput-object v4, v0, v3

    const/16 v3, 0xbe

    const-string v4, "RWA"

    aput-object v4, v0, v3

    const/16 v3, 0xbf

    const-string v4, "SAU"

    aput-object v4, v0, v3

    const/16 v3, 0xc0

    const-string v4, "SLB"

    aput-object v4, v0, v3

    const/16 v3, 0xc1

    const-string v4, "SYC"

    aput-object v4, v0, v3

    const/16 v3, 0xc2

    const-string v4, "SDN"

    aput-object v4, v0, v3

    const/16 v3, 0xc3

    const-string v4, "SWE"

    aput-object v4, v0, v3

    const/16 v3, 0xc4

    const-string v4, "SGP"

    aput-object v4, v0, v3

    const/16 v3, 0xc5

    const-string v4, "SHN"

    aput-object v4, v0, v3

    const/16 v3, 0xc6

    const-string v4, "SVN"

    aput-object v4, v0, v3

    const/16 v3, 0xc7

    const-string v4, "SJM"

    aput-object v4, v0, v3

    const/16 v3, 0xc8

    const-string v4, "SVK"

    aput-object v4, v0, v3

    const/16 v3, 0xc9

    const-string v4, "SLE"

    aput-object v4, v0, v3

    const/16 v3, 0xca

    const-string v4, "SMR"

    aput-object v4, v0, v3

    const/16 v3, 0xcb

    const-string v4, "SEN"

    aput-object v4, v0, v3

    const/16 v3, 0xcc

    const-string v4, "SOM"

    aput-object v4, v0, v3

    const/16 v3, 0xcd

    const-string v4, "SUR"

    aput-object v4, v0, v3

    const/16 v3, 0xce

    const-string v4, "STP"

    aput-object v4, v0, v3

    const/16 v3, 0xcf

    const-string v4, "SLV"

    aput-object v4, v0, v3

    const/16 v3, 0xd0

    const-string v4, "SYR"

    aput-object v4, v0, v3

    const/16 v3, 0xd1

    const-string v4, "SWZ"

    aput-object v4, v0, v3

    const/16 v3, 0xd2

    const-string v4, "TCA"

    aput-object v4, v0, v3

    const/16 v3, 0xd3

    const-string v4, "TCD"

    aput-object v4, v0, v3

    const/16 v3, 0xd4

    const-string v4, "ATF"

    aput-object v4, v0, v3

    const/16 v3, 0xd5

    const-string v4, "TGO"

    aput-object v4, v0, v3

    const/16 v3, 0xd6

    const-string v4, "THA"

    aput-object v4, v0, v3

    const/16 v3, 0xd7

    const-string v4, "TJK"

    aput-object v4, v0, v3

    const/16 v3, 0xd8

    const-string v4, "TKL"

    aput-object v4, v0, v3

    const/16 v3, 0xd9

    const-string v4, "TLS"

    aput-object v4, v0, v3

    const/16 v3, 0xda

    const-string v4, "TKM"

    aput-object v4, v0, v3

    const/16 v3, 0xdb

    const-string v4, "TUN"

    aput-object v4, v0, v3

    const/16 v3, 0xdc

    const-string v4, "TON"

    aput-object v4, v0, v3

    const/16 v3, 0xdd

    const-string v4, "TUR"

    aput-object v4, v0, v3

    const/16 v3, 0xde

    const-string v4, "TTO"

    aput-object v4, v0, v3

    const/16 v3, 0xdf

    const-string v4, "TUV"

    aput-object v4, v0, v3

    const/16 v3, 0xe0

    const-string v4, "TWN"

    aput-object v4, v0, v3

    const/16 v3, 0xe1

    const-string v4, "TZA"

    aput-object v4, v0, v3

    const/16 v3, 0xe2

    const-string v4, "UKR"

    aput-object v4, v0, v3

    const/16 v3, 0xe3

    const-string v4, "UGA"

    aput-object v4, v0, v3

    const/16 v3, 0xe4

    const-string v4, "UMI"

    aput-object v4, v0, v3

    const/16 v3, 0xe5

    const-string v4, "USA"

    aput-object v4, v0, v3

    const/16 v3, 0xe6

    const-string v4, "URY"

    aput-object v4, v0, v3

    const/16 v3, 0xe7

    const-string v4, "UZB"

    aput-object v4, v0, v3

    const/16 v3, 0xe8

    const-string v4, "VAT"

    aput-object v4, v0, v3

    const/16 v3, 0xe9

    const-string v4, "VCT"

    aput-object v4, v0, v3

    const/16 v3, 0xea

    const-string v4, "VEN"

    aput-object v4, v0, v3

    const/16 v3, 0xeb

    const-string v4, "VGB"

    aput-object v4, v0, v3

    const/16 v3, 0xec

    const-string v4, "VIR"

    aput-object v4, v0, v3

    const/16 v3, 0xed

    const-string v4, "VNM"

    aput-object v4, v0, v3

    const/16 v3, 0xee

    const-string v4, "VUT"

    aput-object v4, v0, v3

    const/16 v3, 0xef

    const-string v4, "WLF"

    aput-object v4, v0, v3

    const/16 v3, 0xf0

    const-string v4, "WSM"

    aput-object v4, v0, v3

    const/16 v3, 0xf1

    const-string v4, "YEM"

    aput-object v4, v0, v3

    const/16 v3, 0xf2

    const-string v4, "MYT"

    aput-object v4, v0, v3

    const/16 v3, 0xf3

    const-string v4, "ZAF"

    aput-object v4, v0, v3

    const/16 v3, 0xf4

    const-string v4, "ZMB"

    aput-object v4, v0, v3

    const/16 v3, 0xf5

    const-string v4, "ZWE"

    aput-object v4, v0, v3

    const-string v5, "FXX"

    const-string v6, "SCG"

    const-string v7, "ROM"

    const-string v8, "TMP"

    const-string v9, "YUG"

    const-string v10, "ZAR"

    .line 499
    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v3

    .line 504
    const-class v4, Lcom/ibm/icu/util/ULocale;

    monitor-enter v4

    .line 505
    :try_start_0
    sget-object v5, Lcom/ibm/icu/impl/LocaleIDs;->_countries:[Ljava/lang/String;

    if-nez v5, :cond_0

    .line 506
    sput-object v1, Lcom/ibm/icu/impl/LocaleIDs;->_countries:[Ljava/lang/String;

    .line 507
    sput-object v24, Lcom/ibm/icu/impl/LocaleIDs;->_deprecatedCountries:[Ljava/lang/String;

    .line 508
    sput-object v25, Lcom/ibm/icu/impl/LocaleIDs;->_replacementCountries:[Ljava/lang/String;

    .line 509
    sput-object v2, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteCountries:[Ljava/lang/String;

    .line 510
    sput-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_countries3:[Ljava/lang/String;

    .line 511
    sput-object v3, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteCountries3:[Ljava/lang/String;

    .line 513
    :cond_0
    monitor-exit v4

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private static initLanguageTables()V
    .locals 31

    .line 159
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_languages:[Ljava/lang/String;

    if-nez v0, :cond_1

    const/16 v0, 0x1d5

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "aa"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "ab"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "ace"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "ach"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "ada"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "ady"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "ae"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    const-string v2, "af"

    const/4 v10, 0x7

    aput-object v2, v1, v10

    const-string v2, "afa"

    const/16 v11, 0x8

    aput-object v2, v1, v11

    const-string v2, "afh"

    const/16 v12, 0x9

    aput-object v2, v1, v12

    const-string v2, "ak"

    const/16 v13, 0xa

    aput-object v2, v1, v13

    const-string v2, "akk"

    const/16 v14, 0xb

    aput-object v2, v1, v14

    const-string v2, "ale"

    const/16 v15, 0xc

    aput-object v2, v1, v15

    const-string v2, "alg"

    const/16 v16, 0xd

    aput-object v2, v1, v16

    const-string v2, "am"

    const/16 v17, 0xe

    aput-object v2, v1, v17

    const-string v2, "an"

    const/16 v18, 0xf

    aput-object v2, v1, v18

    const-string v2, "ang"

    const/16 v19, 0x10

    aput-object v2, v1, v19

    const-string v2, "apa"

    const/16 v20, 0x11

    aput-object v2, v1, v20

    const-string v2, "ar"

    const/16 v21, 0x12

    aput-object v2, v1, v21

    const-string v2, "arc"

    const/16 v22, 0x13

    aput-object v2, v1, v22

    const-string v2, "arn"

    const/16 v23, 0x14

    aput-object v2, v1, v23

    const/16 v2, 0x15

    const-string v24, "arp"

    aput-object v24, v1, v2

    const/16 v2, 0x16

    const-string v24, "art"

    aput-object v24, v1, v2

    const/16 v2, 0x17

    const-string v24, "arw"

    aput-object v24, v1, v2

    const/16 v2, 0x18

    const-string v24, "as"

    aput-object v24, v1, v2

    const/16 v2, 0x19

    const-string v24, "ast"

    aput-object v24, v1, v2

    const/16 v2, 0x1a

    const-string v24, "ath"

    aput-object v24, v1, v2

    const/16 v2, 0x1b

    const-string v24, "aus"

    aput-object v24, v1, v2

    const/16 v2, 0x1c

    const-string v24, "av"

    aput-object v24, v1, v2

    const/16 v2, 0x1d

    const-string v24, "awa"

    aput-object v24, v1, v2

    const/16 v2, 0x1e

    const-string v24, "ay"

    aput-object v24, v1, v2

    const/16 v2, 0x1f

    const-string v24, "az"

    aput-object v24, v1, v2

    const/16 v2, 0x20

    const-string v24, "ba"

    aput-object v24, v1, v2

    const/16 v2, 0x21

    const-string v24, "bad"

    aput-object v24, v1, v2

    const/16 v2, 0x22

    const-string v24, "bai"

    aput-object v24, v1, v2

    const/16 v2, 0x23

    const-string v24, "bal"

    aput-object v24, v1, v2

    const/16 v2, 0x24

    const-string v24, "ban"

    aput-object v24, v1, v2

    const/16 v2, 0x25

    const-string v24, "bas"

    aput-object v24, v1, v2

    const/16 v2, 0x26

    const-string v24, "bat"

    aput-object v24, v1, v2

    const/16 v2, 0x27

    const-string v24, "be"

    aput-object v24, v1, v2

    const/16 v2, 0x28

    const-string v24, "bej"

    aput-object v24, v1, v2

    const/16 v2, 0x29

    const-string v24, "bem"

    aput-object v24, v1, v2

    const/16 v2, 0x2a

    const-string v24, "ber"

    aput-object v24, v1, v2

    const/16 v2, 0x2b

    const-string v24, "bg"

    aput-object v24, v1, v2

    const/16 v2, 0x2c

    const-string v24, "bh"

    aput-object v24, v1, v2

    const/16 v2, 0x2d

    const-string v24, "bho"

    aput-object v24, v1, v2

    const/16 v2, 0x2e

    const-string v24, "bi"

    aput-object v24, v1, v2

    const/16 v2, 0x2f

    const-string v24, "bik"

    aput-object v24, v1, v2

    const/16 v2, 0x30

    const-string v24, "bin"

    aput-object v24, v1, v2

    const/16 v2, 0x31

    const-string v24, "bla"

    aput-object v24, v1, v2

    const/16 v2, 0x32

    const-string v24, "bm"

    aput-object v24, v1, v2

    const/16 v2, 0x33

    const-string v24, "bn"

    aput-object v24, v1, v2

    const/16 v2, 0x34

    const-string v24, "bnt"

    aput-object v24, v1, v2

    const/16 v2, 0x35

    const-string v24, "bo"

    aput-object v24, v1, v2

    const/16 v2, 0x36

    const-string v24, "br"

    aput-object v24, v1, v2

    const/16 v2, 0x37

    const-string v24, "bra"

    aput-object v24, v1, v2

    const/16 v2, 0x38

    const-string v24, "bs"

    aput-object v24, v1, v2

    const/16 v2, 0x39

    const-string v24, "btk"

    aput-object v24, v1, v2

    const/16 v2, 0x3a

    const-string v24, "bua"

    aput-object v24, v1, v2

    const/16 v2, 0x3b

    const-string v24, "bug"

    aput-object v24, v1, v2

    const/16 v2, 0x3c

    const-string v24, "byn"

    aput-object v24, v1, v2

    const/16 v2, 0x3d

    const-string v24, "ca"

    aput-object v24, v1, v2

    const/16 v2, 0x3e

    const-string v24, "cad"

    aput-object v24, v1, v2

    const/16 v2, 0x3f

    const-string v24, "cai"

    aput-object v24, v1, v2

    const/16 v2, 0x40

    const-string v24, "car"

    aput-object v24, v1, v2

    const/16 v2, 0x41

    const-string v24, "cau"

    aput-object v24, v1, v2

    const/16 v2, 0x42

    const-string v24, "ce"

    aput-object v24, v1, v2

    const/16 v2, 0x43

    const-string v24, "ceb"

    aput-object v24, v1, v2

    const/16 v2, 0x44

    const-string v24, "cel"

    aput-object v24, v1, v2

    const/16 v2, 0x45

    const-string v24, "ch"

    aput-object v24, v1, v2

    const/16 v2, 0x46

    const-string v24, "chb"

    aput-object v24, v1, v2

    const/16 v2, 0x47

    const-string v24, "chg"

    aput-object v24, v1, v2

    const/16 v2, 0x48

    const-string v24, "chk"

    aput-object v24, v1, v2

    const/16 v2, 0x49

    const-string v24, "chm"

    aput-object v24, v1, v2

    const/16 v2, 0x4a

    const-string v24, "chn"

    aput-object v24, v1, v2

    const/16 v2, 0x4b

    const-string v24, "cho"

    aput-object v24, v1, v2

    const/16 v2, 0x4c

    const-string v24, "chp"

    aput-object v24, v1, v2

    const/16 v2, 0x4d

    const-string v24, "chr"

    aput-object v24, v1, v2

    const/16 v2, 0x4e

    const-string v24, "chy"

    aput-object v24, v1, v2

    const/16 v2, 0x4f

    const-string v24, "cmc"

    aput-object v24, v1, v2

    const/16 v2, 0x50

    const-string v24, "co"

    aput-object v24, v1, v2

    const/16 v2, 0x51

    const-string v24, "cop"

    aput-object v24, v1, v2

    const/16 v2, 0x52

    const-string v24, "cpe"

    aput-object v24, v1, v2

    const/16 v2, 0x53

    const-string v24, "cpf"

    aput-object v24, v1, v2

    const/16 v2, 0x54

    const-string v24, "cpp"

    aput-object v24, v1, v2

    const/16 v2, 0x55

    const-string v24, "cr"

    aput-object v24, v1, v2

    const/16 v2, 0x56

    const-string v24, "crh"

    aput-object v24, v1, v2

    const/16 v2, 0x57

    const-string v24, "crp"

    aput-object v24, v1, v2

    const/16 v2, 0x58

    const-string v24, "cs"

    aput-object v24, v1, v2

    const/16 v2, 0x59

    const-string v24, "csb"

    aput-object v24, v1, v2

    const/16 v2, 0x5a

    const-string v24, "cu"

    aput-object v24, v1, v2

    const/16 v2, 0x5b

    const-string v24, "cus"

    aput-object v24, v1, v2

    const/16 v2, 0x5c

    const-string v24, "cv"

    aput-object v24, v1, v2

    const/16 v2, 0x5d

    const-string v24, "cy"

    aput-object v24, v1, v2

    const/16 v2, 0x5e

    const-string v24, "da"

    aput-object v24, v1, v2

    const/16 v2, 0x5f

    const-string v24, "dak"

    aput-object v24, v1, v2

    const/16 v2, 0x60

    const-string v24, "dar"

    aput-object v24, v1, v2

    const/16 v2, 0x61

    const-string v24, "day"

    aput-object v24, v1, v2

    const/16 v2, 0x62

    const-string v24, "de"

    aput-object v24, v1, v2

    const/16 v2, 0x63

    const-string v24, "del"

    aput-object v24, v1, v2

    const/16 v2, 0x64

    const-string v24, "den"

    aput-object v24, v1, v2

    const/16 v2, 0x65

    const-string v24, "dgr"

    aput-object v24, v1, v2

    const/16 v2, 0x66

    const-string v24, "din"

    aput-object v24, v1, v2

    const/16 v2, 0x67

    const-string v24, "doi"

    aput-object v24, v1, v2

    const/16 v2, 0x68

    const-string v24, "dra"

    aput-object v24, v1, v2

    const/16 v2, 0x69

    const-string v24, "dsb"

    aput-object v24, v1, v2

    const/16 v2, 0x6a

    const-string v24, "dua"

    aput-object v24, v1, v2

    const/16 v2, 0x6b

    const-string v24, "dum"

    aput-object v24, v1, v2

    const/16 v2, 0x6c

    const-string v24, "dv"

    aput-object v24, v1, v2

    const/16 v2, 0x6d

    const-string v24, "dyu"

    aput-object v24, v1, v2

    const/16 v2, 0x6e

    const-string v24, "dz"

    aput-object v24, v1, v2

    const/16 v2, 0x6f

    const-string v24, "ee"

    aput-object v24, v1, v2

    const/16 v2, 0x70

    const-string v24, "efi"

    aput-object v24, v1, v2

    const/16 v2, 0x71

    const-string v24, "egy"

    aput-object v24, v1, v2

    const/16 v2, 0x72

    const-string v24, "eka"

    aput-object v24, v1, v2

    const/16 v2, 0x73

    const-string v24, "el"

    aput-object v24, v1, v2

    const/16 v2, 0x74

    const-string v24, "elx"

    aput-object v24, v1, v2

    const/16 v2, 0x75

    const-string v24, "en"

    aput-object v24, v1, v2

    const/16 v2, 0x76

    const-string v24, "enm"

    aput-object v24, v1, v2

    const/16 v2, 0x77

    const-string v24, "eo"

    aput-object v24, v1, v2

    const/16 v2, 0x78

    const-string v24, "es"

    aput-object v24, v1, v2

    const/16 v2, 0x79

    const-string v24, "et"

    aput-object v24, v1, v2

    const/16 v2, 0x7a

    const-string v24, "eu"

    aput-object v24, v1, v2

    const/16 v2, 0x7b

    const-string v24, "ewo"

    aput-object v24, v1, v2

    const/16 v2, 0x7c

    const-string v24, "fa"

    aput-object v24, v1, v2

    const/16 v2, 0x7d

    const-string v24, "fan"

    aput-object v24, v1, v2

    const/16 v2, 0x7e

    const-string v24, "fat"

    aput-object v24, v1, v2

    const/16 v2, 0x7f

    const-string v24, "ff"

    aput-object v24, v1, v2

    const/16 v2, 0x80

    const-string v24, "fi"

    aput-object v24, v1, v2

    const/16 v2, 0x81

    const-string v24, "fiu"

    aput-object v24, v1, v2

    const/16 v2, 0x82

    const-string v24, "fj"

    aput-object v24, v1, v2

    const/16 v2, 0x83

    const-string v24, "fo"

    aput-object v24, v1, v2

    const/16 v2, 0x84

    const-string v24, "fon"

    aput-object v24, v1, v2

    const/16 v2, 0x85

    const-string v24, "fr"

    aput-object v24, v1, v2

    const/16 v2, 0x86

    const-string v24, "frm"

    aput-object v24, v1, v2

    const/16 v2, 0x87

    const-string v24, "fro"

    aput-object v24, v1, v2

    const/16 v2, 0x88

    const-string v24, "fur"

    aput-object v24, v1, v2

    const/16 v2, 0x89

    const-string v24, "fy"

    aput-object v24, v1, v2

    const/16 v2, 0x8a

    const-string v24, "ga"

    aput-object v24, v1, v2

    const/16 v2, 0x8b

    const-string v24, "gaa"

    aput-object v24, v1, v2

    const/16 v2, 0x8c

    const-string v24, "gay"

    aput-object v24, v1, v2

    const/16 v2, 0x8d

    const-string v24, "gba"

    aput-object v24, v1, v2

    const/16 v2, 0x8e

    const-string v24, "gd"

    aput-object v24, v1, v2

    const/16 v2, 0x8f

    const-string v24, "gem"

    aput-object v24, v1, v2

    const/16 v2, 0x90

    const-string v24, "gez"

    aput-object v24, v1, v2

    const/16 v2, 0x91

    const-string v24, "gil"

    aput-object v24, v1, v2

    const/16 v2, 0x92

    const-string v24, "gl"

    aput-object v24, v1, v2

    const/16 v2, 0x93

    const-string v24, "gmh"

    aput-object v24, v1, v2

    const/16 v2, 0x94

    const-string v24, "gn"

    aput-object v24, v1, v2

    const/16 v2, 0x95

    const-string v24, "goh"

    aput-object v24, v1, v2

    const/16 v2, 0x96

    const-string v24, "gon"

    aput-object v24, v1, v2

    const/16 v2, 0x97

    const-string v24, "gor"

    aput-object v24, v1, v2

    const/16 v2, 0x98

    const-string v24, "got"

    aput-object v24, v1, v2

    const/16 v2, 0x99

    const-string v24, "grb"

    aput-object v24, v1, v2

    const/16 v2, 0x9a

    const-string v24, "grc"

    aput-object v24, v1, v2

    const/16 v2, 0x9b

    const-string v24, "gu"

    aput-object v24, v1, v2

    const/16 v2, 0x9c

    const-string v24, "gv"

    aput-object v24, v1, v2

    const/16 v2, 0x9d

    const-string v24, "gwi"

    aput-object v24, v1, v2

    const/16 v2, 0x9e

    const-string v24, "ha"

    aput-object v24, v1, v2

    const/16 v2, 0x9f

    const-string v24, "hai"

    aput-object v24, v1, v2

    const/16 v2, 0xa0

    const-string v24, "haw"

    aput-object v24, v1, v2

    const/16 v2, 0xa1

    const-string v24, "he"

    aput-object v24, v1, v2

    const/16 v2, 0xa2

    const-string v24, "hi"

    aput-object v24, v1, v2

    const/16 v2, 0xa3

    const-string v24, "hil"

    aput-object v24, v1, v2

    const/16 v2, 0xa4

    const-string v24, "him"

    aput-object v24, v1, v2

    const/16 v2, 0xa5

    const-string v24, "hit"

    aput-object v24, v1, v2

    const/16 v2, 0xa6

    const-string v24, "hmn"

    aput-object v24, v1, v2

    const/16 v2, 0xa7

    const-string v24, "ho"

    aput-object v24, v1, v2

    const/16 v2, 0xa8

    const-string v24, "hr"

    aput-object v24, v1, v2

    const/16 v2, 0xa9

    const-string v24, "hsb"

    aput-object v24, v1, v2

    const/16 v2, 0xaa

    const-string v24, "ht"

    aput-object v24, v1, v2

    const/16 v2, 0xab

    const-string v24, "hu"

    aput-object v24, v1, v2

    const/16 v2, 0xac

    const-string v24, "hup"

    aput-object v24, v1, v2

    const/16 v2, 0xad

    const-string v24, "hy"

    aput-object v24, v1, v2

    const/16 v2, 0xae

    const-string v24, "hz"

    aput-object v24, v1, v2

    const/16 v2, 0xaf

    const-string v24, "ia"

    aput-object v24, v1, v2

    const/16 v2, 0xb0

    const-string v24, "iba"

    aput-object v24, v1, v2

    const/16 v2, 0xb1

    const-string v24, "id"

    aput-object v24, v1, v2

    const/16 v2, 0xb2

    const-string v24, "ie"

    aput-object v24, v1, v2

    const/16 v2, 0xb3

    const-string v24, "ig"

    aput-object v24, v1, v2

    const/16 v2, 0xb4

    const-string v24, "ii"

    aput-object v24, v1, v2

    const/16 v2, 0xb5

    const-string v24, "ijo"

    aput-object v24, v1, v2

    const/16 v2, 0xb6

    const-string v24, "ik"

    aput-object v24, v1, v2

    const/16 v2, 0xb7

    const-string v24, "ilo"

    aput-object v24, v1, v2

    const/16 v2, 0xb8

    const-string v24, "inc"

    aput-object v24, v1, v2

    const/16 v2, 0xb9

    const-string v24, "ine"

    aput-object v24, v1, v2

    const/16 v2, 0xba

    const-string v24, "inh"

    aput-object v24, v1, v2

    const/16 v2, 0xbb

    const-string v24, "io"

    aput-object v24, v1, v2

    const/16 v2, 0xbc

    const-string v24, "ira"

    aput-object v24, v1, v2

    const/16 v2, 0xbd

    const-string v24, "iro"

    aput-object v24, v1, v2

    const/16 v2, 0xbe

    const-string v24, "is"

    aput-object v24, v1, v2

    const/16 v2, 0xbf

    const-string v24, "it"

    aput-object v24, v1, v2

    const/16 v2, 0xc0

    const-string v24, "iu"

    aput-object v24, v1, v2

    const/16 v2, 0xc1

    const-string v24, "ja"

    aput-object v24, v1, v2

    const/16 v2, 0xc2

    const-string v24, "jbo"

    aput-object v24, v1, v2

    const/16 v2, 0xc3

    const-string v24, "jpr"

    aput-object v24, v1, v2

    const/16 v2, 0xc4

    const-string v24, "jrb"

    aput-object v24, v1, v2

    const/16 v2, 0xc5

    const-string v24, "jv"

    aput-object v24, v1, v2

    const/16 v2, 0xc6

    const-string v24, "ka"

    aput-object v24, v1, v2

    const/16 v2, 0xc7

    const-string v24, "kaa"

    aput-object v24, v1, v2

    const/16 v2, 0xc8

    const-string v24, "kab"

    aput-object v24, v1, v2

    const/16 v2, 0xc9

    const-string v24, "kac"

    aput-object v24, v1, v2

    const/16 v2, 0xca

    const-string v24, "kam"

    aput-object v24, v1, v2

    const/16 v2, 0xcb

    const-string v24, "kar"

    aput-object v24, v1, v2

    const/16 v2, 0xcc

    const-string v24, "kaw"

    aput-object v24, v1, v2

    const/16 v2, 0xcd

    const-string v24, "kbd"

    aput-object v24, v1, v2

    const/16 v2, 0xce

    const-string v24, "kg"

    aput-object v24, v1, v2

    const/16 v2, 0xcf

    const-string v24, "kha"

    aput-object v24, v1, v2

    const/16 v2, 0xd0

    const-string v24, "khi"

    aput-object v24, v1, v2

    const/16 v2, 0xd1

    const-string v24, "kho"

    aput-object v24, v1, v2

    const/16 v2, 0xd2

    const-string v24, "ki"

    aput-object v24, v1, v2

    const/16 v2, 0xd3

    const-string v24, "kj"

    aput-object v24, v1, v2

    const/16 v2, 0xd4

    const-string v24, "kk"

    aput-object v24, v1, v2

    const/16 v2, 0xd5

    const-string v24, "kl"

    aput-object v24, v1, v2

    const/16 v2, 0xd6

    const-string v24, "km"

    aput-object v24, v1, v2

    const/16 v2, 0xd7

    const-string v24, "kmb"

    aput-object v24, v1, v2

    const/16 v2, 0xd8

    const-string v24, "kn"

    aput-object v24, v1, v2

    const/16 v2, 0xd9

    const-string v24, "ko"

    aput-object v24, v1, v2

    const/16 v2, 0xda

    const-string v24, "kok"

    aput-object v24, v1, v2

    const/16 v2, 0xdb

    const-string v24, "kos"

    aput-object v24, v1, v2

    const/16 v2, 0xdc

    const-string v24, "kpe"

    aput-object v24, v1, v2

    const/16 v2, 0xdd

    const-string v24, "kr"

    aput-object v24, v1, v2

    const/16 v2, 0xde

    const-string v24, "krc"

    aput-object v24, v1, v2

    const/16 v2, 0xdf

    const-string v24, "kro"

    aput-object v24, v1, v2

    const/16 v2, 0xe0

    const-string v24, "kru"

    aput-object v24, v1, v2

    const/16 v2, 0xe1

    const-string v24, "ks"

    aput-object v24, v1, v2

    const/16 v2, 0xe2

    const-string v24, "ku"

    aput-object v24, v1, v2

    const/16 v2, 0xe3

    const-string v24, "kum"

    aput-object v24, v1, v2

    const/16 v2, 0xe4

    const-string v24, "kut"

    aput-object v24, v1, v2

    const/16 v2, 0xe5

    const-string v24, "kv"

    aput-object v24, v1, v2

    const/16 v2, 0xe6

    const-string v24, "kw"

    aput-object v24, v1, v2

    const/16 v2, 0xe7

    const-string v24, "ky"

    aput-object v24, v1, v2

    const/16 v2, 0xe8

    const-string v24, "la"

    aput-object v24, v1, v2

    const/16 v2, 0xe9

    const-string v24, "lad"

    aput-object v24, v1, v2

    const/16 v2, 0xea

    const-string v24, "lah"

    aput-object v24, v1, v2

    const/16 v2, 0xeb

    const-string v24, "lam"

    aput-object v24, v1, v2

    const/16 v2, 0xec

    const-string v24, "lb"

    aput-object v24, v1, v2

    const/16 v2, 0xed

    const-string v24, "lez"

    aput-object v24, v1, v2

    const/16 v2, 0xee

    const-string v24, "lg"

    aput-object v24, v1, v2

    const/16 v2, 0xef

    const-string v24, "li"

    aput-object v24, v1, v2

    const/16 v2, 0xf0

    const-string v24, "ln"

    aput-object v24, v1, v2

    const/16 v2, 0xf1

    const-string v24, "lo"

    aput-object v24, v1, v2

    const/16 v2, 0xf2

    const-string v24, "lol"

    aput-object v24, v1, v2

    const/16 v2, 0xf3

    const-string v24, "loz"

    aput-object v24, v1, v2

    const/16 v2, 0xf4

    const-string v24, "lt"

    aput-object v24, v1, v2

    const/16 v2, 0xf5

    const-string v24, "lu"

    aput-object v24, v1, v2

    const/16 v2, 0xf6

    const-string v24, "lua"

    aput-object v24, v1, v2

    const/16 v2, 0xf7

    const-string v24, "lui"

    aput-object v24, v1, v2

    const/16 v2, 0xf8

    const-string v24, "lun"

    aput-object v24, v1, v2

    const/16 v2, 0xf9

    const-string v24, "luo"

    aput-object v24, v1, v2

    const/16 v2, 0xfa

    const-string v24, "lus"

    aput-object v24, v1, v2

    const/16 v2, 0xfb

    const-string v24, "lv"

    aput-object v24, v1, v2

    const/16 v2, 0xfc

    const-string v24, "mad"

    aput-object v24, v1, v2

    const/16 v2, 0xfd

    const-string v24, "mag"

    aput-object v24, v1, v2

    const/16 v2, 0xfe

    const-string v24, "mai"

    aput-object v24, v1, v2

    const/16 v2, 0xff

    const-string v24, "mak"

    aput-object v24, v1, v2

    const/16 v2, 0x100

    const-string v24, "man"

    aput-object v24, v1, v2

    const/16 v2, 0x101

    const-string v24, "map"

    aput-object v24, v1, v2

    const/16 v2, 0x102

    const-string v24, "mas"

    aput-object v24, v1, v2

    const/16 v2, 0x103

    const-string v24, "mdf"

    aput-object v24, v1, v2

    const/16 v2, 0x104

    const-string v24, "mdr"

    aput-object v24, v1, v2

    const/16 v2, 0x105

    const-string v24, "men"

    aput-object v24, v1, v2

    const/16 v2, 0x106

    const-string v24, "mg"

    aput-object v24, v1, v2

    const/16 v2, 0x107

    const-string v24, "mga"

    aput-object v24, v1, v2

    const/16 v2, 0x108

    const-string v24, "mh"

    aput-object v24, v1, v2

    const/16 v2, 0x109

    const-string v24, "mi"

    aput-object v24, v1, v2

    const/16 v2, 0x10a

    const-string v24, "mic"

    aput-object v24, v1, v2

    const/16 v2, 0x10b

    const-string v24, "min"

    aput-object v24, v1, v2

    const/16 v2, 0x10c

    const-string v24, "mis"

    aput-object v24, v1, v2

    const/16 v2, 0x10d

    const-string v24, "mk"

    aput-object v24, v1, v2

    const/16 v2, 0x10e

    const-string v24, "mkh"

    aput-object v24, v1, v2

    const/16 v2, 0x10f

    const-string v24, "ml"

    aput-object v24, v1, v2

    const/16 v2, 0x110

    const-string v24, "mn"

    aput-object v24, v1, v2

    const/16 v2, 0x111

    const-string v24, "mnc"

    aput-object v24, v1, v2

    const/16 v2, 0x112

    const-string v24, "mni"

    aput-object v24, v1, v2

    const/16 v2, 0x113

    const-string v24, "mno"

    aput-object v24, v1, v2

    const/16 v2, 0x114

    const-string v24, "mo"

    aput-object v24, v1, v2

    const/16 v2, 0x115

    const-string v24, "moh"

    aput-object v24, v1, v2

    const/16 v2, 0x116

    const-string v24, "mos"

    aput-object v24, v1, v2

    const/16 v2, 0x117

    const-string v24, "mr"

    aput-object v24, v1, v2

    const/16 v2, 0x118

    const-string v24, "ms"

    aput-object v24, v1, v2

    const/16 v2, 0x119

    const-string v24, "mt"

    aput-object v24, v1, v2

    const/16 v2, 0x11a

    const-string v24, "mul"

    aput-object v24, v1, v2

    const/16 v2, 0x11b

    const-string v24, "mun"

    aput-object v24, v1, v2

    const/16 v2, 0x11c

    const-string v24, "mus"

    aput-object v24, v1, v2

    const/16 v2, 0x11d

    const-string v24, "mwr"

    aput-object v24, v1, v2

    const/16 v2, 0x11e

    const-string v24, "my"

    aput-object v24, v1, v2

    const/16 v2, 0x11f

    const-string v24, "myn"

    aput-object v24, v1, v2

    const/16 v2, 0x120

    const-string v24, "myv"

    aput-object v24, v1, v2

    const/16 v2, 0x121

    const-string v24, "na"

    aput-object v24, v1, v2

    const/16 v2, 0x122

    const-string v24, "nah"

    aput-object v24, v1, v2

    const/16 v2, 0x123

    const-string v24, "nai"

    aput-object v24, v1, v2

    const/16 v2, 0x124

    const-string v24, "nap"

    aput-object v24, v1, v2

    const/16 v2, 0x125

    const-string v24, "nb"

    aput-object v24, v1, v2

    const/16 v2, 0x126

    const-string v24, "nd"

    aput-object v24, v1, v2

    const/16 v2, 0x127

    const-string v24, "nds"

    aput-object v24, v1, v2

    const/16 v2, 0x128

    const-string v24, "ne"

    aput-object v24, v1, v2

    const/16 v2, 0x129

    const-string v24, "new"

    aput-object v24, v1, v2

    const/16 v2, 0x12a

    const-string v24, "ng"

    aput-object v24, v1, v2

    const/16 v2, 0x12b

    const-string v24, "nia"

    aput-object v24, v1, v2

    const/16 v2, 0x12c

    const-string v24, "nic"

    aput-object v24, v1, v2

    const/16 v2, 0x12d

    const-string v24, "niu"

    aput-object v24, v1, v2

    const/16 v2, 0x12e

    const-string v24, "nl"

    aput-object v24, v1, v2

    const/16 v2, 0x12f

    const-string v24, "nn"

    aput-object v24, v1, v2

    const/16 v2, 0x130

    const-string v24, "no"

    aput-object v24, v1, v2

    const/16 v2, 0x131

    const-string v24, "nog"

    aput-object v24, v1, v2

    const/16 v2, 0x132

    const-string v24, "non"

    aput-object v24, v1, v2

    const/16 v2, 0x133

    const-string v24, "nr"

    aput-object v24, v1, v2

    const/16 v2, 0x134

    const-string v24, "nso"

    aput-object v24, v1, v2

    const/16 v2, 0x135

    const-string v24, "nub"

    aput-object v24, v1, v2

    const/16 v2, 0x136

    const-string v24, "nv"

    aput-object v24, v1, v2

    const/16 v2, 0x137

    const-string v24, "nwc"

    aput-object v24, v1, v2

    const/16 v2, 0x138

    const-string v24, "ny"

    aput-object v24, v1, v2

    const/16 v2, 0x139

    const-string v24, "nym"

    aput-object v24, v1, v2

    const/16 v2, 0x13a

    const-string v24, "nyn"

    aput-object v24, v1, v2

    const/16 v2, 0x13b

    const-string v24, "nyo"

    aput-object v24, v1, v2

    const/16 v2, 0x13c

    const-string v24, "nzi"

    aput-object v24, v1, v2

    const/16 v2, 0x13d

    const-string v24, "oc"

    aput-object v24, v1, v2

    const/16 v2, 0x13e

    const-string v24, "oj"

    aput-object v24, v1, v2

    const/16 v2, 0x13f

    const-string v24, "om"

    aput-object v24, v1, v2

    const/16 v2, 0x140

    const-string v24, "or"

    aput-object v24, v1, v2

    const/16 v2, 0x141

    const-string v24, "os"

    aput-object v24, v1, v2

    const/16 v2, 0x142

    const-string v24, "osa"

    aput-object v24, v1, v2

    const/16 v2, 0x143

    const-string v24, "ota"

    aput-object v24, v1, v2

    const/16 v2, 0x144

    const-string v24, "oto"

    aput-object v24, v1, v2

    const/16 v2, 0x145

    const-string v24, "pa"

    aput-object v24, v1, v2

    const/16 v2, 0x146

    const-string v24, "paa"

    aput-object v24, v1, v2

    const/16 v2, 0x147

    const-string v24, "pag"

    aput-object v24, v1, v2

    const/16 v2, 0x148

    const-string v24, "pal"

    aput-object v24, v1, v2

    const/16 v2, 0x149

    const-string v24, "pam"

    aput-object v24, v1, v2

    const/16 v2, 0x14a

    const-string v24, "pap"

    aput-object v24, v1, v2

    const/16 v2, 0x14b

    const-string v24, "pau"

    aput-object v24, v1, v2

    const/16 v2, 0x14c

    const-string v24, "peo"

    aput-object v24, v1, v2

    const/16 v2, 0x14d

    const-string v24, "phi"

    aput-object v24, v1, v2

    const/16 v2, 0x14e

    const-string v24, "phn"

    aput-object v24, v1, v2

    const/16 v2, 0x14f

    const-string v24, "pi"

    aput-object v24, v1, v2

    const/16 v2, 0x150

    const-string v24, "pl"

    aput-object v24, v1, v2

    const/16 v2, 0x151

    const-string v24, "pon"

    aput-object v24, v1, v2

    const/16 v2, 0x152

    const-string v24, "pra"

    aput-object v24, v1, v2

    const/16 v2, 0x153

    const-string v24, "pro"

    aput-object v24, v1, v2

    const/16 v2, 0x154

    const-string v24, "ps"

    aput-object v24, v1, v2

    const/16 v2, 0x155

    const-string v24, "pt"

    aput-object v24, v1, v2

    const/16 v2, 0x156

    const-string v24, "qu"

    aput-object v24, v1, v2

    const/16 v2, 0x157

    const-string v24, "raj"

    aput-object v24, v1, v2

    const/16 v2, 0x158

    const-string v24, "rap"

    aput-object v24, v1, v2

    const/16 v2, 0x159

    const-string v24, "rar"

    aput-object v24, v1, v2

    const/16 v2, 0x15a

    const-string v24, "rm"

    aput-object v24, v1, v2

    const/16 v2, 0x15b

    const-string v24, "rn"

    aput-object v24, v1, v2

    const/16 v2, 0x15c

    const-string v24, "ro"

    aput-object v24, v1, v2

    const/16 v2, 0x15d

    const-string v24, "roa"

    aput-object v24, v1, v2

    const/16 v2, 0x15e

    const-string v24, "rom"

    aput-object v24, v1, v2

    const/16 v2, 0x15f

    const-string v24, "ru"

    aput-object v24, v1, v2

    const/16 v2, 0x160

    const-string v24, "rup"

    aput-object v24, v1, v2

    const/16 v2, 0x161

    const-string v24, "rw"

    aput-object v24, v1, v2

    const/16 v2, 0x162

    const-string v24, "sa"

    aput-object v24, v1, v2

    const/16 v2, 0x163

    const-string v24, "sad"

    aput-object v24, v1, v2

    const/16 v2, 0x164

    const-string v24, "sah"

    aput-object v24, v1, v2

    const/16 v2, 0x165

    const-string v24, "sai"

    aput-object v24, v1, v2

    const/16 v2, 0x166

    const-string v24, "sal"

    aput-object v24, v1, v2

    const/16 v2, 0x167

    const-string v24, "sam"

    aput-object v24, v1, v2

    const/16 v2, 0x168

    const-string v24, "sas"

    aput-object v24, v1, v2

    const/16 v2, 0x169

    const-string v24, "sat"

    aput-object v24, v1, v2

    const/16 v2, 0x16a

    const-string v24, "sc"

    aput-object v24, v1, v2

    const/16 v2, 0x16b

    const-string v24, "sco"

    aput-object v24, v1, v2

    const/16 v2, 0x16c

    const-string v24, "sd"

    aput-object v24, v1, v2

    const/16 v2, 0x16d

    const-string v24, "se"

    aput-object v24, v1, v2

    const/16 v2, 0x16e

    const-string v24, "sel"

    aput-object v24, v1, v2

    const/16 v2, 0x16f

    const-string v24, "sem"

    aput-object v24, v1, v2

    const/16 v2, 0x170

    const-string/jumbo v24, "sg"

    aput-object v24, v1, v2

    const/16 v2, 0x171

    const-string/jumbo v24, "sga"

    aput-object v24, v1, v2

    const/16 v2, 0x172

    const-string/jumbo v24, "sgn"

    aput-object v24, v1, v2

    const/16 v2, 0x173

    const-string/jumbo v24, "shn"

    aput-object v24, v1, v2

    const/16 v2, 0x174

    const-string/jumbo v24, "si"

    aput-object v24, v1, v2

    const/16 v2, 0x175

    const-string/jumbo v24, "sid"

    aput-object v24, v1, v2

    const/16 v2, 0x176

    const-string/jumbo v24, "sio"

    aput-object v24, v1, v2

    const/16 v2, 0x177

    const-string/jumbo v24, "sit"

    aput-object v24, v1, v2

    const/16 v2, 0x178

    const-string/jumbo v24, "sk"

    aput-object v24, v1, v2

    const/16 v2, 0x179

    const-string/jumbo v24, "sl"

    aput-object v24, v1, v2

    const/16 v2, 0x17a

    const-string/jumbo v24, "sla"

    aput-object v24, v1, v2

    const/16 v2, 0x17b

    const-string/jumbo v24, "sm"

    aput-object v24, v1, v2

    const/16 v2, 0x17c

    const-string/jumbo v24, "sma"

    aput-object v24, v1, v2

    const/16 v2, 0x17d

    const-string/jumbo v24, "smi"

    aput-object v24, v1, v2

    const/16 v2, 0x17e

    const-string/jumbo v24, "smj"

    aput-object v24, v1, v2

    const/16 v2, 0x17f

    const-string/jumbo v24, "smn"

    aput-object v24, v1, v2

    const/16 v2, 0x180

    const-string/jumbo v24, "sms"

    aput-object v24, v1, v2

    const/16 v2, 0x181

    const-string/jumbo v24, "sn"

    aput-object v24, v1, v2

    const/16 v2, 0x182

    const-string/jumbo v24, "snk"

    aput-object v24, v1, v2

    const/16 v2, 0x183

    const-string/jumbo v24, "so"

    aput-object v24, v1, v2

    const/16 v2, 0x184

    const-string/jumbo v24, "sog"

    aput-object v24, v1, v2

    const/16 v2, 0x185

    const-string/jumbo v24, "son"

    aput-object v24, v1, v2

    const/16 v2, 0x186

    const-string/jumbo v24, "sq"

    aput-object v24, v1, v2

    const/16 v2, 0x187

    const-string/jumbo v24, "sr"

    aput-object v24, v1, v2

    const/16 v2, 0x188

    const-string/jumbo v24, "srr"

    aput-object v24, v1, v2

    const/16 v2, 0x189

    const-string/jumbo v24, "ss"

    aput-object v24, v1, v2

    const/16 v2, 0x18a

    const-string/jumbo v24, "ssa"

    aput-object v24, v1, v2

    const/16 v2, 0x18b

    const-string/jumbo v24, "st"

    aput-object v24, v1, v2

    const/16 v2, 0x18c

    const-string/jumbo v24, "su"

    aput-object v24, v1, v2

    const/16 v2, 0x18d

    const-string/jumbo v24, "suk"

    aput-object v24, v1, v2

    const/16 v2, 0x18e

    const-string/jumbo v24, "sus"

    aput-object v24, v1, v2

    const/16 v2, 0x18f

    const-string/jumbo v24, "sux"

    aput-object v24, v1, v2

    const/16 v2, 0x190

    const-string/jumbo v24, "sv"

    aput-object v24, v1, v2

    const/16 v2, 0x191

    const-string/jumbo v24, "sw"

    aput-object v24, v1, v2

    const/16 v2, 0x192

    const-string/jumbo v24, "syr"

    aput-object v24, v1, v2

    const/16 v2, 0x193

    const-string/jumbo v24, "ta"

    aput-object v24, v1, v2

    const/16 v2, 0x194

    const-string/jumbo v24, "tai"

    aput-object v24, v1, v2

    const/16 v2, 0x195

    const-string/jumbo v24, "te"

    aput-object v24, v1, v2

    const/16 v2, 0x196

    const-string/jumbo v24, "tem"

    aput-object v24, v1, v2

    const/16 v2, 0x197

    const-string/jumbo v24, "ter"

    aput-object v24, v1, v2

    const/16 v2, 0x198

    const-string/jumbo v24, "tet"

    aput-object v24, v1, v2

    const/16 v2, 0x199

    const-string/jumbo v24, "tg"

    aput-object v24, v1, v2

    const/16 v2, 0x19a

    const-string/jumbo v24, "th"

    aput-object v24, v1, v2

    const/16 v2, 0x19b

    const-string/jumbo v24, "ti"

    aput-object v24, v1, v2

    const/16 v2, 0x19c

    const-string/jumbo v24, "tig"

    aput-object v24, v1, v2

    const/16 v2, 0x19d

    const-string/jumbo v24, "tiv"

    aput-object v24, v1, v2

    const/16 v2, 0x19e

    const-string/jumbo v24, "tk"

    aput-object v24, v1, v2

    const/16 v2, 0x19f

    const-string/jumbo v24, "tkl"

    aput-object v24, v1, v2

    const/16 v2, 0x1a0

    const-string/jumbo v24, "tl"

    aput-object v24, v1, v2

    const/16 v2, 0x1a1

    const-string/jumbo v24, "tlh"

    aput-object v24, v1, v2

    const/16 v2, 0x1a2

    const-string/jumbo v24, "tli"

    aput-object v24, v1, v2

    const/16 v2, 0x1a3

    const-string/jumbo v24, "tmh"

    aput-object v24, v1, v2

    const/16 v2, 0x1a4

    const-string/jumbo v24, "tn"

    aput-object v24, v1, v2

    const/16 v2, 0x1a5

    const-string/jumbo v24, "to"

    aput-object v24, v1, v2

    const/16 v2, 0x1a6

    const-string/jumbo v24, "tog"

    aput-object v24, v1, v2

    const/16 v2, 0x1a7

    const-string/jumbo v24, "tpi"

    aput-object v24, v1, v2

    const/16 v2, 0x1a8

    const-string/jumbo v24, "tr"

    aput-object v24, v1, v2

    const/16 v2, 0x1a9

    const-string/jumbo v24, "ts"

    aput-object v24, v1, v2

    const/16 v2, 0x1aa

    const-string/jumbo v24, "tsi"

    aput-object v24, v1, v2

    const/16 v2, 0x1ab

    const-string/jumbo v24, "tt"

    aput-object v24, v1, v2

    const/16 v2, 0x1ac

    const-string/jumbo v24, "tum"

    aput-object v24, v1, v2

    const/16 v2, 0x1ad

    const-string/jumbo v24, "tup"

    aput-object v24, v1, v2

    const/16 v2, 0x1ae

    const-string/jumbo v24, "tut"

    aput-object v24, v1, v2

    const/16 v2, 0x1af

    const-string/jumbo v24, "tvl"

    aput-object v24, v1, v2

    const/16 v2, 0x1b0

    const-string/jumbo v24, "tw"

    aput-object v24, v1, v2

    const/16 v2, 0x1b1

    const-string/jumbo v24, "ty"

    aput-object v24, v1, v2

    const/16 v2, 0x1b2

    const-string/jumbo v24, "tyv"

    aput-object v24, v1, v2

    const/16 v2, 0x1b3

    const-string/jumbo v24, "udm"

    aput-object v24, v1, v2

    const/16 v2, 0x1b4

    const-string/jumbo v24, "ug"

    aput-object v24, v1, v2

    const/16 v2, 0x1b5

    const-string/jumbo v24, "uga"

    aput-object v24, v1, v2

    const/16 v2, 0x1b6

    const-string/jumbo v24, "uk"

    aput-object v24, v1, v2

    const/16 v2, 0x1b7

    const-string/jumbo v24, "umb"

    aput-object v24, v1, v2

    const/16 v2, 0x1b8

    const-string/jumbo v24, "und"

    aput-object v24, v1, v2

    const/16 v2, 0x1b9

    const-string/jumbo v24, "ur"

    aput-object v24, v1, v2

    const/16 v2, 0x1ba

    const-string/jumbo v24, "uz"

    aput-object v24, v1, v2

    const/16 v2, 0x1bb

    const-string/jumbo v24, "vai"

    aput-object v24, v1, v2

    const/16 v2, 0x1bc

    const-string/jumbo v24, "ve"

    aput-object v24, v1, v2

    const/16 v2, 0x1bd

    const-string/jumbo v24, "vi"

    aput-object v24, v1, v2

    const/16 v2, 0x1be

    const-string/jumbo v24, "vo"

    aput-object v24, v1, v2

    const/16 v2, 0x1bf

    const-string/jumbo v24, "vot"

    aput-object v24, v1, v2

    const/16 v2, 0x1c0

    const-string/jumbo v24, "wa"

    aput-object v24, v1, v2

    const/16 v2, 0x1c1

    const-string/jumbo v24, "wak"

    aput-object v24, v1, v2

    const/16 v2, 0x1c2

    const-string/jumbo v24, "wal"

    aput-object v24, v1, v2

    const/16 v2, 0x1c3

    const-string/jumbo v24, "war"

    aput-object v24, v1, v2

    const/16 v2, 0x1c4

    const-string/jumbo v24, "was"

    aput-object v24, v1, v2

    const/16 v2, 0x1c5

    const-string/jumbo v24, "wen"

    aput-object v24, v1, v2

    const/16 v2, 0x1c6

    const-string/jumbo v24, "wo"

    aput-object v24, v1, v2

    const/16 v2, 0x1c7

    const-string/jumbo v24, "xal"

    aput-object v24, v1, v2

    const/16 v2, 0x1c8

    const-string/jumbo v24, "xh"

    aput-object v24, v1, v2

    const/16 v2, 0x1c9

    const-string/jumbo v24, "yao"

    aput-object v24, v1, v2

    const/16 v2, 0x1ca

    const-string/jumbo v24, "yap"

    aput-object v24, v1, v2

    const/16 v2, 0x1cb

    const-string/jumbo v24, "yi"

    aput-object v24, v1, v2

    const/16 v2, 0x1cc

    const-string/jumbo v24, "yo"

    aput-object v24, v1, v2

    const/16 v2, 0x1cd

    const-string/jumbo v24, "ypk"

    aput-object v24, v1, v2

    const/16 v2, 0x1ce

    const-string/jumbo v24, "za"

    aput-object v24, v1, v2

    const/16 v2, 0x1cf

    const-string/jumbo v24, "zap"

    aput-object v24, v1, v2

    const/16 v2, 0x1d0

    const-string/jumbo v24, "zen"

    aput-object v24, v1, v2

    const/16 v2, 0x1d1

    const-string/jumbo v24, "zh"

    aput-object v24, v1, v2

    const/16 v2, 0x1d2

    const-string/jumbo v24, "znd"

    aput-object v24, v1, v2

    const/16 v2, 0x1d3

    const-string/jumbo v24, "zu"

    aput-object v24, v1, v2

    const/16 v2, 0x1d4

    const-string/jumbo v24, "zun"

    aput-object v24, v1, v2

    const-string v25, "id"

    const-string v26, "he"

    const-string/jumbo v27, "yi"

    const-string v28, "jv"

    const-string/jumbo v29, "sr"

    const-string v30, "nb"

    .line 223
    filled-new-array/range {v25 .. v30}, [Ljava/lang/String;

    move-result-object v2

    const-string v24, "in"

    const-string v25, "iw"

    const-string v26, "ji"

    const-string v27, "jw"

    const-string/jumbo v28, "sh"

    const-string v29, "no"

    .line 227
    filled-new-array/range {v24 .. v29}, [Ljava/lang/String;

    move-result-object v24

    new-array v0, v0, [Ljava/lang/String;

    const-string v25, "aar"

    aput-object v25, v0, v3

    const-string v3, "abk"

    aput-object v3, v0, v4

    const-string v3, "ace"

    aput-object v3, v0, v5

    const-string v3, "ach"

    aput-object v3, v0, v6

    const-string v3, "ada"

    aput-object v3, v0, v7

    const-string v3, "ady"

    aput-object v3, v0, v8

    const-string v3, "ave"

    aput-object v3, v0, v9

    const-string v3, "afr"

    aput-object v3, v0, v10

    const-string v3, "afa"

    aput-object v3, v0, v11

    const-string v3, "afh"

    aput-object v3, v0, v12

    const-string v3, "aka"

    aput-object v3, v0, v13

    const-string v3, "akk"

    aput-object v3, v0, v14

    const-string v3, "ale"

    aput-object v3, v0, v15

    const-string v3, "alg"

    aput-object v3, v0, v16

    const-string v3, "amh"

    aput-object v3, v0, v17

    const-string v3, "arg"

    aput-object v3, v0, v18

    const-string v3, "ang"

    aput-object v3, v0, v19

    const-string v3, "apa"

    aput-object v3, v0, v20

    const-string v3, "ara"

    aput-object v3, v0, v21

    const-string v3, "arc"

    aput-object v3, v0, v22

    const-string v3, "arn"

    aput-object v3, v0, v23

    const/16 v3, 0x15

    const-string v4, "arp"

    aput-object v4, v0, v3

    const/16 v3, 0x16

    const-string v4, "art"

    aput-object v4, v0, v3

    const/16 v3, 0x17

    const-string v4, "arw"

    aput-object v4, v0, v3

    const/16 v3, 0x18

    const-string v4, "asm"

    aput-object v4, v0, v3

    const/16 v3, 0x19

    const-string v4, "ast"

    aput-object v4, v0, v3

    const/16 v3, 0x1a

    const-string v4, "ath"

    aput-object v4, v0, v3

    const/16 v3, 0x1b

    const-string v4, "aus"

    aput-object v4, v0, v3

    const/16 v3, 0x1c

    const-string v4, "ava"

    aput-object v4, v0, v3

    const/16 v3, 0x1d

    const-string v4, "awa"

    aput-object v4, v0, v3

    const/16 v3, 0x1e

    const-string v4, "aym"

    aput-object v4, v0, v3

    const/16 v3, 0x1f

    const-string v4, "aze"

    aput-object v4, v0, v3

    const/16 v3, 0x20

    const-string v4, "bak"

    aput-object v4, v0, v3

    const/16 v3, 0x21

    const-string v4, "bad"

    aput-object v4, v0, v3

    const/16 v3, 0x22

    const-string v4, "bai"

    aput-object v4, v0, v3

    const/16 v3, 0x23

    const-string v4, "bal"

    aput-object v4, v0, v3

    const/16 v3, 0x24

    const-string v4, "ban"

    aput-object v4, v0, v3

    const/16 v3, 0x25

    const-string v4, "bas"

    aput-object v4, v0, v3

    const/16 v3, 0x26

    const-string v4, "bat"

    aput-object v4, v0, v3

    const/16 v3, 0x27

    const-string v4, "bel"

    aput-object v4, v0, v3

    const/16 v3, 0x28

    const-string v4, "bej"

    aput-object v4, v0, v3

    const/16 v3, 0x29

    const-string v4, "bem"

    aput-object v4, v0, v3

    const/16 v3, 0x2a

    const-string v4, "ber"

    aput-object v4, v0, v3

    const/16 v3, 0x2b

    const-string v4, "bul"

    aput-object v4, v0, v3

    const/16 v3, 0x2c

    const-string v4, "bih"

    aput-object v4, v0, v3

    const/16 v3, 0x2d

    const-string v4, "bho"

    aput-object v4, v0, v3

    const/16 v3, 0x2e

    const-string v4, "bis"

    aput-object v4, v0, v3

    const/16 v3, 0x2f

    const-string v4, "bik"

    aput-object v4, v0, v3

    const/16 v3, 0x30

    const-string v4, "bin"

    aput-object v4, v0, v3

    const/16 v3, 0x31

    const-string v4, "bla"

    aput-object v4, v0, v3

    const/16 v3, 0x32

    const-string v4, "bam"

    aput-object v4, v0, v3

    const/16 v3, 0x33

    const-string v4, "ben"

    aput-object v4, v0, v3

    const/16 v3, 0x34

    const-string v4, "bnt"

    aput-object v4, v0, v3

    const/16 v3, 0x35

    const-string v4, "bod"

    aput-object v4, v0, v3

    const/16 v3, 0x36

    const-string v4, "bre"

    aput-object v4, v0, v3

    const/16 v3, 0x37

    const-string v4, "bra"

    aput-object v4, v0, v3

    const/16 v3, 0x38

    const-string v4, "bos"

    aput-object v4, v0, v3

    const/16 v3, 0x39

    const-string v4, "btk"

    aput-object v4, v0, v3

    const/16 v3, 0x3a

    const-string v4, "bua"

    aput-object v4, v0, v3

    const/16 v3, 0x3b

    const-string v4, "bug"

    aput-object v4, v0, v3

    const/16 v3, 0x3c

    const-string v4, "byn"

    aput-object v4, v0, v3

    const/16 v3, 0x3d

    const-string v4, "cat"

    aput-object v4, v0, v3

    const/16 v3, 0x3e

    const-string v4, "cad"

    aput-object v4, v0, v3

    const/16 v3, 0x3f

    const-string v4, "cai"

    aput-object v4, v0, v3

    const/16 v3, 0x40

    const-string v4, "car"

    aput-object v4, v0, v3

    const/16 v3, 0x41

    const-string v4, "cau"

    aput-object v4, v0, v3

    const/16 v3, 0x42

    const-string v4, "che"

    aput-object v4, v0, v3

    const/16 v3, 0x43

    const-string v4, "ceb"

    aput-object v4, v0, v3

    const/16 v3, 0x44

    const-string v4, "cel"

    aput-object v4, v0, v3

    const/16 v3, 0x45

    const-string v4, "cha"

    aput-object v4, v0, v3

    const/16 v3, 0x46

    const-string v4, "chb"

    aput-object v4, v0, v3

    const/16 v3, 0x47

    const-string v4, "chg"

    aput-object v4, v0, v3

    const/16 v3, 0x48

    const-string v4, "chk"

    aput-object v4, v0, v3

    const/16 v3, 0x49

    const-string v4, "chm"

    aput-object v4, v0, v3

    const/16 v3, 0x4a

    const-string v4, "chn"

    aput-object v4, v0, v3

    const/16 v3, 0x4b

    const-string v4, "cho"

    aput-object v4, v0, v3

    const/16 v3, 0x4c

    const-string v4, "chp"

    aput-object v4, v0, v3

    const/16 v3, 0x4d

    const-string v4, "chr"

    aput-object v4, v0, v3

    const/16 v3, 0x4e

    const-string v4, "chy"

    aput-object v4, v0, v3

    const/16 v3, 0x4f

    const-string v4, "cmc"

    aput-object v4, v0, v3

    const/16 v3, 0x50

    const-string v4, "cos"

    aput-object v4, v0, v3

    const/16 v3, 0x51

    const-string v4, "cop"

    aput-object v4, v0, v3

    const/16 v3, 0x52

    const-string v4, "cpe"

    aput-object v4, v0, v3

    const/16 v3, 0x53

    const-string v4, "cpf"

    aput-object v4, v0, v3

    const/16 v3, 0x54

    const-string v4, "cpp"

    aput-object v4, v0, v3

    const/16 v3, 0x55

    const-string v4, "cre"

    aput-object v4, v0, v3

    const/16 v3, 0x56

    const-string v4, "crh"

    aput-object v4, v0, v3

    const/16 v3, 0x57

    const-string v4, "crp"

    aput-object v4, v0, v3

    const/16 v3, 0x58

    const-string v4, "ces"

    aput-object v4, v0, v3

    const/16 v3, 0x59

    const-string v4, "csb"

    aput-object v4, v0, v3

    const/16 v3, 0x5a

    const-string v4, "chu"

    aput-object v4, v0, v3

    const/16 v3, 0x5b

    const-string v4, "cus"

    aput-object v4, v0, v3

    const/16 v3, 0x5c

    const-string v4, "chv"

    aput-object v4, v0, v3

    const/16 v3, 0x5d

    const-string v4, "cym"

    aput-object v4, v0, v3

    const/16 v3, 0x5e

    const-string v4, "dan"

    aput-object v4, v0, v3

    const/16 v3, 0x5f

    const-string v4, "dak"

    aput-object v4, v0, v3

    const/16 v3, 0x60

    const-string v4, "dar"

    aput-object v4, v0, v3

    const/16 v3, 0x61

    const-string v4, "day"

    aput-object v4, v0, v3

    const/16 v3, 0x62

    const-string v4, "deu"

    aput-object v4, v0, v3

    const/16 v3, 0x63

    const-string v4, "del"

    aput-object v4, v0, v3

    const/16 v3, 0x64

    const-string v4, "den"

    aput-object v4, v0, v3

    const/16 v3, 0x65

    const-string v4, "dgr"

    aput-object v4, v0, v3

    const/16 v3, 0x66

    const-string v4, "din"

    aput-object v4, v0, v3

    const/16 v3, 0x67

    const-string v4, "doi"

    aput-object v4, v0, v3

    const/16 v3, 0x68

    const-string v4, "dra"

    aput-object v4, v0, v3

    const/16 v3, 0x69

    const-string v4, "dsb"

    aput-object v4, v0, v3

    const/16 v3, 0x6a

    const-string v4, "dua"

    aput-object v4, v0, v3

    const/16 v3, 0x6b

    const-string v4, "dum"

    aput-object v4, v0, v3

    const/16 v3, 0x6c

    const-string v4, "div"

    aput-object v4, v0, v3

    const/16 v3, 0x6d

    const-string v4, "dyu"

    aput-object v4, v0, v3

    const/16 v3, 0x6e

    const-string v4, "dzo"

    aput-object v4, v0, v3

    const/16 v3, 0x6f

    const-string v4, "ewe"

    aput-object v4, v0, v3

    const/16 v3, 0x70

    const-string v4, "efi"

    aput-object v4, v0, v3

    const/16 v3, 0x71

    const-string v4, "egy"

    aput-object v4, v0, v3

    const/16 v3, 0x72

    const-string v4, "eka"

    aput-object v4, v0, v3

    const/16 v3, 0x73

    const-string v4, "ell"

    aput-object v4, v0, v3

    const/16 v3, 0x74

    const-string v4, "elx"

    aput-object v4, v0, v3

    const/16 v3, 0x75

    const-string v4, "eng"

    aput-object v4, v0, v3

    const/16 v3, 0x76

    const-string v4, "enm"

    aput-object v4, v0, v3

    const/16 v3, 0x77

    const-string v4, "epo"

    aput-object v4, v0, v3

    const/16 v3, 0x78

    const-string/jumbo v4, "spa"

    aput-object v4, v0, v3

    const/16 v3, 0x79

    const-string v4, "est"

    aput-object v4, v0, v3

    const/16 v3, 0x7a

    const-string v4, "eus"

    aput-object v4, v0, v3

    const/16 v3, 0x7b

    const-string v4, "ewo"

    aput-object v4, v0, v3

    const/16 v3, 0x7c

    const-string v4, "fas"

    aput-object v4, v0, v3

    const/16 v3, 0x7d

    const-string v4, "fan"

    aput-object v4, v0, v3

    const/16 v3, 0x7e

    const-string v4, "fat"

    aput-object v4, v0, v3

    const/16 v3, 0x7f

    const-string v4, "ful"

    aput-object v4, v0, v3

    const/16 v3, 0x80

    const-string v4, "fin"

    aput-object v4, v0, v3

    const/16 v3, 0x81

    const-string v4, "fiu"

    aput-object v4, v0, v3

    const/16 v3, 0x82

    const-string v4, "fij"

    aput-object v4, v0, v3

    const/16 v3, 0x83

    const-string v4, "fao"

    aput-object v4, v0, v3

    const/16 v3, 0x84

    const-string v4, "fon"

    aput-object v4, v0, v3

    const/16 v3, 0x85

    const-string v4, "fra"

    aput-object v4, v0, v3

    const/16 v3, 0x86

    const-string v4, "frm"

    aput-object v4, v0, v3

    const/16 v3, 0x87

    const-string v4, "fro"

    aput-object v4, v0, v3

    const/16 v3, 0x88

    const-string v4, "fur"

    aput-object v4, v0, v3

    const/16 v3, 0x89

    const-string v4, "fry"

    aput-object v4, v0, v3

    const/16 v3, 0x8a

    const-string v4, "gle"

    aput-object v4, v0, v3

    const/16 v3, 0x8b

    const-string v4, "gaa"

    aput-object v4, v0, v3

    const/16 v3, 0x8c

    const-string v4, "gay"

    aput-object v4, v0, v3

    const/16 v3, 0x8d

    const-string v4, "gba"

    aput-object v4, v0, v3

    const/16 v3, 0x8e

    const-string v4, "gla"

    aput-object v4, v0, v3

    const/16 v3, 0x8f

    const-string v4, "gem"

    aput-object v4, v0, v3

    const/16 v3, 0x90

    const-string v4, "gez"

    aput-object v4, v0, v3

    const/16 v3, 0x91

    const-string v4, "gil"

    aput-object v4, v0, v3

    const/16 v3, 0x92

    const-string v4, "glg"

    aput-object v4, v0, v3

    const/16 v3, 0x93

    const-string v4, "gmh"

    aput-object v4, v0, v3

    const/16 v3, 0x94

    const-string v4, "grn"

    aput-object v4, v0, v3

    const/16 v3, 0x95

    const-string v4, "goh"

    aput-object v4, v0, v3

    const/16 v3, 0x96

    const-string v4, "gon"

    aput-object v4, v0, v3

    const/16 v3, 0x97

    const-string v4, "gor"

    aput-object v4, v0, v3

    const/16 v3, 0x98

    const-string v4, "got"

    aput-object v4, v0, v3

    const/16 v3, 0x99

    const-string v4, "grb"

    aput-object v4, v0, v3

    const/16 v3, 0x9a

    const-string v4, "grc"

    aput-object v4, v0, v3

    const/16 v3, 0x9b

    const-string v4, "guj"

    aput-object v4, v0, v3

    const/16 v3, 0x9c

    const-string v4, "glv"

    aput-object v4, v0, v3

    const/16 v3, 0x9d

    const-string v4, "gwi"

    aput-object v4, v0, v3

    const/16 v3, 0x9e

    const-string v4, "hau"

    aput-object v4, v0, v3

    const/16 v3, 0x9f

    const-string v4, "hai"

    aput-object v4, v0, v3

    const/16 v3, 0xa0

    const-string v4, "haw"

    aput-object v4, v0, v3

    const/16 v3, 0xa1

    const-string v4, "heb"

    aput-object v4, v0, v3

    const/16 v3, 0xa2

    const-string v4, "hin"

    aput-object v4, v0, v3

    const/16 v3, 0xa3

    const-string v4, "hil"

    aput-object v4, v0, v3

    const/16 v3, 0xa4

    const-string v4, "him"

    aput-object v4, v0, v3

    const/16 v3, 0xa5

    const-string v4, "hit"

    aput-object v4, v0, v3

    const/16 v3, 0xa6

    const-string v4, "hmn"

    aput-object v4, v0, v3

    const/16 v3, 0xa7

    const-string v4, "hmo"

    aput-object v4, v0, v3

    const/16 v3, 0xa8

    const-string v4, "hrv"

    aput-object v4, v0, v3

    const/16 v3, 0xa9

    const-string v4, "hsb"

    aput-object v4, v0, v3

    const/16 v3, 0xaa

    const-string v4, "hat"

    aput-object v4, v0, v3

    const/16 v3, 0xab

    const-string v4, "hun"

    aput-object v4, v0, v3

    const/16 v3, 0xac

    const-string v4, "hup"

    aput-object v4, v0, v3

    const/16 v3, 0xad

    const-string v4, "hye"

    aput-object v4, v0, v3

    const/16 v3, 0xae

    const-string v4, "her"

    aput-object v4, v0, v3

    const/16 v3, 0xaf

    const-string v4, "ina"

    aput-object v4, v0, v3

    const/16 v3, 0xb0

    const-string v4, "iba"

    aput-object v4, v0, v3

    const/16 v3, 0xb1

    const-string v4, "ind"

    aput-object v4, v0, v3

    const/16 v3, 0xb2

    const-string v4, "ile"

    aput-object v4, v0, v3

    const/16 v3, 0xb3

    const-string v4, "ibo"

    aput-object v4, v0, v3

    const/16 v3, 0xb4

    const-string v4, "iii"

    aput-object v4, v0, v3

    const/16 v3, 0xb5

    const-string v4, "ijo"

    aput-object v4, v0, v3

    const/16 v3, 0xb6

    const-string v4, "ipk"

    aput-object v4, v0, v3

    const/16 v3, 0xb7

    const-string v4, "ilo"

    aput-object v4, v0, v3

    const/16 v3, 0xb8

    const-string v4, "inc"

    aput-object v4, v0, v3

    const/16 v3, 0xb9

    const-string v4, "ine"

    aput-object v4, v0, v3

    const/16 v3, 0xba

    const-string v4, "inh"

    aput-object v4, v0, v3

    const/16 v3, 0xbb

    const-string v4, "ido"

    aput-object v4, v0, v3

    const/16 v3, 0xbc

    const-string v4, "ira"

    aput-object v4, v0, v3

    const/16 v3, 0xbd

    const-string v4, "iro"

    aput-object v4, v0, v3

    const/16 v3, 0xbe

    const-string v4, "isl"

    aput-object v4, v0, v3

    const/16 v3, 0xbf

    const-string v4, "ita"

    aput-object v4, v0, v3

    const/16 v3, 0xc0

    const-string v4, "iku"

    aput-object v4, v0, v3

    const/16 v3, 0xc1

    const-string v4, "jpn"

    aput-object v4, v0, v3

    const/16 v3, 0xc2

    const-string v4, "jbo"

    aput-object v4, v0, v3

    const/16 v3, 0xc3

    const-string v4, "jpr"

    aput-object v4, v0, v3

    const/16 v3, 0xc4

    const-string v4, "jrb"

    aput-object v4, v0, v3

    const/16 v3, 0xc5

    const-string v4, "jaw"

    aput-object v4, v0, v3

    const/16 v3, 0xc6

    const-string v4, "kat"

    aput-object v4, v0, v3

    const/16 v3, 0xc7

    const-string v4, "kaa"

    aput-object v4, v0, v3

    const/16 v3, 0xc8

    const-string v4, "kab"

    aput-object v4, v0, v3

    const/16 v3, 0xc9

    const-string v4, "kac"

    aput-object v4, v0, v3

    const/16 v3, 0xca

    const-string v4, "kam"

    aput-object v4, v0, v3

    const/16 v3, 0xcb

    const-string v4, "kar"

    aput-object v4, v0, v3

    const/16 v3, 0xcc

    const-string v4, "kaw"

    aput-object v4, v0, v3

    const/16 v3, 0xcd

    const-string v4, "kbd"

    aput-object v4, v0, v3

    const/16 v3, 0xce

    const-string v4, "kon"

    aput-object v4, v0, v3

    const/16 v3, 0xcf

    const-string v4, "kha"

    aput-object v4, v0, v3

    const/16 v3, 0xd0

    const-string v4, "khi"

    aput-object v4, v0, v3

    const/16 v3, 0xd1

    const-string v4, "kho"

    aput-object v4, v0, v3

    const/16 v3, 0xd2

    const-string v4, "kik"

    aput-object v4, v0, v3

    const/16 v3, 0xd3

    const-string v4, "kua"

    aput-object v4, v0, v3

    const/16 v3, 0xd4

    const-string v4, "kaz"

    aput-object v4, v0, v3

    const/16 v3, 0xd5

    const-string v4, "kal"

    aput-object v4, v0, v3

    const/16 v3, 0xd6

    const-string v4, "khm"

    aput-object v4, v0, v3

    const/16 v3, 0xd7

    const-string v4, "kmb"

    aput-object v4, v0, v3

    const/16 v3, 0xd8

    const-string v4, "kan"

    aput-object v4, v0, v3

    const/16 v3, 0xd9

    const-string v4, "kor"

    aput-object v4, v0, v3

    const/16 v3, 0xda

    const-string v4, "kok"

    aput-object v4, v0, v3

    const/16 v3, 0xdb

    const-string v4, "kos"

    aput-object v4, v0, v3

    const/16 v3, 0xdc

    const-string v4, "kpe"

    aput-object v4, v0, v3

    const/16 v3, 0xdd

    const-string v4, "kau"

    aput-object v4, v0, v3

    const/16 v3, 0xde

    const-string v4, "krc"

    aput-object v4, v0, v3

    const/16 v3, 0xdf

    const-string v4, "kro"

    aput-object v4, v0, v3

    const/16 v3, 0xe0

    const-string v4, "kru"

    aput-object v4, v0, v3

    const/16 v3, 0xe1

    const-string v4, "kas"

    aput-object v4, v0, v3

    const/16 v3, 0xe2

    const-string v4, "kur"

    aput-object v4, v0, v3

    const/16 v3, 0xe3

    const-string v4, "kum"

    aput-object v4, v0, v3

    const/16 v3, 0xe4

    const-string v4, "kut"

    aput-object v4, v0, v3

    const/16 v3, 0xe5

    const-string v4, "kom"

    aput-object v4, v0, v3

    const/16 v3, 0xe6

    const-string v4, "cor"

    aput-object v4, v0, v3

    const/16 v3, 0xe7

    const-string v4, "kir"

    aput-object v4, v0, v3

    const/16 v3, 0xe8

    const-string v4, "lat"

    aput-object v4, v0, v3

    const/16 v3, 0xe9

    const-string v4, "lad"

    aput-object v4, v0, v3

    const/16 v3, 0xea

    const-string v4, "lah"

    aput-object v4, v0, v3

    const/16 v3, 0xeb

    const-string v4, "lam"

    aput-object v4, v0, v3

    const/16 v3, 0xec

    const-string v4, "ltz"

    aput-object v4, v0, v3

    const/16 v3, 0xed

    const-string v4, "lez"

    aput-object v4, v0, v3

    const/16 v3, 0xee

    const-string v4, "lug"

    aput-object v4, v0, v3

    const/16 v3, 0xef

    const-string v4, "lim"

    aput-object v4, v0, v3

    const/16 v3, 0xf0

    const-string v4, "lin"

    aput-object v4, v0, v3

    const/16 v3, 0xf1

    const-string v4, "lao"

    aput-object v4, v0, v3

    const/16 v3, 0xf2

    const-string v4, "lol"

    aput-object v4, v0, v3

    const/16 v3, 0xf3

    const-string v4, "loz"

    aput-object v4, v0, v3

    const/16 v3, 0xf4

    const-string v4, "lit"

    aput-object v4, v0, v3

    const/16 v3, 0xf5

    const-string v4, "lub"

    aput-object v4, v0, v3

    const/16 v3, 0xf6

    const-string v4, "lua"

    aput-object v4, v0, v3

    const/16 v3, 0xf7

    const-string v4, "lui"

    aput-object v4, v0, v3

    const/16 v3, 0xf8

    const-string v4, "lun"

    aput-object v4, v0, v3

    const/16 v3, 0xf9

    const-string v4, "luo"

    aput-object v4, v0, v3

    const/16 v3, 0xfa

    const-string v4, "lus"

    aput-object v4, v0, v3

    const/16 v3, 0xfb

    const-string v4, "lav"

    aput-object v4, v0, v3

    const/16 v3, 0xfc

    const-string v4, "mad"

    aput-object v4, v0, v3

    const/16 v3, 0xfd

    const-string v4, "mag"

    aput-object v4, v0, v3

    const/16 v3, 0xfe

    const-string v4, "mai"

    aput-object v4, v0, v3

    const/16 v3, 0xff

    const-string v4, "mak"

    aput-object v4, v0, v3

    const/16 v3, 0x100

    const-string v4, "man"

    aput-object v4, v0, v3

    const/16 v3, 0x101

    const-string v4, "map"

    aput-object v4, v0, v3

    const/16 v3, 0x102

    const-string v4, "mas"

    aput-object v4, v0, v3

    const/16 v3, 0x103

    const-string v4, "mdf"

    aput-object v4, v0, v3

    const/16 v3, 0x104

    const-string v4, "mdr"

    aput-object v4, v0, v3

    const/16 v3, 0x105

    const-string v4, "men"

    aput-object v4, v0, v3

    const/16 v3, 0x106

    const-string v4, "mlg"

    aput-object v4, v0, v3

    const/16 v3, 0x107

    const-string v4, "mga"

    aput-object v4, v0, v3

    const/16 v3, 0x108

    const-string v4, "mah"

    aput-object v4, v0, v3

    const/16 v3, 0x109

    const-string v4, "mri"

    aput-object v4, v0, v3

    const/16 v3, 0x10a

    const-string v4, "mic"

    aput-object v4, v0, v3

    const/16 v3, 0x10b

    const-string v4, "min"

    aput-object v4, v0, v3

    const/16 v3, 0x10c

    const-string v4, "mis"

    aput-object v4, v0, v3

    const/16 v3, 0x10d

    const-string v4, "mkd"

    aput-object v4, v0, v3

    const/16 v3, 0x10e

    const-string v4, "mkh"

    aput-object v4, v0, v3

    const/16 v3, 0x10f

    const-string v4, "mal"

    aput-object v4, v0, v3

    const/16 v3, 0x110

    const-string v4, "mon"

    aput-object v4, v0, v3

    const/16 v3, 0x111

    const-string v4, "mnc"

    aput-object v4, v0, v3

    const/16 v3, 0x112

    const-string v4, "mni"

    aput-object v4, v0, v3

    const/16 v3, 0x113

    const-string v4, "mno"

    aput-object v4, v0, v3

    const/16 v3, 0x114

    const-string v4, "mol"

    aput-object v4, v0, v3

    const/16 v3, 0x115

    const-string v4, "moh"

    aput-object v4, v0, v3

    const/16 v3, 0x116

    const-string v4, "mos"

    aput-object v4, v0, v3

    const/16 v3, 0x117

    const-string v4, "mar"

    aput-object v4, v0, v3

    const/16 v3, 0x118

    const-string v4, "msa"

    aput-object v4, v0, v3

    const/16 v3, 0x119

    const-string v4, "mlt"

    aput-object v4, v0, v3

    const/16 v3, 0x11a

    const-string v4, "mul"

    aput-object v4, v0, v3

    const/16 v3, 0x11b

    const-string v4, "mun"

    aput-object v4, v0, v3

    const/16 v3, 0x11c

    const-string v4, "mus"

    aput-object v4, v0, v3

    const/16 v3, 0x11d

    const-string v4, "mwr"

    aput-object v4, v0, v3

    const/16 v3, 0x11e

    const-string v4, "mya"

    aput-object v4, v0, v3

    const/16 v3, 0x11f

    const-string v4, "myn"

    aput-object v4, v0, v3

    const/16 v3, 0x120

    const-string v4, "myv"

    aput-object v4, v0, v3

    const/16 v3, 0x121

    const-string v4, "nau"

    aput-object v4, v0, v3

    const/16 v3, 0x122

    const-string v4, "nah"

    aput-object v4, v0, v3

    const/16 v3, 0x123

    const-string v4, "nai"

    aput-object v4, v0, v3

    const/16 v3, 0x124

    const-string v4, "nap"

    aput-object v4, v0, v3

    const/16 v3, 0x125

    const-string v4, "nob"

    aput-object v4, v0, v3

    const/16 v3, 0x126

    const-string v4, "nde"

    aput-object v4, v0, v3

    const/16 v3, 0x127

    const-string v4, "nds"

    aput-object v4, v0, v3

    const/16 v3, 0x128

    const-string v4, "nep"

    aput-object v4, v0, v3

    const/16 v3, 0x129

    const-string v4, "new"

    aput-object v4, v0, v3

    const/16 v3, 0x12a

    const-string v4, "ndo"

    aput-object v4, v0, v3

    const/16 v3, 0x12b

    const-string v4, "nia"

    aput-object v4, v0, v3

    const/16 v3, 0x12c

    const-string v4, "nic"

    aput-object v4, v0, v3

    const/16 v3, 0x12d

    const-string v4, "niu"

    aput-object v4, v0, v3

    const/16 v3, 0x12e

    const-string v4, "nld"

    aput-object v4, v0, v3

    const/16 v3, 0x12f

    const-string v4, "nno"

    aput-object v4, v0, v3

    const/16 v3, 0x130

    const-string v4, "nor"

    aput-object v4, v0, v3

    const/16 v3, 0x131

    const-string v4, "nog"

    aput-object v4, v0, v3

    const/16 v3, 0x132

    const-string v4, "non"

    aput-object v4, v0, v3

    const/16 v3, 0x133

    const-string v4, "nbl"

    aput-object v4, v0, v3

    const/16 v3, 0x134

    const-string v4, "nso"

    aput-object v4, v0, v3

    const/16 v3, 0x135

    const-string v4, "nub"

    aput-object v4, v0, v3

    const/16 v3, 0x136

    const-string v4, "nav"

    aput-object v4, v0, v3

    const/16 v3, 0x137

    const-string v4, "nwc"

    aput-object v4, v0, v3

    const/16 v3, 0x138

    const-string v4, "nya"

    aput-object v4, v0, v3

    const/16 v3, 0x139

    const-string v4, "nym"

    aput-object v4, v0, v3

    const/16 v3, 0x13a

    const-string v4, "nyn"

    aput-object v4, v0, v3

    const/16 v3, 0x13b

    const-string v4, "nyo"

    aput-object v4, v0, v3

    const/16 v3, 0x13c

    const-string v4, "nzi"

    aput-object v4, v0, v3

    const/16 v3, 0x13d

    const-string v4, "oci"

    aput-object v4, v0, v3

    const/16 v3, 0x13e

    const-string v4, "oji"

    aput-object v4, v0, v3

    const/16 v3, 0x13f

    const-string v4, "orm"

    aput-object v4, v0, v3

    const/16 v3, 0x140

    const-string v4, "ori"

    aput-object v4, v0, v3

    const/16 v3, 0x141

    const-string v4, "oss"

    aput-object v4, v0, v3

    const/16 v3, 0x142

    const-string v4, "osa"

    aput-object v4, v0, v3

    const/16 v3, 0x143

    const-string v4, "ota"

    aput-object v4, v0, v3

    const/16 v3, 0x144

    const-string v4, "oto"

    aput-object v4, v0, v3

    const/16 v3, 0x145

    const-string v4, "pan"

    aput-object v4, v0, v3

    const/16 v3, 0x146

    const-string v4, "paa"

    aput-object v4, v0, v3

    const/16 v3, 0x147

    const-string v4, "pag"

    aput-object v4, v0, v3

    const/16 v3, 0x148

    const-string v4, "pal"

    aput-object v4, v0, v3

    const/16 v3, 0x149

    const-string v4, "pam"

    aput-object v4, v0, v3

    const/16 v3, 0x14a

    const-string v4, "pap"

    aput-object v4, v0, v3

    const/16 v3, 0x14b

    const-string v4, "pau"

    aput-object v4, v0, v3

    const/16 v3, 0x14c

    const-string v4, "peo"

    aput-object v4, v0, v3

    const/16 v3, 0x14d

    const-string v4, "phi"

    aput-object v4, v0, v3

    const/16 v3, 0x14e

    const-string v4, "phn"

    aput-object v4, v0, v3

    const/16 v3, 0x14f

    const-string v4, "pli"

    aput-object v4, v0, v3

    const/16 v3, 0x150

    const-string v4, "pol"

    aput-object v4, v0, v3

    const/16 v3, 0x151

    const-string v4, "pon"

    aput-object v4, v0, v3

    const/16 v3, 0x152

    const-string v4, "pra"

    aput-object v4, v0, v3

    const/16 v3, 0x153

    const-string v4, "pro"

    aput-object v4, v0, v3

    const/16 v3, 0x154

    const-string v4, "pus"

    aput-object v4, v0, v3

    const/16 v3, 0x155

    const-string v4, "por"

    aput-object v4, v0, v3

    const/16 v3, 0x156

    const-string v4, "que"

    aput-object v4, v0, v3

    const/16 v3, 0x157

    const-string v4, "raj"

    aput-object v4, v0, v3

    const/16 v3, 0x158

    const-string v4, "rap"

    aput-object v4, v0, v3

    const/16 v3, 0x159

    const-string v4, "rar"

    aput-object v4, v0, v3

    const/16 v3, 0x15a

    const-string v4, "roh"

    aput-object v4, v0, v3

    const/16 v3, 0x15b

    const-string v4, "run"

    aput-object v4, v0, v3

    const/16 v3, 0x15c

    const-string v4, "ron"

    aput-object v4, v0, v3

    const/16 v3, 0x15d

    const-string v4, "roa"

    aput-object v4, v0, v3

    const/16 v3, 0x15e

    const-string v4, "rom"

    aput-object v4, v0, v3

    const/16 v3, 0x15f

    const-string v4, "rus"

    aput-object v4, v0, v3

    const/16 v3, 0x160

    const-string v4, "rup"

    aput-object v4, v0, v3

    const/16 v3, 0x161

    const-string v4, "kin"

    aput-object v4, v0, v3

    const/16 v3, 0x162

    const-string v4, "san"

    aput-object v4, v0, v3

    const/16 v3, 0x163

    const-string v4, "sad"

    aput-object v4, v0, v3

    const/16 v3, 0x164

    const-string v4, "sah"

    aput-object v4, v0, v3

    const/16 v3, 0x165

    const-string v4, "sai"

    aput-object v4, v0, v3

    const/16 v3, 0x166

    const-string v4, "sal"

    aput-object v4, v0, v3

    const/16 v3, 0x167

    const-string v4, "sam"

    aput-object v4, v0, v3

    const/16 v3, 0x168

    const-string v4, "sas"

    aput-object v4, v0, v3

    const/16 v3, 0x169

    const-string v4, "sat"

    aput-object v4, v0, v3

    const/16 v3, 0x16a

    const-string/jumbo v4, "srd"

    aput-object v4, v0, v3

    const/16 v3, 0x16b

    const-string v4, "sco"

    aput-object v4, v0, v3

    const/16 v3, 0x16c

    const-string/jumbo v4, "snd"

    aput-object v4, v0, v3

    const/16 v3, 0x16d

    const-string/jumbo v4, "sme"

    aput-object v4, v0, v3

    const/16 v3, 0x16e

    const-string v4, "sel"

    aput-object v4, v0, v3

    const/16 v3, 0x16f

    const-string v4, "sem"

    aput-object v4, v0, v3

    const/16 v3, 0x170

    const-string v4, "sag"

    aput-object v4, v0, v3

    const/16 v3, 0x171

    const-string/jumbo v4, "sga"

    aput-object v4, v0, v3

    const/16 v3, 0x172

    const-string/jumbo v4, "sgn"

    aput-object v4, v0, v3

    const/16 v3, 0x173

    const-string/jumbo v4, "shn"

    aput-object v4, v0, v3

    const/16 v3, 0x174

    const-string/jumbo v4, "sin"

    aput-object v4, v0, v3

    const/16 v3, 0x175

    const-string/jumbo v4, "sid"

    aput-object v4, v0, v3

    const/16 v3, 0x176

    const-string/jumbo v4, "sio"

    aput-object v4, v0, v3

    const/16 v3, 0x177

    const-string/jumbo v4, "sit"

    aput-object v4, v0, v3

    const/16 v3, 0x178

    const-string/jumbo v4, "slk"

    aput-object v4, v0, v3

    const/16 v3, 0x179

    const-string/jumbo v4, "slv"

    aput-object v4, v0, v3

    const/16 v3, 0x17a

    const-string/jumbo v4, "sla"

    aput-object v4, v0, v3

    const/16 v3, 0x17b

    const-string/jumbo v4, "smo"

    aput-object v4, v0, v3

    const/16 v3, 0x17c

    const-string/jumbo v4, "sma"

    aput-object v4, v0, v3

    const/16 v3, 0x17d

    const-string/jumbo v4, "smi"

    aput-object v4, v0, v3

    const/16 v3, 0x17e

    const-string/jumbo v4, "smj"

    aput-object v4, v0, v3

    const/16 v3, 0x17f

    const-string/jumbo v4, "smn"

    aput-object v4, v0, v3

    const/16 v3, 0x180

    const-string/jumbo v4, "sms"

    aput-object v4, v0, v3

    const/16 v3, 0x181

    const-string/jumbo v4, "sna"

    aput-object v4, v0, v3

    const/16 v3, 0x182

    const-string/jumbo v4, "snk"

    aput-object v4, v0, v3

    const/16 v3, 0x183

    const-string/jumbo v4, "som"

    aput-object v4, v0, v3

    const/16 v3, 0x184

    const-string/jumbo v4, "sog"

    aput-object v4, v0, v3

    const/16 v3, 0x185

    const-string/jumbo v4, "son"

    aput-object v4, v0, v3

    const/16 v3, 0x186

    const-string/jumbo v4, "sqi"

    aput-object v4, v0, v3

    const/16 v3, 0x187

    const-string/jumbo v4, "srp"

    aput-object v4, v0, v3

    const/16 v3, 0x188

    const-string/jumbo v4, "srr"

    aput-object v4, v0, v3

    const/16 v3, 0x189

    const-string/jumbo v4, "ssw"

    aput-object v4, v0, v3

    const/16 v3, 0x18a

    const-string/jumbo v4, "ssa"

    aput-object v4, v0, v3

    const/16 v3, 0x18b

    const-string/jumbo v4, "sot"

    aput-object v4, v0, v3

    const/16 v3, 0x18c

    const-string/jumbo v4, "sun"

    aput-object v4, v0, v3

    const/16 v3, 0x18d

    const-string/jumbo v4, "suk"

    aput-object v4, v0, v3

    const/16 v3, 0x18e

    const-string/jumbo v4, "sus"

    aput-object v4, v0, v3

    const/16 v3, 0x18f

    const-string/jumbo v4, "sux"

    aput-object v4, v0, v3

    const/16 v3, 0x190

    const-string/jumbo v4, "swe"

    aput-object v4, v0, v3

    const/16 v3, 0x191

    const-string/jumbo v4, "swa"

    aput-object v4, v0, v3

    const/16 v3, 0x192

    const-string/jumbo v4, "syr"

    aput-object v4, v0, v3

    const/16 v3, 0x193

    const-string/jumbo v4, "tam"

    aput-object v4, v0, v3

    const/16 v3, 0x194

    const-string/jumbo v4, "tai"

    aput-object v4, v0, v3

    const/16 v3, 0x195

    const-string/jumbo v4, "tel"

    aput-object v4, v0, v3

    const/16 v3, 0x196

    const-string/jumbo v4, "tem"

    aput-object v4, v0, v3

    const/16 v3, 0x197

    const-string/jumbo v4, "ter"

    aput-object v4, v0, v3

    const/16 v3, 0x198

    const-string/jumbo v4, "tet"

    aput-object v4, v0, v3

    const/16 v3, 0x199

    const-string/jumbo v4, "tgk"

    aput-object v4, v0, v3

    const/16 v3, 0x19a

    const-string/jumbo v4, "tha"

    aput-object v4, v0, v3

    const/16 v3, 0x19b

    const-string/jumbo v4, "tir"

    aput-object v4, v0, v3

    const/16 v3, 0x19c

    const-string/jumbo v4, "tig"

    aput-object v4, v0, v3

    const/16 v3, 0x19d

    const-string/jumbo v4, "tiv"

    aput-object v4, v0, v3

    const/16 v3, 0x19e

    const-string/jumbo v4, "tuk"

    aput-object v4, v0, v3

    const/16 v3, 0x19f

    const-string/jumbo v4, "tkl"

    aput-object v4, v0, v3

    const/16 v3, 0x1a0

    const-string/jumbo v4, "tgl"

    aput-object v4, v0, v3

    const/16 v3, 0x1a1

    const-string/jumbo v4, "tlh"

    aput-object v4, v0, v3

    const/16 v3, 0x1a2

    const-string/jumbo v4, "tli"

    aput-object v4, v0, v3

    const/16 v3, 0x1a3

    const-string/jumbo v4, "tmh"

    aput-object v4, v0, v3

    const/16 v3, 0x1a4

    const-string/jumbo v4, "tsn"

    aput-object v4, v0, v3

    const/16 v3, 0x1a5

    const-string/jumbo v4, "ton"

    aput-object v4, v0, v3

    const/16 v3, 0x1a6

    const-string/jumbo v4, "tog"

    aput-object v4, v0, v3

    const/16 v3, 0x1a7

    const-string/jumbo v4, "tpi"

    aput-object v4, v0, v3

    const/16 v3, 0x1a8

    const-string/jumbo v4, "tur"

    aput-object v4, v0, v3

    const/16 v3, 0x1a9

    const-string/jumbo v4, "tso"

    aput-object v4, v0, v3

    const/16 v3, 0x1aa

    const-string/jumbo v4, "tsi"

    aput-object v4, v0, v3

    const/16 v3, 0x1ab

    const-string/jumbo v4, "tat"

    aput-object v4, v0, v3

    const/16 v3, 0x1ac

    const-string/jumbo v4, "tum"

    aput-object v4, v0, v3

    const/16 v3, 0x1ad

    const-string/jumbo v4, "tup"

    aput-object v4, v0, v3

    const/16 v3, 0x1ae

    const-string/jumbo v4, "tut"

    aput-object v4, v0, v3

    const/16 v3, 0x1af

    const-string/jumbo v4, "tvl"

    aput-object v4, v0, v3

    const/16 v3, 0x1b0

    const-string/jumbo v4, "twi"

    aput-object v4, v0, v3

    const/16 v3, 0x1b1

    const-string/jumbo v4, "tah"

    aput-object v4, v0, v3

    const/16 v3, 0x1b2

    const-string/jumbo v4, "tyv"

    aput-object v4, v0, v3

    const/16 v3, 0x1b3

    const-string/jumbo v4, "udm"

    aput-object v4, v0, v3

    const/16 v3, 0x1b4

    const-string/jumbo v4, "uig"

    aput-object v4, v0, v3

    const/16 v3, 0x1b5

    const-string/jumbo v4, "uga"

    aput-object v4, v0, v3

    const/16 v3, 0x1b6

    const-string/jumbo v4, "ukr"

    aput-object v4, v0, v3

    const/16 v3, 0x1b7

    const-string/jumbo v4, "umb"

    aput-object v4, v0, v3

    const/16 v3, 0x1b8

    const-string/jumbo v4, "und"

    aput-object v4, v0, v3

    const/16 v3, 0x1b9

    const-string/jumbo v4, "urd"

    aput-object v4, v0, v3

    const/16 v3, 0x1ba

    const-string/jumbo v4, "uzb"

    aput-object v4, v0, v3

    const/16 v3, 0x1bb

    const-string/jumbo v4, "vai"

    aput-object v4, v0, v3

    const/16 v3, 0x1bc

    const-string/jumbo v4, "ven"

    aput-object v4, v0, v3

    const/16 v3, 0x1bd

    const-string/jumbo v4, "vie"

    aput-object v4, v0, v3

    const/16 v3, 0x1be

    const-string/jumbo v4, "vol"

    aput-object v4, v0, v3

    const/16 v3, 0x1bf

    const-string/jumbo v4, "vot"

    aput-object v4, v0, v3

    const/16 v3, 0x1c0

    const-string/jumbo v4, "wln"

    aput-object v4, v0, v3

    const/16 v3, 0x1c1

    const-string/jumbo v4, "wak"

    aput-object v4, v0, v3

    const/16 v3, 0x1c2

    const-string/jumbo v4, "wal"

    aput-object v4, v0, v3

    const/16 v3, 0x1c3

    const-string/jumbo v4, "war"

    aput-object v4, v0, v3

    const/16 v3, 0x1c4

    const-string/jumbo v4, "was"

    aput-object v4, v0, v3

    const/16 v3, 0x1c5

    const-string/jumbo v4, "wen"

    aput-object v4, v0, v3

    const/16 v3, 0x1c6

    const-string/jumbo v4, "wol"

    aput-object v4, v0, v3

    const/16 v3, 0x1c7

    const-string/jumbo v4, "xal"

    aput-object v4, v0, v3

    const/16 v3, 0x1c8

    const-string/jumbo v4, "xho"

    aput-object v4, v0, v3

    const/16 v3, 0x1c9

    const-string/jumbo v4, "yao"

    aput-object v4, v0, v3

    const/16 v3, 0x1ca

    const-string/jumbo v4, "yap"

    aput-object v4, v0, v3

    const/16 v3, 0x1cb

    const-string/jumbo v4, "yid"

    aput-object v4, v0, v3

    const/16 v3, 0x1cc

    const-string/jumbo v4, "yor"

    aput-object v4, v0, v3

    const/16 v3, 0x1cd

    const-string/jumbo v4, "ypk"

    aput-object v4, v0, v3

    const/16 v3, 0x1ce

    const-string/jumbo v4, "zha"

    aput-object v4, v0, v3

    const/16 v3, 0x1cf

    const-string/jumbo v4, "zap"

    aput-object v4, v0, v3

    const/16 v3, 0x1d0

    const-string/jumbo v4, "zen"

    aput-object v4, v0, v3

    const/16 v3, 0x1d1

    const-string/jumbo v4, "zho"

    aput-object v4, v0, v3

    const/16 v3, 0x1d2

    const-string/jumbo v4, "znd"

    aput-object v4, v0, v3

    const/16 v3, 0x1d3

    const-string/jumbo v4, "zul"

    aput-object v4, v0, v3

    const/16 v3, 0x1d4

    const-string/jumbo v4, "zun"

    aput-object v4, v0, v3

    const-string v3, "ind"

    const-string v4, "heb"

    const-string/jumbo v5, "yid"

    const-string v6, "jaw"

    const-string/jumbo v7, "srp"

    .line 351
    filled-new-array {v3, v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v3

    .line 356
    const-class v4, Lcom/ibm/icu/util/ULocale;

    monitor-enter v4

    .line 357
    :try_start_0
    sget-object v5, Lcom/ibm/icu/impl/LocaleIDs;->_languages:[Ljava/lang/String;

    if-nez v5, :cond_0

    .line 358
    sput-object v1, Lcom/ibm/icu/impl/LocaleIDs;->_languages:[Ljava/lang/String;

    .line 359
    sput-object v2, Lcom/ibm/icu/impl/LocaleIDs;->_replacementLanguages:[Ljava/lang/String;

    .line 360
    sput-object v24, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteLanguages:[Ljava/lang/String;

    .line 361
    sput-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_languages3:[Ljava/lang/String;

    .line 362
    sput-object v3, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteLanguages3:[Ljava/lang/String;

    .line 364
    :cond_0
    monitor-exit v4

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method public static threeToTwoLetterLanguage(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 91
    invoke-static {}, Lcom/ibm/icu/impl/LocaleIDs;->initLanguageTables()V

    .line 94
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_languages3:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 96
    sget-object p0, Lcom/ibm/icu/impl/LocaleIDs;->_languages:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0

    .line 99
    :cond_0
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteLanguages3:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    .line 101
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteLanguages:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static threeToTwoLetterRegion(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 108
    invoke-static {}, Lcom/ibm/icu/impl/LocaleIDs;->initCountryTables()V

    .line 111
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_countries3:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 113
    sget-object p0, Lcom/ibm/icu/impl/LocaleIDs;->_countries:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0

    .line 116
    :cond_0
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteCountries3:[Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/ibm/icu/impl/LocaleIDs;->findIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    .line 118
    sget-object v0, Lcom/ibm/icu/impl/LocaleIDs;->_obsoleteCountries:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
