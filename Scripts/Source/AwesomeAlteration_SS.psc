Scriptname AwesomeAlteration_SS extends ActiveMagicEffect  

Keyword Property SpellElementKeyword Auto
Sound Property OnDispelSound Auto

Event OnHit(ObjectReference akAggressor, Form akSource, Projectile akProjectile, bool abPowerAttack, bool abSneakAttack, bool abBashAttack, bool abHitBlocked)
    Spell s = akSource as Spell
    If (!s) 
        return
    EndIf

    MagicEffect eff = s.GetNthEffectMagicEffect(0)
    If (!eff) 
        return
    EndIf

    If (eff.HasKeyword(SpellElementKeyword))
        Utility.Wait(0.05)
        OnDispelSound.Play(GetTargetActor())
        Dispel()
    EndIf
    
EndEvent