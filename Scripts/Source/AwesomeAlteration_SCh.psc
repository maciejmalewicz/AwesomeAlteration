Scriptname AwesomeAlteration_SCh extends ActiveMagicEffect

FormList Property ForbiddenSpells Auto

Spell Property LearningSpell Auto
MagicEffect Property LearningEffect Auto

MagicEffect Property EffStoreAbility Auto

; 0 - spell chaining, 1 - spell echo
int Property Mode Auto


Spell EquippedSpell = None

Event OnEffectStart(Actor akTarget, Actor akCaster)
    EquippedSpell = akTarget.GetEquippedSpell(0)
    Spell storedSpell = GetStoredLearningSpell()

    If (EquippedSpell && EquippedSpell.GetNthEffectMagicEffect(0).GetCastingType() != 1)
        Debug.Notification("Cannot bind concentration spells!")
        return
    EndIf

    If (ForbiddenSpells.HasForm(equippedSpell))
       Debug.Notification("Binding spell " + equippedSpell.GetName() + " is disabled!")
       return
    EndIf

    If (!storedSpell && !equippedSpell)
        Debug.Notification("You have to equip some spell in your left hand for this to work!")
        return
    EndIf

    If (storedSpell && !equippedSpell)
        GetTargetActor().DispelSpell(LearningSpell)
        Debug.Notification("Spell binding stopped!")
        return
    EndIf

    If (!storedSpell && equippedSpell)
        bool oldSpellCleared = ClearSpell()
        If (oldSpellCleared)
            Debug.Notification("Spell binding of " + equippedSpell.GetName() + " removed!")
            Dispel()
        Else
            LearningSpell.Cast(akTarget)
            RegisterForSingleUpdate(1.0)        
        EndIf

        return
    EndIf

    If (storedSpell && equippedSpell)
        bool success = BindSpell(storedSpell, equippedSpell)
        If (success)
           GetTargetActor().DispelSpell(LearningSpell)
            Debug.Notification("Spell was sucessfully bound! " + equippedSpell.GetName() + " will always be cast after " + storedSpell.GetName())
            Dispel()
        Else
            Debug.Notification("Failed to a bind new spell! Maybe it's time to clean things up?")
            Dispel()
        EndIf
        
    EndIf
EndEvent

Event OnUpdate()
    GetLearningActiveEffect().SetStoredSpell(equippedSpell)
    Debug.Notification("Preparing to bind: " + equippedSpell.GetName() + ". Equip any spell in your left hand and cast chaining spell to bind it!")
    Dispel()
EndEvent

bool Function ClearSpell()
    If (Mode == 0)
        return GetEffStore().SpellChaining_ClearSpell(EquippedSpell)
    Else
        return GetEffStore().SpellEcho_ClearSpell(EquippedSpell)
    EndIf
EndFunction

bool Function BindSpell(Spell s1, Spell s2)
    If (Mode == 0)
        return GetEffStore().SpellChaining_BindSpell(s1, s2)
    Else
        return GetEffStore().SpellEcho_BindSpell(s1, s2)
    EndIf
EndFunction

AwesomeAlteration_SChLearning Function GetLearningActiveEffect()
    ActiveMagicEffect[] activeEffs = PO3_SKSEFunctions.GetActiveMagicEffects(GetTargetActor(), LearningEffect)
    AwesomeAlteration_SChLearning res = activeEffs[0] as AwesomeAlteration_SChLearning
    return res
EndFunction

AwesomeAlteration_EffStore Function GetEffStore()
    ActiveMagicEffect[] activeEffs = PO3_SKSEFunctions.GetActiveMagicEffects(GetTargetActor(), EffStoreAbility)
    return activeEffs[0] as AwesomeAlteration_EffStore
EndFunction

Spell Function GetStoredLearningSpell()
    Actor akTarget = GetTargetActor()
    If (!akTarget.HasMagicEffect(LearningEffect))
       return None
    EndIf

    AwesomeAlteration_SChLearning learningEff = GetLearningActiveEffect()
    
    If (!learningEff)
        return None
    EndIf

    return learningEff.StoredSpell
EndFunction