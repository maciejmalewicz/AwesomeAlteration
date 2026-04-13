Scriptname AwesomeAlteration_BE extends ActiveMagicEffect  

Spell Property BlinkSpell Auto
Sound Property OnStartSound Auto
Sound Property OnEndSound Auto

float timeEtheralityStarted = 0.0
bool isEtheralityOn = true

Event OnEffectStart(Actor akTarget, Actor akCaster)
    CastBlink()
    PO3_Events_AME.RegisterForWeaponHit(self)
    RegisterForUpdate(BlinkSpell.GetNthEffectDuration(0))
EndEvent

Event OnUpdate()
    If (isEtheralityOn)
        isEtheralityOn = false
        OnEndSound.Play(GetTargetActor())
    Else
        isEtheralityOn = true
        OnStartSound.Play(GetTargetActor())
        CastBlink()
    EndIf
EndEvent

Function CastBlink()
    timeEtheralityStarted = Utility.GetCurrentRealTime()
    BlinkSpell.Cast(GetTargetActor())
EndFunction

Event OnEffectFinish(Actor akTarget, Actor akCaster)
    UnregisterForUpdate()
    PO3_Events_AME.UnregisterForWeaponHit(self)
EndEvent

Event OnWeaponHit(ObjectReference akTarget, Form akSource, Projectile akProjectile, Int aiHitFlagMask)
    If (!(akTarget as Actor))
        return
    EndIF
    FinishEffectIfOutdated()
EndEvent

Event OnSpellCast(Form akSpell)
    FinishEffectIfOutdated()
EndEvent

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
    FinishEffectIfOutdated()
EndEvent

Event OnActorAction(int actionType, Actor akActor, Form source, int slot)
    If (actionType == 3 || actionType == 4 || actionType == 6)
        FinishEffectIfOutdated()
    EndIf
EndEvent

Function FinishEffectIfOutdated()
    float hitTimestamp = Utility.GetCurrentRealTime()
    float blinkDuration = BlinkSpell.GetNthEffectDuration(0) as float
    float timeFromEtheralityStart = hitTimestamp - timeEtheralityStarted
    If (timeFromEtheralityStart <= blinkDuration)
        Debug.Notification("Blinking etherality has been broken!")
        Dispel()
    EndIf
EndFunction