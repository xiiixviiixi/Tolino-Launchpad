.class Lcom/ibm/icu/text/RBBITableBuilder;
.super Ljava/lang/Object;
.source "RBBITableBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;
    }
.end annotation


# instance fields
.field private fDStates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

.field private fRootIx:I


# direct methods
.method constructor <init>(Lcom/ibm/icu/text/RBBIRuleBuilder;I)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput p2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    .line 81
    iput-object p1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    .line 82
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    return-void
.end method


# virtual methods
.method bofFixup()V
    .locals 6

    .line 472
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    .line 473
    iget v1, v0, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    if-ne v1, v4, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    .line 474
    iget v1, v0, Lcom/ibm/icu/text/RBBINode;->fVal:I

    const/4 v5, 0x2

    if-ne v1, v5, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-static {v2}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    .line 481
    iget-object v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v1, v1, v2

    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    .line 482
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ibm/icu/text/RBBINode;

    .line 483
    iget v3, v2, Lcom/ibm/icu/text/RBBINode;->fType:I

    if-eq v3, v4, :cond_3

    goto :goto_2

    .line 487
    :cond_3
    iget v3, v2, Lcom/ibm/icu/text/RBBINode;->fVal:I

    iget v5, v0, Lcom/ibm/icu/text/RBBINode;->fVal:I

    if-ne v3, v5, :cond_2

    .line 493
    iget-object v3, v0, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    iget-object v2, v2, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    :cond_4
    return-void
.end method

.method build()V
    .locals 6

    .line 97
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    return-void

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    iget-object v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v2, v2, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lcom/ibm/icu/text/RBBINode;->flattenVariables()Lcom/ibm/icu/text/RBBINode;

    move-result-object v2

    aput-object v2, v0, v1

    .line 106
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const-string v2, "ftree"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    .line 107
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "Parse tree after flattening variable references."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v2

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/RBBINode;->printTree(Z)V

    .line 117
    :cond_1
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v0}, Lcom/ibm/icu/text/RBBISetBuilder;->sawBOF()Z

    move-result v0

    const/16 v2, 0x8

    if-eqz v0, :cond_2

    .line 118
    new-instance v0, Lcom/ibm/icu/text/RBBINode;

    invoke-direct {v0, v2}, Lcom/ibm/icu/text/RBBINode;-><init>(I)V

    .line 119
    new-instance v3, Lcom/ibm/icu/text/RBBINode;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Lcom/ibm/icu/text/RBBINode;-><init>(I)V

    .line 120
    iput-object v3, v0, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    .line 121
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v4, v4, v5

    iput-object v4, v0, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    .line 122
    iput-object v0, v3, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    const/4 v4, 0x2

    .line 123
    iput v4, v3, Lcom/ibm/icu/text/RBBINode;->fVal:I

    .line 124
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v3, v3, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aput-object v0, v3, v4

    .line 132
    :cond_2
    new-instance v0, Lcom/ibm/icu/text/RBBINode;

    invoke-direct {v0, v2}, Lcom/ibm/icu/text/RBBINode;-><init>(I)V

    .line 133
    iget-object v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v2, v2, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v2, v2, v3

    iput-object v2, v0, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    .line 134
    iget-object v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v2, v2, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v2, v2, v3

    iput-object v0, v2, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    .line 135
    new-instance v2, Lcom/ibm/icu/text/RBBINode;

    const/4 v3, 0x6

    invoke-direct {v2, v3}, Lcom/ibm/icu/text/RBBINode;-><init>(I)V

    iput-object v2, v0, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    .line 136
    iget-object v2, v0, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iput-object v0, v2, Lcom/ibm/icu/text/RBBINode;->fParent:Lcom/ibm/icu/text/RBBINode;

    .line 137
    iget-object v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v2, v2, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aput-object v0, v2, v3

    .line 143
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/ibm/icu/text/RBBINode;->flattenSets()V

    .line 144
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const-string/jumbo v2, "stree"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_3

    .line 145
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "Parse tree after flattening Unicode Set references."

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 146
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v2

    invoke-virtual {v0, v1}, Lcom/ibm/icu/text/RBBINode;->printTree(Z)V

    .line 157
    :cond_3
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcNullable(Lcom/ibm/icu/text/RBBINode;)V

    .line 158
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcFirstPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 159
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcLastPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 160
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcFollowPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 161
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const-string v1, "pos"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_4

    .line 162
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 163
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->printPosSets(Lcom/ibm/icu/text/RBBINode;)V

    .line 169
    :cond_4
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fChainRules:Z

    if-eqz v0, :cond_5

    .line 170
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcChainedFollowPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 176
    :cond_5
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v0}, Lcom/ibm/icu/text/RBBISetBuilder;->sawBOF()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 177
    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBITableBuilder;->bofFixup()V

    .line 183
    :cond_6
    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBITableBuilder;->buildStateTable()V

    .line 184
    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBITableBuilder;->flagAcceptingStates()V

    .line 185
    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBITableBuilder;->flagLookAheadStates()V

    .line 186
    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBITableBuilder;->flagTaggedStates()V

    .line 193
    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBITableBuilder;->mergeRuleStatusVals()V

    .line 195
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fDebugEnv:Ljava/lang/String;

    const-string/jumbo v1, "states"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_7

    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBITableBuilder;->printStates()V

    :cond_7
    return-void
.end method

.method buildStateTable()V
    .locals 10

    .line 510
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v0}, Lcom/ibm/icu/text/RBBISetBuilder;->getNumCharCategories()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 511
    new-instance v2, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    invoke-direct {v2, v0}, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;-><init>(I)V

    .line 512
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    new-instance v2, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    invoke-direct {v2, v0}, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;-><init>(I)V

    .line 517
    iget-object v3, v2, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fPositions:Ljava/util/Set;

    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v4, v4, v5

    iget-object v4, v4, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v3, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 518
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 v2, 0x1

    .line 524
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-ge v2, v3, :cond_2

    .line 525
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    .line 526
    iget-boolean v5, v3, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fMarked:Z

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    move-object v3, v4

    :goto_1
    if-nez v3, :cond_3

    return-void

    .line 536
    :cond_3
    iput-boolean v1, v3, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fMarked:Z

    const/4 v2, 0x1

    :goto_2
    if-gt v2, v0, :cond_0

    .line 545
    iget-object v5, v3, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fPositions:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v6, v4

    :cond_4
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ibm/icu/text/RBBINode;

    .line 546
    iget v8, v7, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_4

    iget v8, v7, Lcom/ibm/icu/text/RBBINode;->fVal:I

    if-ne v8, v2, :cond_4

    if-nez v6, :cond_5

    .line 548
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 550
    :cond_5
    iget-object v7, v7, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    invoke-interface {v6, v7}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_3

    :cond_6
    if-eqz v6, :cond_b

    .line 558
    invoke-interface {v6}, Ljava/util/Set;->size()I

    move-result v5

    const/4 v7, 0x0

    if-lez v5, :cond_7

    const/4 v5, 0x1

    goto :goto_4

    :cond_7
    const/4 v5, 0x0

    :goto_4
    invoke-static {v5}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    const/4 v5, 0x0

    .line 560
    :goto_5
    iget-object v8, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_9

    .line 562
    iget-object v8, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    .line 563
    iget-object v9, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fPositions:Ljava/util/Set;

    invoke-virtual {v6, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 564
    iget-object v6, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fPositions:Ljava/util/Set;

    const/4 v7, 0x1

    goto :goto_6

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_9
    const/4 v5, 0x0

    :goto_6
    if-nez v7, :cond_a

    .line 574
    new-instance v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    invoke-direct {v5, v0}, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;-><init>(I)V

    .line 575
    iput-object v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fPositions:Ljava/util/Set;

    .line 576
    iget-object v6, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 577
    iget-object v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v1

    .line 581
    :cond_a
    iget-object v6, v3, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fDtran:[I

    aput v5, v6, v2

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method calcChainedFollowPos(Lcom/ibm/icu/text/RBBINode;)V
    .locals 8

    .line 373
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 374
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x6

    .line 377
    invoke-virtual {p1, v0, v2}, Lcom/ibm/icu/text/RBBINode;->findNodes(Ljava/util/List;I)V

    const/4 v2, 0x3

    .line 380
    invoke-virtual {p1, v1, v2}, Lcom/ibm/icu/text/RBBINode;->findNodes(Ljava/util/List;I)V

    .line 386
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v3, v3, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v3}, Lcom/ibm/icu/text/RBBISetBuilder;->sawBOF()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 387
    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    :cond_0
    if-eqz p1, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 389
    :goto_0
    invoke-static {v3}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    .line 390
    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    .line 394
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/RBBINode;

    const/4 v4, 0x0

    .line 399
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ibm/icu/text/RBBINode;

    .line 400
    iget-object v7, v3, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    :cond_4
    move-object v3, v4

    :goto_2
    if-nez v3, :cond_5

    goto :goto_1

    .line 416
    :cond_5
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-boolean v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fLBCMNoChain:Z

    if-eqz v4, :cond_6

    .line 417
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    iget v5, v3, Lcom/ibm/icu/text/RBBINode;->fVal:I

    invoke-virtual {v4, v5}, Lcom/ibm/icu/text/RBBISetBuilder;->getFirstChar(I)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_6

    const/16 v5, 0x1008

    .line 420
    invoke-static {v4, v5}, Lcom/ibm/icu/lang/UCharacter;->getIntPropertyValue(II)I

    move-result v4

    const/16 v5, 0x9

    if-ne v4, v5, :cond_6

    goto :goto_1

    .line 430
    :cond_6
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ibm/icu/text/RBBINode;

    .line 431
    iget v6, v5, Lcom/ibm/icu/text/RBBINode;->fType:I

    if-eq v6, v2, :cond_8

    goto :goto_3

    .line 435
    :cond_8
    iget v6, v3, Lcom/ibm/icu/text/RBBINode;->fVal:I

    iget v7, v5, Lcom/ibm/icu/text/RBBINode;->fVal:I

    if-ne v6, v7, :cond_7

    .line 443
    iget-object v6, v3, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    iget-object v5, v5, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_3

    :cond_9
    return-void
.end method

.method calcFirstPos(Lcom/ibm/icu/text/RBBINode;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 256
    :cond_0
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_6

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_6

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    goto :goto_1

    .line 267
    :cond_1
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcFirstPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 268
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcFirstPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 271
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_2

    .line 272
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    iget-object v1, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 273
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 275
    :cond_2
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_3

    .line 276
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    iget-object v1, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 277
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    if-eqz v0, :cond_5

    .line 278
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 281
    :cond_3
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0xa

    if-eq v0, v1, :cond_4

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0xc

    if-eq v0, v1, :cond_4

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_5

    .line 284
    :cond_4
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_5
    :goto_0
    return-void

    .line 261
    :cond_6
    :goto_1
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method calcFollowPos(Lcom/ibm/icu/text/RBBINode;)V
    .locals 3

    if-eqz p1, :cond_3

    .line 339
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    goto :goto_2

    .line 345
    :cond_0
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcFollowPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 346
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcFollowPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 349
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_1

    .line 350
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/RBBINode;

    .line 351
    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    iget-object v2, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v2, v2, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 356
    :cond_1
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0xa

    if-eq v0, v1, :cond_2

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_3

    .line 358
    :cond_2
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ibm/icu/text/RBBINode;

    .line 359
    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    iget-object v2, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_3
    :goto_2
    return-void
.end method

.method calcLastPos(Lcom/ibm/icu/text/RBBINode;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 299
    :cond_0
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_6

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_6

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    goto :goto_1

    .line 310
    :cond_1
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcLastPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 311
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcLastPos(Lcom/ibm/icu/text/RBBINode;)V

    .line 314
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_2

    .line 315
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    iget-object v1, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 316
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 318
    :cond_2
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_3

    .line 319
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    iget-object v1, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 320
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    if-eqz v0, :cond_5

    .line 321
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 324
    :cond_3
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0xa

    if-eq v0, v1, :cond_4

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0xc

    if-eq v0, v1, :cond_4

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_5

    .line 327
    :cond_4
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_5
    :goto_0
    return-void

    .line 304
    :cond_6
    :goto_1
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method calcNullable(Lcom/ibm/icu/text/RBBINode;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 209
    :cond_0
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v2, 0x6

    if-ne v0, v2, :cond_1

    goto :goto_3

    .line 216
    :cond_1
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v2, 0x4

    const/4 v3, 0x1

    if-eq v0, v2, :cond_a

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_2

    goto :goto_2

    .line 226
    :cond_2
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcNullable(Lcom/ibm/icu/text/RBBINode;)V

    .line 227
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->calcNullable(Lcom/ibm/icu/text/RBBINode;)V

    .line 230
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v2, 0x9

    if-ne v0, v2, :cond_5

    .line 231
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    if-nez v0, :cond_3

    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    if-eqz v0, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    iput-boolean v1, p1, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    goto :goto_1

    .line 233
    :cond_5
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_7

    .line 234
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    iget-boolean v0, v0, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    if-eqz v0, :cond_6

    const/4 v1, 0x1

    :cond_6
    iput-boolean v1, p1, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    goto :goto_1

    .line 236
    :cond_7
    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v2, 0xa

    if-eq v0, v2, :cond_9

    iget v0, p1, Lcom/ibm/icu/text/RBBINode;->fType:I

    const/16 v2, 0xc

    if-ne v0, v2, :cond_8

    goto :goto_0

    .line 240
    :cond_8
    iput-boolean v1, p1, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    goto :goto_1

    .line 237
    :cond_9
    :goto_0
    iput-boolean v3, p1, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    :goto_1
    return-void

    .line 219
    :cond_a
    :goto_2
    iput-boolean v3, p1, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    return-void

    .line 212
    :cond_b
    :goto_3
    iput-boolean v1, p1, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    return-void
.end method

.method exportTable()[S
    .locals 13

    .line 868
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [S

    return-object v0

    .line 872
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v0}, Lcom/ibm/icu/text/RBBISetBuilder;->getNumCharCategories()I

    move-result v0

    const/16 v2, 0x7fff

    const/4 v3, 0x1

    if-ge v0, v2, :cond_1

    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    .line 875
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 879
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v4}, Lcom/ibm/icu/text/RBBISetBuilder;->getNumCharCategories()I

    move-result v4

    const/4 v5, 0x4

    add-int/2addr v4, v5

    .line 880
    invoke-virtual {p0}, Lcom/ibm/icu/text/RBBITableBuilder;->getTableSize()I

    move-result v6

    const/4 v7, 0x2

    div-int/2addr v6, v7

    .line 883
    new-array v6, v6, [S

    ushr-int/lit8 v8, v0, 0x10

    int-to-short v8, v8

    .line 890
    aput-short v8, v6, v1

    const v8, 0xffff

    and-int v9, v0, v8

    int-to-short v9, v9

    .line 891
    aput-short v9, v6, v3

    ushr-int/lit8 v9, v4, 0x10

    int-to-short v9, v9

    .line 894
    aput-short v9, v6, v7

    const/4 v7, 0x3

    and-int v9, v4, v8

    int-to-short v9, v9

    .line 895
    aput-short v9, v6, v7

    .line 899
    iget-object v7, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-boolean v7, v7, Lcom/ibm/icu/text/RBBIRuleBuilder;->fLookAheadHardBreak:Z

    if-eqz v7, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    .line 902
    :goto_1
    iget-object v9, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v9, v9, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v9}, Lcom/ibm/icu/text/RBBISetBuilder;->sawBOF()Z

    move-result v9

    if-eqz v9, :cond_3

    or-int/lit8 v7, v7, 0x2

    :cond_3
    ushr-int/lit8 v9, v7, 0x10

    int-to-short v9, v9

    .line 905
    aput-short v9, v6, v5

    const/4 v5, 0x5

    and-int/2addr v7, v8

    int-to-short v7, v7

    .line 906
    aput-short v7, v6, v5

    .line 908
    iget-object v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v5, v5, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v5}, Lcom/ibm/icu/text/RBBISetBuilder;->getNumCharCategories()I

    move-result v5

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v0, :cond_7

    .line 910
    iget-object v8, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    mul-int v9, v7, v4

    add-int/lit8 v9, v9, 0x8

    .line 912
    iget v10, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    const/16 v11, -0x8000

    if-ge v11, v10, :cond_4

    iget v10, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    if-gt v10, v2, :cond_4

    const/4 v10, 0x1

    goto :goto_3

    :cond_4
    const/4 v10, 0x0

    :goto_3
    invoke-static {v10}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    .line 913
    iget v10, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fLookAhead:I

    if-ge v11, v10, :cond_5

    iget v10, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fLookAhead:I

    if-gt v10, v2, :cond_5

    const/4 v10, 0x1

    goto :goto_4

    :cond_5
    const/4 v10, 0x0

    :goto_4
    invoke-static {v10}, Lcom/ibm/icu/impl/Assert;->assrt(Z)V

    add-int/lit8 v10, v9, 0x0

    .line 914
    iget v11, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    int-to-short v11, v11

    aput-short v11, v6, v10

    add-int/lit8 v10, v9, 0x1

    .line 915
    iget v11, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fLookAhead:I

    int-to-short v11, v11

    aput-short v11, v6, v10

    add-int/lit8 v10, v9, 0x2

    .line 916
    iget v11, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fTagsIdx:I

    int-to-short v11, v11

    aput-short v11, v6, v10

    const/4 v10, 0x0

    :goto_5
    if-ge v10, v5, :cond_6

    add-int/lit8 v11, v9, 0x4

    add-int/2addr v11, v10

    .line 918
    iget-object v12, v8, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fDtran:[I

    aget v12, v12, v10

    int-to-short v12, v12

    aput-short v12, v6, v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_7
    return-object v6
.end method

.method flagAcceptingStates()V
    .locals 8

    .line 599
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 604
    iget-object v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v1, v1, v2

    const/4 v2, 0x6

    invoke-virtual {v1, v0, v2}, Lcom/ibm/icu/text/RBBINode;->findNodes(Ljava/util/List;I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 606
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 607
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/RBBINode;

    const/4 v4, 0x0

    .line 608
    :goto_1
    iget-object v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 609
    iget-object v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    .line 611
    iget-object v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fPositions:Ljava/util/Set;

    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 616
    iget v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    const/4 v7, -0x1

    if-nez v6, :cond_0

    .line 618
    iget v6, v3, Lcom/ibm/icu/text/RBBINode;->fVal:I

    iput v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    .line 619
    iget v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    if-nez v6, :cond_0

    .line 620
    iput v7, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    .line 623
    :cond_0
    iget v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    if-ne v6, v7, :cond_1

    iget v6, v3, Lcom/ibm/icu/text/RBBINode;->fVal:I

    if-eqz v6, :cond_1

    .line 627
    iget v6, v3, Lcom/ibm/icu/text/RBBINode;->fVal:I

    iput v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    .line 634
    :cond_1
    iget-boolean v6, v3, Lcom/ibm/icu/text/RBBINode;->fLookAheadEnd:Z

    if-eqz v6, :cond_2

    .line 638
    iget v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    iput v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fLookAhead:I

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method flagLookAheadStates()V
    .locals 7

    .line 652
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 657
    iget-object v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v1, v1, v2

    const/4 v2, 0x4

    invoke-virtual {v1, v0, v2}, Lcom/ibm/icu/text/RBBINode;->findNodes(Ljava/util/List;I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 658
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 659
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/RBBINode;

    const/4 v4, 0x0

    .line 661
    :goto_1
    iget-object v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 662
    iget-object v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    .line 663
    iget-object v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fPositions:Ljava/util/Set;

    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 664
    iget v6, v3, Lcom/ibm/icu/text/RBBINode;->fVal:I

    iput v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fLookAhead:I

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method flagTaggedStates()V
    .locals 7

    .line 679
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 684
    iget-object v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v1, v1, v2

    const/4 v2, 0x5

    invoke-virtual {v1, v0, v2}, Lcom/ibm/icu/text/RBBINode;->findNodes(Ljava/util/List;I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 685
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 686
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/RBBINode;

    const/4 v4, 0x0

    .line 688
    :goto_1
    iget-object v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 689
    iget-object v5, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    .line 690
    iget-object v6, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fPositions:Ljava/util/Set;

    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 691
    iget-object v5, v5, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fTagVals:Ljava/util/SortedSet;

    iget v6, v3, Lcom/ibm/icu/text/RBBINode;->fVal:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/SortedSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method getTableSize()I
    .locals 2

    .line 826
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fTreeRoots:[Lcom/ibm/icu/text/RBBINode;

    iget v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRootIx:I

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 832
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 833
    iget-object v1, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v1, v1, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v1}, Lcom/ibm/icu/text/RBBISetBuilder;->getNumCharCategories()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x8

    mul-int v0, v0, v1

    add-int/lit8 v0, v0, 0x10

    .line 841
    :goto_0
    rem-int/lit8 v1, v0, 0x8

    if-lez v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method mergeRuleStatusVals()V
    .locals 6

    .line 738
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fRuleStatusVals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    .line 740
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-nez v0, :cond_0

    .line 739
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fRuleStatusVals:Ljava/util/List;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 740
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fRuleStatusVals:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 742
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 744
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v3, v3, Lcom/ibm/icu/text/RBBIRuleBuilder;->fStatusSets:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 745
    new-instance v3, Ljava/util/TreeSet;

    invoke-direct {v3}, Ljava/util/TreeSet;-><init>()V

    .line 746
    invoke-interface {v3, v2}, Ljava/util/SortedSet;->add(Ljava/lang/Object;)Z

    .line 747
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v3, v3, Lcom/ibm/icu/text/RBBIRuleBuilder;->fStatusSets:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 752
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 753
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    .line 754
    iget-object v2, v0, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fTagVals:Ljava/util/SortedSet;

    .line 755
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v3, v3, Lcom/ibm/icu/text/RBBIRuleBuilder;->fStatusSets:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_1

    .line 761
    iget-object v3, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v3, v3, Lcom/ibm/icu/text/RBBIRuleBuilder;->fRuleStatusVals:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 762
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fStatusSets:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 766
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fRuleStatusVals:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 767
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fRuleStatusVals:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 771
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iput v2, v0, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fTagsIdx:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method printPosSets(Lcom/ibm/icu/text/RBBINode;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 792
    :cond_0
    invoke-static {p1}, Lcom/ibm/icu/text/RBBINode;->printNode(Lcom/ibm/icu/text/RBBINode;)V

    .line 793
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "         Nullable:  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/ibm/icu/text/RBBINode;->fNullable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 795
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "         firstpos:  "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 796
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fFirstPosSet:Ljava/util/Set;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->printSet(Ljava/util/Collection;)V

    .line 798
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "         lastpos:   "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 799
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLastPosSet:Ljava/util/Set;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->printSet(Ljava/util/Collection;)V

    .line 801
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "         followpos: "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 802
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fFollowPos:Ljava/util/Set;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->printSet(Ljava/util/Collection;)V

    .line 804
    iget-object v0, p1, Lcom/ibm/icu/text/RBBINode;->fLeftChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, v0}, Lcom/ibm/icu/text/RBBITableBuilder;->printPosSets(Lcom/ibm/icu/text/RBBINode;)V

    .line 805
    iget-object p1, p1, Lcom/ibm/icu/text/RBBINode;->fRightChild:Lcom/ibm/icu/text/RBBINode;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/RBBITableBuilder;->printPosSets(Lcom/ibm/icu/text/RBBINode;)V

    return-void
.end method

.method printRuleStatusTable()V
    .locals 5

    .line 993
    iget-object v0, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v0, v0, Lcom/ibm/icu/text/RBBIRuleBuilder;->fRuleStatusVals:Ljava/util/List;

    .line 995
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "index |  tags \n"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 996
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "-------------------\n"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 998
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1000
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v2, v1

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x7

    .line 1001
    invoke-static {v1, v3}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    if-ge v1, v2, :cond_0

    .line 1003
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1004
    invoke-static {v4, v3}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    goto :goto_1

    .line 1006
    :cond_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    move v1, v2

    goto :goto_0

    .line 1008
    :cond_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method printSet(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/ibm/icu/text/RBBINode;",
            ">;)V"
        }
    .end annotation

    .line 933
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/RBBINode;

    .line 934
    iget v0, v0, Lcom/ibm/icu/text/RBBINode;->fSerialNum:I

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    goto :goto_0

    .line 936
    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p1}, Ljava/io/PrintStream;->println()V

    return-void
.end method

.method printStates()V
    .locals 7

    .line 951
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string/jumbo v1, "state |           i n p u t     s y m b o l s \n"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 952
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "      | Acc  LA    Tag"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 953
    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v2, v2, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v2}, Lcom/ibm/icu/text/RBBISetBuilder;->getNumCharCategories()I

    move-result v2

    const/4 v3, 0x3

    if-ge v1, v2, :cond_0

    .line 954
    invoke-static {v1, v3}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 956
    :cond_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 957
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "      |---------------"

    invoke-virtual {v1, v4}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 958
    :goto_1
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v4, v4, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v4}, Lcom/ibm/icu/text/RBBISetBuilder;->getNumCharCategories()I

    move-result v4

    if-ge v1, v4, :cond_1

    .line 959
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "---"

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 961
    :cond_1
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 963
    :goto_2
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_3

    .line 964
    iget-object v4, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fDStates:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;

    const/4 v5, 0x5

    .line 965
    invoke-static {v1, v5}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    .line 966
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, " | "

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 968
    iget v5, v4, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fAccepting:I

    invoke-static {v5, v3}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    .line 969
    iget v5, v4, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fLookAhead:I

    const/4 v6, 0x4

    invoke-static {v5, v6}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    .line 970
    iget v5, v4, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fTagsIdx:I

    const/4 v6, 0x6

    invoke-static {v5, v6}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    .line 971
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v5, 0x0

    .line 972
    :goto_3
    iget-object v6, p0, Lcom/ibm/icu/text/RBBITableBuilder;->fRB:Lcom/ibm/icu/text/RBBIRuleBuilder;

    iget-object v6, v6, Lcom/ibm/icu/text/RBBIRuleBuilder;->fSetBuilder:Lcom/ibm/icu/text/RBBISetBuilder;

    invoke-virtual {v6}, Lcom/ibm/icu/text/RBBISetBuilder;->getNumCharCategories()I

    move-result v6

    if-ge v5, v6, :cond_2

    .line 973
    iget-object v6, v4, Lcom/ibm/icu/text/RBBITableBuilder$RBBIStateDescriptor;->fDtran:[I

    aget v6, v6, v5

    invoke-static {v6, v3}, Lcom/ibm/icu/text/RBBINode;->printInt(II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 975
    :cond_2
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 977
    :cond_3
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method
