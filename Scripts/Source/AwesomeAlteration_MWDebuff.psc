Scriptname AwesomeAlteration_MWDebuff extends ActiveMagicEffect

float TimeToSteal = 0.0
float BASE_TIME_TO_FINISH = 0.8
float ExpectedTimeToFinish = 0.0
float LastTimeUpdated = 0.0

Event OnEffectStart(Actor akTarget, Actor akCaster)
    LastTimeUpdated = Utility.GetCurrentRealTime()
    TimeToSteal = CalculateExpectedTime()
    ExpectedTimeToFinish = LastTimeUpdated + BASE_TIME_TO_FINISH
    RegisterForSingleUpdate(BASE_TIME_TO_FINISH)
EndEvent

Event OnUpdate()
    If (Utility.GetCurrentRealTime() >= ExpectedTimeToFinish)
        Dispel()
    EndIf
EndEvent

Function RefreshEffect()
    float newTime = Utility.GetCurrentRealTime()
    float durationToSubtract = newTime - LastTimeUpdated
    TimeToSteal = TimeToSteal - durationToSubtract

    If (TimeToSteal <= 0)
        StealWeapon()
        Dispel()
        return
    EndIf

    ExpectedTimeToFinish = newTime + BASE_TIME_TO_FINISH
    LastTimeUpdated = newTime
EndFunction

Event OnEffectFinish(Actor akTarget, Actor akCaster)
    UnregisterForUpdate()
EndEvent

float Function CalculateExpectedTime()
    float baseTime = 3.0
    float actorLevel = GetTargetActor().GetLevel()
    float levelMult = 0.25
    float magicResistMult = 1 + GetTargetActor().GetAv("Magicresist")
    
    return (baseTime + (actorLevel * levelMult)) * magicResistMult
EndFunction

Function StealWeapon()
    Weapon w = GetTargetActor().GetEquippedWeapon(false)
    If (!w)
        w = GetTargetActor().GetEquippedWeapon(true)
    EndIf
    If (!w)
        Debug.Notification("No weapon to be stolen!")
        Dispel()
        return
    EndIf
    ObjectReference toAdd = GetTargetActor().DropObject(w, 1)
    Game.GetPlayer().AddItem(toAdd, 1)
EndFunction