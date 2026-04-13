Scriptname AwesomeAlteration_InitializeScript extends Quest  

Spell Property HiddenExternalAbility Auto
Spell Property HiddenStoreAbility Auto

String ORDINATOR_NAME = "Ordinator - Perks of Skyrim.esp"

Event OnInit()
    If (Game.GetModByName(ORDINATOR_NAME) != 255 && !Game.GetPlayer().HasSpell(HiddenExternalAbility))
        Game.GetPlayer().AddSpell(HiddenExternalAbility, false)
    EndIf
    If (!Game.GetPlayer().HasSpell(HiddenStoreAbility))
        Debug.Notification("Awesome Alteration Initialized successfully!")
        Game.GetPlayer().AddSpell(HiddenStoreAbility, false)
    EndIf
EndEvent