Scriptname AwesomeAlteration_SCOnEnter extends ActiveMagicEffect  

Spell Property CastersDebuff Auto
Spell Property ToDispel Auto

Event OnEffectStart(Actor akTarget, Actor akCaster)
    If (akTarget.GetFormID() != akCaster.GetFormID() && akTarget.IsHostileToActor(akCaster) && !akTarget.IsDead())
        CastersDebuff.Cast(akCaster)
        akCaster.DispelSpell(ToDispel)
    EndIf
EndEvent