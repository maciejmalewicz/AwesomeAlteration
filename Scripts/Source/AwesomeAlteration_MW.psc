Scriptname AwesomeAlteration_MW extends ActiveMagicEffect

Spell Property InvisibleProjectile Auto

Event OnEffectStart(Actor akTarget, Actor akCaster)
    RegisterForUpdate(0.2)
EndEvent

Event OnEffectFinish(Actor akTarget, Actor akCaster)
    UnregisterForUpdate()
EndEvent

Event OnUpdate()
    InvisibleProjectile.Cast(GetCasterActor())
EndEvent
