Scriptname AwesomeAlteration_EffStore extends ActiveMagicEffect

Sound Property ToPlayOnCast Auto
Sound Property ToPlayOnOutOfMagicka Auto

MagicEffect Property ExternalAbility Auto

int RECURSION_MAX_DEPTH = 20
int SPELL_ECHO_RECURSION_MAX_DEPTH = 6

; Spell Chaining
Spell[] SpellChainingFrom
Spell[] SpellChainingTo
float Property SpellChainingCostMultiplier Auto
float Property SpellChainingDelay Auto

; Spell Echo
Spell[] SpellEchoFrom
Spell[] SpellEchoTo
float Property SpellEchoCostMultiplier Auto
float Property SpellEchoDelay Auto

Event OnInit()
    SpellChainingFrom = new Spell[128]
    SpellChainingTo = new Spell[128]
    SpellEchoFrom = new Spell[128]
    SpellEchoTo = new Spell[128]
EndEvent

; Global Spell Cast Event Distribution
Event OnSpellCast(Form akSpell)
    Spell s = akSpell as Spell
    SpellChaining_OnSpellCast(s)
    SpellEcho_OnSpellCast(s)
EndEvent

; Spell echo repo functions

bool Function SpellEcho_BindSpell(Spell sFrom, Spell sTo)
    return BindSpell(sFrom, sTo, SpellEchoFrom, SpellEchoTo)
EndFunction

bool Function SpellEcho_ClearSpell(Spell s)
    return ClearSpell(s, SpellEchoFrom, SpellEchoTo)
EndFunction

Function SpellEcho_OnSpellCast(Spell s)
    OnSpellCastSingleTrigger(s, SpellEchoDelay, SpellEchoCostMultiplier, SpellEchoFrom, SpellEchoTo, true, SPELL_ECHO_RECURSION_MAX_DEPTH)
EndFunction


; Spell chaining repo functions

bool Function SpellChaining_BindSpell(Spell sFrom, Spell sTo)
    return BindSpell(sFrom, sTo, SpellChainingFrom, SpellChainingTo)
EndFunction

bool Function SpellChaining_ClearSpell(Spell s)
    return ClearSpell(s, SpellChainingFrom, SpellChainingTo)
EndFunction

Function SpellChaining_OnSpellCast(Spell s)
    OnSpellCastSingleTrigger(s, SpellChainingDelay, SpellChainingCostMultiplier, SpellChainingFrom, SpellChainingTo, false, RECURSION_MAX_DEPTH)
EndFunction


; Generic helpers for all sorts of spell binding

; Handle casting of specific spell - check it on the list and fire the next one if viable, and then the next one, and so on - recursively
Function OnSpellCastSingleTrigger(Spell s, float delay, float costMultiplier, Spell[] from, Spell[] to, bool stopsOutOfCombat, int recursionDepth)
    Spell s2 = GetSpell(from, to, s)

    If !s2
        return
    EndIf

    Utility.Wait(delay)

    Actor targetActor = GetTargetActor()

    If (stopsOutOfCombat && !targetActor.IsInCombat())
        return
    EndIf

    float magickaCost = s2.GetEffectiveMagickaCost(targetActor) * costMultiplier
    If (magickaCost > targetActor.GetActorValue("Magicka"))
        ToPlayOnOutOfMagicka.Play(Game.GetPlayer())
        return
    EndIf

    If (GetExtAbEffect() && !GetExtAbEffect().IsAutoSpellCastAllowed())
        return
    EndIf

    targetActor.DamageAV("Magicka", magickaCost)
    ToPlayOnCast.Play(Game.GetPlayer())

    s2.Cast(targetActor)

    If (GetExtAbEffect())
        GetExtAbEffect().OnAutoSpellCast()
    EndIf

    If (recursionDepth > 0)
        OnSpellCastSingleTrigger(s2, delay, costMultiplier, from, to, stopsOutOfCombat, recursionDepth - 1)
    EndIf
EndFunction

Function CastSpellAfterDelay(Spell s, float delay)
    Utility.Wait(delay)
    s.Cast(GetTargetActor())
EndFunction

Spell Function GetSpell(Spell[] from, Spell[] to, Spell s)
    int i = 0
    While (i < from.Length && from[i] != None)
        If (from[i].GetFormID() == s.GetFormID())
            return to[i]
        EndIf
        i = i + 1
    EndWhile
    return None
EndFunction

bool Function BindSpell(Spell sFrom, Spell sTo, Spell[] from, Spell[] to)
    int i = 0
    While (i < from.Length)
        If (from[i] == None)
            from[i] = sFrom
            to[i] = sTo
            return true
        EndIf
        i = i + 1
    EndWhile
    return false
EndFunction

bool Function ClearSpell(Spell s, Spell[] from, Spell[] to)
    int i = 0
    While (i < from.Length)
        If (from[i].GetFormID() == s.GetFormID())
            from[i] = None
            to[i] = None
            ReorganizeArray(from, to, i)
            return true
        EndIf
        i = i + 1
    EndWhile
    return false
EndFunction

Function ReorganizeArray(Spell[] from, Spell[] to, Int newNoneIndex)
    Int i = newNoneIndex

    While (i < from.Length - 1 && from[i + 1] != None)
        Debug.Notification("REORGANIZING")
        from[i] = from[i + 1]
        to[i] = to[i + 1]
        from[i + 1] = None
        to[i + 1] = None
        i = i + 1
    EndWhile

EndFunction

AwesomeAlteration_ExtAb Function GetExtAbEffect()
   return PO3_SKSEFunctions.GetActiveMagicEffects(GetTargetActor(), ExternalAbility)[0] as AwesomeAlteration_ExtAb
EndFunction
