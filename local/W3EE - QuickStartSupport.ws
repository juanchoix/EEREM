quest function CleanQuickStartSkills( optional keepInv : bool )
{
	GetWitcherPlayer().Debug_ClearCharacterDevelopment(keepInv);
	GetWitcherPlayer().DrainFocus( GetWitcherPlayer().GetStatMax(BCS_Focus) );
	GetWitcherPlayer().GainStat( BCS_Focus, GetWitcherPlayer().GetStatMax(BCS_Focus) );
	
	if(StrLen(GetLocStringByKey("Redux_ToxMult")))
		FactsAdd("SeasonedWitcherMode", 1, -1);
}

quest function SetQuickStartSkills ()
{
	FactsRemove( "FastAttackPoints" );
	FactsRemove( "HeavyAttackPoints" );
	FactsRemove( "DefensePoints" );
	FactsRemove( "RangedPoints" );
	FactsRemove( "TrancePoints" );
	FactsRemove( "AardPoints" );
	FactsRemove( "IgniPoints" );
	FactsRemove( "YrdenPoints" );
	FactsRemove( "QuenPoints" );
	FactsRemove( "AxiiPoints" );
	FactsRemove( "BrewingPoints" );
	FactsRemove( "OilingPoints" );
	FactsRemove( "BombPoints" );
	FactsRemove( "MutationPoints" );
	FactsRemove( "TrialPoints" );
	FactsRemove( "GeneralPoints" );

	FactsAdd( "FastAttackPoints", 100, -1 );
	FactsAdd( "HeavyAttackPoints", 100, -1 );
	FactsAdd( "DefensePoints", 100, -1 );
	FactsAdd( "RangedPoints", 100, -1 );
	FactsAdd( "TrancePoints", 100, -1 );
	FactsAdd( "AardPoints", 50, -1 );
	FactsAdd( "IgniPoints", 50, -1 );
	FactsAdd( "YrdenPoints", 50, -1 );
	FactsAdd( "QuenPoints", 50, -1 );
	FactsAdd( "AxiiPoints", 50, -1 );
	FactsAdd( "BrewingPoints", 100, -1 );
	FactsAdd( "OilingPoints", 100, -1 );
	FactsAdd( "BombPoints", 100, -1 );
	FactsAdd( "MutationPoints", 100, -1 );
	FactsAdd( "TrialPoints", 100, -1 );
	FactsAdd( "GeneralPoints", 100, -1 );

	GetWitcherPlayer().AddSkill(S_Sword_s21, false);
	GetWitcherPlayer().AddSkill(S_Sword_s21, false);
	GetWitcherPlayer().AddSkill(S_Sword_s21, false);
	GetWitcherPlayer().AddSkill(S_Sword_s21, false);
	GetWitcherPlayer().AddSkill(S_Sword_s21, false);
	GetWitcherPlayer().AddSkill(S_Sword_s01, false);
	GetWitcherPlayer().AddSkill(S_Sword_s01, false);
	GetWitcherPlayer().AddSkill(S_Sword_s01, false);
	GetWitcherPlayer().AddSkill(S_Sword_s01, false);
	GetWitcherPlayer().AddSkill(S_Sword_s01, false);

	GetWitcherPlayer().AddSkill(S_Sword_s04, false);
	GetWitcherPlayer().AddSkill(S_Sword_s04, false);
	GetWitcherPlayer().AddSkill(S_Sword_s04, false);
	GetWitcherPlayer().AddSkill(S_Sword_s04, false);
	GetWitcherPlayer().AddSkill(S_Sword_s04, false);
	GetWitcherPlayer().AddSkill(S_Sword_s02, false);
	GetWitcherPlayer().AddSkill(S_Sword_s02, false);
	GetWitcherPlayer().AddSkill(S_Sword_s02, false);
	GetWitcherPlayer().AddSkill(S_Sword_s02, false);
	GetWitcherPlayer().AddSkill(S_Sword_s02, false);

	GetWitcherPlayer().AddSkill(S_Sword_s10, false);
	GetWitcherPlayer().AddSkill(S_Sword_s10, false);
	GetWitcherPlayer().AddSkill(S_Sword_s10, false);
	GetWitcherPlayer().AddSkill(S_Sword_s10, false);
	GetWitcherPlayer().AddSkill(S_Sword_s10, false);
	GetWitcherPlayer().AddSkill(S_Sword_s11, false);
	GetWitcherPlayer().AddSkill(S_Sword_s11, false);
	GetWitcherPlayer().AddSkill(S_Sword_s11, false);
	GetWitcherPlayer().AddSkill(S_Sword_s11, false);
	GetWitcherPlayer().AddSkill(S_Sword_s11, false);

	GetWitcherPlayer().AddSkill(S_Sword_s07, false);
	GetWitcherPlayer().AddSkill(S_Sword_s07, false);
	GetWitcherPlayer().AddSkill(S_Sword_s07, false);
	GetWitcherPlayer().AddSkill(S_Sword_s07, false);
	GetWitcherPlayer().AddSkill(S_Sword_s07, false);
	GetWitcherPlayer().AddSkill(S_Sword_s12, false);
	GetWitcherPlayer().AddSkill(S_Sword_s12, false);
	GetWitcherPlayer().AddSkill(S_Sword_s12, false);
	GetWitcherPlayer().AddSkill(S_Sword_s12, false);
	GetWitcherPlayer().AddSkill(S_Sword_s12, false);

	GetWitcherPlayer().AddSkill(S_Sword_s18, false);
	GetWitcherPlayer().AddSkill(S_Sword_s18, false);
	GetWitcherPlayer().AddSkill(S_Sword_s18, false);
	GetWitcherPlayer().AddSkill(S_Sword_s18, false);
	GetWitcherPlayer().AddSkill(S_Sword_s18, false);
	GetWitcherPlayer().AddSkill(S_Sword_s16, false);
	GetWitcherPlayer().AddSkill(S_Sword_s16, false);
	GetWitcherPlayer().AddSkill(S_Sword_s16, false);
	GetWitcherPlayer().AddSkill(S_Sword_s16, false);
	GetWitcherPlayer().AddSkill(S_Sword_s16, false);

	GetWitcherPlayer().AddSkill(S_Magic_s01, false);
	GetWitcherPlayer().AddSkill(S_Magic_s01, false);
	GetWitcherPlayer().AddSkill(S_Magic_s01, false);
	GetWitcherPlayer().AddSkill(S_Magic_s01, false);
	GetWitcherPlayer().AddSkill(S_Magic_s01, false);

	GetWitcherPlayer().AddSkill(S_Magic_s08, false);
	GetWitcherPlayer().AddSkill(S_Magic_s08, false);
	GetWitcherPlayer().AddSkill(S_Magic_s08, false);
	GetWitcherPlayer().AddSkill(S_Magic_s08, false);
	GetWitcherPlayer().AddSkill(S_Magic_s08, false);

	GetWitcherPlayer().AddSkill(S_Magic_s11, false);
	GetWitcherPlayer().AddSkill(S_Magic_s11, false);
	GetWitcherPlayer().AddSkill(S_Magic_s11, false);
	GetWitcherPlayer().AddSkill(S_Magic_s11, false);
	GetWitcherPlayer().AddSkill(S_Magic_s11, false);

	GetWitcherPlayer().AddSkill(S_Magic_s15, false);
	GetWitcherPlayer().AddSkill(S_Magic_s15, false);
	GetWitcherPlayer().AddSkill(S_Magic_s15, false);
	GetWitcherPlayer().AddSkill(S_Magic_s15, false);
	GetWitcherPlayer().AddSkill(S_Magic_s15, false);

	GetWitcherPlayer().AddSkill(S_Magic_s17, false);
	GetWitcherPlayer().AddSkill(S_Magic_s17, false);
	GetWitcherPlayer().AddSkill(S_Magic_s17, false);
	GetWitcherPlayer().AddSkill(S_Magic_s17, false);
	GetWitcherPlayer().AddSkill(S_Magic_s17, false);

	GetWitcherPlayer().AddSkill(S_Alchemy_s01, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s01, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s01, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s01, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s01, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s04, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s04, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s04, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s04, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s04, false);

	GetWitcherPlayer().AddSkill(S_Alchemy_s05, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s05, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s05, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s05, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s05, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s07, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s07, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s07, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s07, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s07, false);

	GetWitcherPlayer().AddSkill(S_Alchemy_s08, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s08, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s08, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s08, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s08, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s09, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s09, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s09, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s09, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s09, false);

	GetWitcherPlayer().AddSkill(S_Alchemy_s14, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s14, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s14, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s14, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s14, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s19, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s19, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s19, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s19, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s19, false);

	GetWitcherPlayer().AddSkill(S_Alchemy_s17, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s17, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s17, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s17, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s17, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s20, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s20, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s20, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s20, false);
	GetWitcherPlayer().AddSkill(S_Alchemy_s20, false);

	GetWitcherPlayer().AddSkill(S_Perk_01, false);
	GetWitcherPlayer().AddSkill(S_Perk_05, false);
	GetWitcherPlayer().AddSkill(S_Perk_06, false);
	GetWitcherPlayer().AddSkill(S_Perk_07, false);
	GetWitcherPlayer().AddSkill(S_Perk_12, false);
	GetWitcherPlayer().AddSkill(S_Perk_15, false);
	GetWitcherPlayer().AddSkill(S_Perk_18, false);
	GetWitcherPlayer().AddSkill(S_Perk_19, false);
	GetWitcherPlayer().AddSkill(S_Perk_21, false);
	GetWitcherPlayer().AddSkill(S_Perk_22, false);
}

quest function CleanQuickStartInventory ()
{
	thePlayer.inv.RemoveItemByName( 'Crowns', 10000 );
	thePlayer.inv.RemoveItemByName( 'Dumpling', 29 );
	thePlayer.inv.RemoveItemByName( 'Cows milk', 10 );
	thePlayer.inv.RemoveItemByName( 'Black Blood 1', -1 );
	thePlayer.inv.RemoveItemByName( 'Blizzard 1', -1 );
	thePlayer.inv.RemoveItemByName( 'Full Moon 1', -1 );
	thePlayer.inv.RemoveItemByName( 'Golden Oriole 1', -1 );
	thePlayer.inv.RemoveItemByName( 'Maribor Forest 1', -1 );
	thePlayer.inv.RemoveItemByName( 'White Raffards Decoction 1', -1 );
	thePlayer.inv.RemoveItemByName( 'Dwimeritium Bomb 1', -1 );
	thePlayer.inv.RemoveItemByName( 'Dragons Dream 1', -1 );
	thePlayer.inv.RemoveItemByName( 'Silver Dust Bomb 1', -1 );
	thePlayer.inv.RemoveItemByName( 'Blunt Bolt', 70 );
	thePlayer.inv.RemoveItemByName( 'Broadhead Bolt', 70 );
	thePlayer.inv.RemoveItemByName( 'Split Bolt', 70 );
	thePlayer.inv.RemoveItemByName( 'armor_repair_kit_1', 2 );
	thePlayer.inv.RemoveItemByCategory('alchemy_ingredient', -1);
	thePlayer.inv.RemoveItemByCategory('crafting_ingredient', -1);
	thePlayer.inv.RemoveItemByCategory('junk', -1);
	thePlayer.inv.RemoveItemByCategory('oil', -1);
	
	if ( FactsQuerySum( "standalone_ep2" ) >= 1 )
	{
	thePlayer.inv.RemoveItemByName( 'Crowns', 5000 );
	}
}

quest function AddQuickStartInventory ()
{
	thePlayer.inv.AddAnItem( 'Bear fat', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Alchemical paste', 10, true, true, false );
	thePlayer.inv.AddAnItem( 'Corrosive Oil 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Ethereal Oil 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Brown Oil 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Poisonous Oil 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Falka Oil 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Riming Oil 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Flammable Oil 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Paralysis Oil 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Silver Oil 2', 3, true, true, false );
	
	thePlayer.inv.AddAnItem( 'Empty bottle', 15, true, true, false );
	thePlayer.inv.AddAnItem( 'Temerian Rye', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'White Gull 1', 10, true, true, false );
	thePlayer.inv.AddAnItem( 'Black Blood 2', 4, true, true, false );
	thePlayer.inv.AddAnItem( 'Blizzard 2', 4, true, true, false );
	thePlayer.inv.AddAnItem( 'Full Moon 2', 4, true, true, false );
	thePlayer.inv.AddAnItem( 'Golden Oriole 2', 4, true, true, false );
	thePlayer.inv.AddAnItem( 'Maribor Forest 2', 4, true, true, false );
	thePlayer.inv.AddAnItem( 'White Raffards Decoction 2', 4, true, true, false );
	thePlayer.inv.AddAnItem( 'Tiara 2', 4, true, true, false );
	thePlayer.inv.AddAnItem( 'White Honey 2', 2, true, true, false );
	
	thePlayer.inv.AddAnItem( 'Bomb casing', 15, true, true, false );
	thePlayer.inv.AddAnItem( 'Stammelfords dust', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Alchemists powder', 10, true, true, false );
	thePlayer.inv.AddAnItem( 'Dwimeritium Bomb 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Dragons Dream 2', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'Silver Dust Bomb 2', 3, true, true, false );
	
	thePlayer.inv.AddAnItem( 'Aether', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Hydragenum', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Quebrith', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Rebis', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Vermilion', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Vitriol', 20, true, true, false );
	
	thePlayer.inv.AddAnItem( 'Greater mutagen blue', 10, true, true, false );
	thePlayer.inv.AddAnItem( 'Greater mutagen green', 10, true, true, false );
	thePlayer.inv.AddAnItem( 'Greater mutagen red', 10, true, true, false );
	thePlayer.inv.AddAnItem( 'Mutagen blue', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Mutagen green', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'Mutagen red', 20, true, true, false );
	
	thePlayer.inv.AddAnItem( 'ThrowingKnifeQuality', 20, true, true, false );
	thePlayer.inv.AddAnItem( 'armor_repair_kit_3', 3, true, true, false );
	thePlayer.inv.AddAnItem( 'weapon_repair_kit_3', 1, true, true, false );
	

	if ( FactsQuerySum( "standalone_ep1" ) >= 1 )
	{
	thePlayer.inv.AddAnItem( 'Petri Philtre 2', 4, true, true, false );
	thePlayer.inv.AddAnItem( 'Berserker mutagen', 1, true, true, false );
	}

	if ( FactsQuerySum( "standalone_ep2" ) >= 1 )
	{
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Bear Armor 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Bear Gloves 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Bear Pants 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Bear Boots 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Bear School steel sword 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Bear School silver sword 3', 1, true, true, false );

	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Gryphon Armor 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Gryphon Gloves 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Gryphon Pants 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Gryphon Boots 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Gryphon School steel sword 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Gryphon School silver sword 3', 1, true, true, false );

	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Lynx Armor 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Lynx Gloves 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Lynx Pants 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Lynx Boots 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Lynx School steel sword 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Lynx School silver sword 3', 1, true, true, false );

	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Viper School steel sword 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Viper School silver sword 3', 1, true, true, false );

	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Wolf Armor 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Wolf Gloves 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Wolf Pants 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Wolf Boots 4', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Wolf School steel sword 3', 1, true, true, false );
	GetWitcherPlayer().GetHorseManager().GetInventoryComponent().AddAnItem( 'Wolf School silver sword 3', 1, true, true, false );

	thePlayer.inv.AddAnItem( 'Vampire mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Ogroid mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Necrophage mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Cursed mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Draconid mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Hybrid mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Insectoid mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Elemental mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Relic mutagen enhanced', 1, true, true, false );
	thePlayer.inv.AddAnItem( 'Spectre mutagen enhanced', 1, true, true, false );
	}
}

quest function AddQuickStartRecipes ()
{
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 1', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 2', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 3', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 4', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 5', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 6', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 7', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 8', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 9', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Decoction 10', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Recipe for Cat 1', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Vampire mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Ogroid mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Necrophage mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Cursed mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Draconid mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Hybrid mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Insectoid mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Elemental mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Relic mutagen recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Spectre mutagen recipe', true, false);
	
	GetWitcherPlayer().AddCraftingSchematic('ThrowingKnife schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('ThrowingKnifeQuality schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('ThrowingKnifeBleed schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('ThrowingKnifePoison schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('ThrowingKnifePierce schematic', true, false);
	
	if ( FactsQuerySum( "standalone_ep2" ) >= 1 )
	{
	GetWitcherPlayer().AddAlchemyRecipe('Vampire mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Ogroid mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Necrophage mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Cursed mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Draconid mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Hybrid mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Insectoid mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Elemental mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Relic mutagen enhanced recipe', true, false);
	GetWitcherPlayer().AddAlchemyRecipe('Spectre mutagen enhanced recipe', true, false);
	
	GetWitcherPlayer().AddCraftingSchematic('Bear School Crossbow schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Lynx School Crossbow schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('EP1 Viper School silver sword schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('EP1 Viper School steel sword schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Viper Silver sword schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Viper School silver sword Upgrade schematic 1', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Viper School silver sword Upgrade schematic 3', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Viper Steel sword schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Viper School steel sword Upgrade schematic 1', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Viper School steel sword Upgrade schematic 3', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf Armor schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Jacket Upgrade schematic 1', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Jacket Upgrade schematic 2', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Jacket Upgrade schematic 3', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf Boots schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Boots Upgrade schematic 1', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Boots Upgrade schematic 2', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Boots Upgrade schematic 3', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf Pants schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Pants Upgrade schematic 1', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Pants Upgrade schematic 2', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Pants Upgrade schematic 3', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf Gloves schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Gloves Upgrade schematic 1', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Gloves Upgrade schematic 2', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Witcher Wolf Gloves Upgrade schematic 3', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf School steel sword schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf School steel sword Upgrade schematic 1', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf School steel sword Upgrade schematic 2', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf School steel sword Upgrade schematic 3', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf School silver sword schematic', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf School silver sword Upgrade schematic 1', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf School silver sword Upgrade schematic 2', true, false);
	GetWitcherPlayer().AddCraftingSchematic('Wolf School silver sword Upgrade schematic 3', true, false);
	}
}

quest function EquippQuickStartMutagen ()
{
	var items : array<SItemUniqueId>;

	if ( FactsQuerySum( "standalone_ep1" ) >= 1 )
	{
	items = GetWitcherPlayer().inv.GetItemsByName('Berserker mutagen');
	GetWitcherPlayer().EquipItemInGivenSlot( items[0], EES_SkillMutagen1, false);
	}

	if ( FactsQuerySum( "standalone_ep2" ) >= 1 )
	{
	items = GetWitcherPlayer().inv.GetItemsByName('Cursed mutagen enhanced');
	GetWitcherPlayer().EquipItemInGivenSlot( items[0], EES_SkillMutagen1, false);
	
	items = GetWitcherPlayer().inv.GetItemsByName('Elemental mutagen enhanced');
	GetWitcherPlayer().EquipItemInGivenSlot( items[0], EES_SkillMutagen2, false);
	
	items = GetWitcherPlayer().inv.GetItemsByName('Necrophage mutagen enhanced');
	GetWitcherPlayer().EquipItemInGivenSlot( items[0], EES_SkillMutagen3, false);
	
	items = GetWitcherPlayer().inv.GetItemsByName('Relic mutagen enhanced');
	GetWitcherPlayer().EquipItemInGivenSlot( items[0], EES_SkillMutagen4, false);
	}
}

quest function QuickStartWitcherGearHunt ()
{
	if ( FactsQuerySum( "standalone_ep1" ) >= 1 )
	{
	thePlayer.inv.ReadBookByName( 'hieronimus notes', false, true );
	thePlayer.inv.ReadBookByName( 'th1009_map_wolf_upgrade1a', false, true );
	thePlayer.inv.ReadBookByName( 'th1009_map_wolf_upgrade1b', false, true );
	thePlayer.inv.ReadBookByName( 'th1009_map_wolf_upgrade2', false, true );
	thePlayer.inv.ReadBookByName( 'th1009_map_wolf_upgrade2b', false, true );
	thePlayer.inv.ReadBookByName( 'th1009_map_wolf_upgrade3', false, true );
	thePlayer.inv.ReadBookByName( 'th1009_map_wolf_upgrade3b', false, true );
	thePlayer.inv.ReadBookByName( 'th1001_journal_viper_part1', false, true );
	thePlayer.inv.ReadBookByName( 'th1003_journal_cat_lady', false, true );
	thePlayer.inv.ReadBookByName( 'th1003_map_lynx_upgrade1a', false, true );
	thePlayer.inv.ReadBookByName( 'th1003_map_lynx_upgrade1b', false, true );
	thePlayer.inv.ReadBookByName( 'th1003_map_lynx_upgrade2', false, true );
	thePlayer.inv.ReadBookByName( 'th1003_map_lynx_upgrade3', false, true );
	thePlayer.inv.ReadBookByName( 'th1005_journal_gryphon_part2', false, true );
	thePlayer.inv.ReadBookByName( 'th1005_journal_gryphon_part3', false, true );
	thePlayer.inv.ReadBookByName( 'th1005_journal_gryphon_part6', false, true );
	thePlayer.inv.ReadBookByName( 'th1005_map_gryphon_upgrade1a', false, true );
	thePlayer.inv.ReadBookByName( 'th1005_map_gryphon_upgrade1b', false, true );
	thePlayer.inv.ReadBookByName( 'th1005_map_gryphon_upgrade2', false, true );
	thePlayer.inv.ReadBookByName( 'th1005_map_gryphon_upgrade3', false, true );
	thePlayer.inv.ReadBookByName( 'th1007_journal_bear_part1', false, true );
	thePlayer.inv.ReadBookByName( 'th1007_journal_bear_part2', false, true );
	thePlayer.inv.ReadBookByName( 'th1007_journal_bear_part4', false, true );
	thePlayer.inv.ReadBookByName( 'th1007_journal_bear_part7', false, true );
	thePlayer.inv.ReadBookByName( 'th1007_map_bear_upgrade1a', false, true );
	thePlayer.inv.ReadBookByName( 'th1007_map_bear_upgrade1b', false, true );
	thePlayer.inv.ReadBookByName( 'th1007_map_bear_upgrade2', false, true );
	thePlayer.inv.ReadBookByName( 'th1007_map_bear_upgrade3', false, true );
	thePlayer.inv.ReadBookByName( 'th1005_map_gryphon_upgrade3', false, true );
	}
}
