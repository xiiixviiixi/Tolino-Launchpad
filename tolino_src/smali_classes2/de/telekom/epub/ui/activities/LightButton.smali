.class public final Lde/telekom/epub/ui/activities/LightButton;
.super Ljava/lang/Object;
.source "LightButton.java"

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# Turn the front light on or off, then show the new state in the header.
.method public static toggle(Landroid/app/Activity;)V
    .locals 0

    if-eqz p0, :done

    invoke-static {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->toggleLightState(Landroid/content/Context;)Z

    invoke-static {p0}, Lde/telekom/epub/ui/activities/LightButton;->apply(Landroid/app/Activity;)V

    :done
    return-void
.end method

# Header light button (light_button_in_home_activity): plain lightbulb when the
# light is off, lightbulb-off when the light is on. A tap toggles the light.
.method public static apply(Landroid/app/Activity;)V
    .locals 5

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "light_button_in_home_activity"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2

    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2

    if-eqz v2, :done

    instance-of v3, v2, Landroid/widget/ImageView;
    if-eqz v3, :done

    check-cast v2, Landroid/widget/ImageView;

    const-string v3, "head_light_on"
    invoke-static {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isFrontLightEnabled(Landroid/content/Context;)Z
    move-result v4

    if-eqz v4, :pick_off

    goto :pick

    :pick_off
    const-string v3, "head_light_off"

    :pick
    const-string v4, "drawable"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3

    if-eqz v3, :done

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    new-instance v3, Lde/telekom/epub/ui/activities/LightButton$Click;
    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/LightButton$Click;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :done
    return-void
.end method
