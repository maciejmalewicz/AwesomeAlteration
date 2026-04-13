Scriptname AwesomeAlteration_MD extends ActiveMagicEffect

Event OnEffectStart(Actor akTarget, Actor akCaster)

    If (akTarget.GetLevel() > GetMagnitude())
        Debug.Notification(GetActorName(akTarget) + " is too powerful for Mass Disarm!")
        return
    EndIf

    Weapon equipped = akTarget.GetEquippedWeapon(false)
    Weapon equipped2 = akTarget.GetEquippedWeapon(true)

    DisarmWeapon(equipped)
    DisarmWeapon(equipped2)
    
EndEvent

Function DisarmWeapon(Weapon w)
    If (w && GetTargetActor().IsHostileToActor(GetCasterActor())) 
        ObjectReference o = GetTargetActor().DropObject(w, 1)
        GetCasterActor().AddItem(o)
    EndIf
        
EndFunction

string Function GetActorName(Actor ak)
    string result = ak.GetActorBase().GetName()
    If (StringUtil.GetLength(result) > 0)
        return result
    EndIf
    result = ak.GetBaseObject().GetName()
    If (StringUtil.GetLength(result) > 0)
        return result
    EndIf
    result = ak.GetName()
    If (StringUtil.GetLength(result) > 0)
        return result
    EndIf
    return "Target"
EndFunction