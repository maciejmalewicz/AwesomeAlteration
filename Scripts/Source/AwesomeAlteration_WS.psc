Scriptname AwesomeAlteration_WS extends ActiveMagicEffect  

float Property AttackSpeedCap Auto

Spell Property DynamicBuffSpell Auto

int PowerAttackMask = 65536
int FatalMask = 32 
; todo - why is it not working for killing blows / dual wield combos? (only 2 hits registered)
; todo - other hand / dual wielding?
; todo - what about those extra .nifs? Do it, or leave it?

Event OnEffectStart(Actor akTarget, Actor akCaster)
    DynamicBuffSpell.SetNthEffectMagnitude(0, 0.0)
    PO3_Events_AME.RegisterForWeaponHit(self)
    PO3_Events_AME.RegisterForActorKilled(self)
EndEvent

Event OnActorKilled(Actor akVictim, Actor akKiller)
    RecastBuff()
EndEvent

Event OnWeaponHit(ObjectReference akTarget, Form akSource, Projectile akProjectile, Int aiHitFlagMask)
    Actor targetHit = akTarget as Actor
    If (!targetHit)
        return
    EndIf

    If (targetHit.IsDead())
        return
    EndIf

    If (Math.LogicalAnd(aiHitFlagMask, PowerAttackMask) != PowerAttackMask)
        return
    EndIf

    RecastBuff()
EndEvent

Function RecastBuff()
    float currMag = DynamicBuffSpell.GetNthEffectMagnitude(0)
    float magAfterAdding = currMag + (GetMagnitude() / 100.0)
    If (magAfterAdding > AttackSpeedCap)
        magAfterAdding = AttackSpeedCap
    EndIf
    int newDuration = (GetDuration() - GetTimeElapsed()) as int

    DynamicBuffSpell.SetNthEffectMagnitude(0, magAfterAdding)
    DynamicBuffSpell.SetNthEffectMagnitude(1, magAfterAdding)
    DynamicBuffSpell.SetNthEffectDuration(0, newDuration)
    DynamicBuffSpell.SetNthEffectDuration(1, newDuration)

    GetCasterActor().DispelSpell(DynamicBuffSpell)
    DynamicBuffSpell.Cast(GetCasterActor())
EndFunction

Event OnEffectFinish(Actor akTarget, Actor akCaster)
    PO3_Events_AME.UnregisterForWeaponHit(self)
    PO3_Events_AME.UnregisterForActorKilled(self)
EndEvent
