Scriptname AwesomeAlteration_MWInvShot extends ActiveMagicEffect

Spell Property AbilityToApply Auto

float MAX_DIST = 1024.0

Event OnEffectStart(Actor akTarget, Actor akCaster)
    float dist = Math.sqrt(Math.pow(akCaster.X - akTarget.X, 2) + Math.pow(akCaster.Y - akTarget.Y, 2) + Math.pow(akCaster.Z - akTarget.Z, 2))

    If dist <= MAX_DIST
        MagicEffect eff = AbilityToApply.GetNthEffectMagicEffect(0)
        
        If (akTarget.HasMagicEffect(eff))
            AwesomeAlteration_MWDebuff activeEff = PO3_SKSEFunctions.GetActiveMagicEffects(akTarget, eff)[0] as AwesomeAlteration_MWDebuff
            activeEff.RefreshEffect()
        Else
            AbilityToApply.Cast(akTarget)
        EndIf
    EndIf
EndEvent
