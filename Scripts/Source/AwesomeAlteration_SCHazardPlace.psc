Scriptname AwesomeAlteration_SCHazardPlace extends ActiveMagicEffect  

Hazard Property CirclePlaced Auto
float Property CircleRadius Auto
Spell Property DebuffToCastOnCaster Auto
Spell Property ToDispelOnCaster Auto

float X = 0.0
float Y = 0.0

float FeetToUnits = 19.48

Event OnEffectStart(Actor akTarget, Actor akCaster)
    ObjectReference[] references = PO3_SKSEFunctions.FindAllReferencesOfType(akCaster, CirclePlaced, 150.0)
    ObjectReference circle = references[0]

    X = circle.GetPositionX()
    Y = circle.GetPositionY()

    RegisterForSingleUpdate(0.4)
EndEvent

Event OnUpdate()
    If (CalculateCastersDistanceFromTheCircle() > GetRadiusInGameUnits())
        If (GetCasterActor().IsInCombat())
            DebuffToCastOnCaster.Cast(GetCasterActor())
        EndIf
        GetCasterActor().DispelSpell(ToDispelOnCaster)
        return
    EndIf
    RegisterForSingleUpdate(0.4)
EndEvent

float Function GetRadiusInGameUnits()
    return CircleRadius * FeetToUnits
EndFunction

float Function CalculateCastersDistanceFromTheCircle()
    Actor akCaster = GetCasterActor()
    float X2 = akCaster.GetPositionX()
    float Y2 = akCaster.GetPositionY()
    float Dx = X - X2
    float Dy = Y - Y2
    return Math.sqrt(Math.pow(Dx, 2) + Math.pow(Dy, 2))
EndFunction