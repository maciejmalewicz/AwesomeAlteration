Scriptname AwesomeAlteration_MS extends ActiveMagicEffect

Sound Property ToPlayOnCast Auto
bool alreadyTriggered = false

Event OnSpellCast(Form akSpell)
    Spell toMimic = akSpell as Spell
    If (toMimic.GetNthEffectMagicEffect(0).GetCastingType() != 1 || alreadyTriggered)
        return
    EndIf
    alreadyTriggered = true
    
    Utility.Wait(0.2)
    ToPlayOnCast.Play(GetTargetActor())
    toMimic.Cast(GetTargetActor())
    Dispel()
EndEvent