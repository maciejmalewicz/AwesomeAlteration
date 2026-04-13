Scriptname AwesomeAlteration_COHBuff extends ActiveMagicEffect  

Sound Property ToPlayOnCast Auto

Event OnSpellCast(Form akSpell)
    Spell toMimic = akSpell as Spell
    If (toMimic.GetNthEffectMagicEffect(0).GetCastingType() != 1)
        return
    EndIf
    
    Utility.Wait(0.2)
    ToPlayOnCast.Play(GetTargetActor())
    toMimic.Cast(GetTargetActor())
EndEvent