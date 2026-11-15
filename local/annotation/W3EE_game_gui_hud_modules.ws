//////////////////////////////////////////////////////////////
//-- scripts\game\gui\hud\modules\hudModuleRadialMenu.ws --//
////////////////////////////////////////////////////////////

@wrapMethod(CR4HudModuleRadialMenu) 
function OnRadialMenuItemSelected(choosenSymbol : string, isDesaturated : bool )
{
	if( thePlayer.IsSwimming() )
	{ 
		_currentSelection = choosenSymbol;
	}
	wrappedMethod(choosenSymbol, isDesaturated);
}

/////////////////////////////////////////////////////////////////
//-- scripts\game\gui\hud\modules\CR4HudModuleEnemyFocus.ws --//
///////////////////////////////////////////////////////////////

@wrapMethod(CR4HudModuleEnemyFocus)
function UpdateName(enemyName : string) 
{
	var l_target	: CNewNPC;
	var targetEnt	: CGameplayEntity;
	var horseComp   : W3HorseComponent;
	var actionName	: name;
	var actionText	: string;
	
	targetEnt  = thePlayer.GetDisplayTarget();
	horseComp  = (W3HorseComponent)targetEnt.GetComponentByClassName( 'W3HorseComponent' );
	l_target   = (CNewNPC)targetEnt;
	
	wrappedMethod( enemyName );
	
	if(( l_target.HasTag( 'HideHealthBarModule' ) && !l_target.HasTag( 'NotBoss' ) )
	|| ( l_target && !l_target.GetInteractionData(actionName, actionText ) && !horseComp )
	|| ( l_target && thePlayer.IsInCombat() && !theGame.GetInGameConfigWrapper().GetVarValue( 'Hud', 'EnemyFocusModule' ) ) )
	{
		m_fxSetEnemyName.InvokeSelfOneArg( FlashArgString( "" ) );
		return;
	}

	if( l_target && !thePlayer.IsInCombat() && !thePlayer.IsCombatMusicEnabled() && VecDistance( thePlayer.GetWorldPosition(), l_target.GetWorldPosition() ) > 5.5f )
	{
		m_fxSetEnemyName.InvokeSelfOneArg( FlashArgString( "" ) );
	}
	else
		m_fxSetEnemyName.InvokeSelfOneArg( FlashArgString( m_lastEnemyName ) );
}

@wrapMethod(CR4HudModuleEnemyFocus)
function UpdateQuestIcon( target : CNewNPC )
{
	wrappedMethod( target );

	if( target && VecDistance( thePlayer.GetWorldPosition(), target.GetWorldPosition() ) > 5.5f )
	{
		m_fxSetNPCQuestIcon.InvokeSelfOneArg( FlashArgString( "none" ) );
	}
}

///////////////////////////////////////////////////////////////////
//-- scripts\game\gui\hud\modules\CR4HudModuleInteractions.ws --//
/////////////////////////////////////////////////////////////////

@wrapMethod(CR4HudModuleInteractions)
function UpdateFocusInteractionIcons() 
{
	var l_target 	 : CNewNPC;
	var targetEntity : CGameplayEntity;
	
	targetEntity = thePlayer.GetDisplayTarget();
	l_target = (CNewNPC)targetEntity;
	
	if( l_target && VecDistance( thePlayer.GetWorldPosition(), targetEntity.GetWorldPosition() ) > 5.5f )
	{
		m_fxSetVisibilitySFF.InvokeSelfTwoArgs( FlashArgBool( false ), FlashArgBool( false ) );	
		isIconVisible = false;
	}
	else
		ForceUpdateModule();
	
	wrappedMethod();
}


///////////////////////////////////////////////////////////////
//-- scripts\game\gui\hud\modules\CR4HudModuleItemInfo.ws --//
/////////////////////////////////////////////////////////////

@wrapMethod(CR4HudModuleItemInfo)
function UpdateItem(out currItem : SItemUniqueId, out prevItem : SItemUniqueId, out prevItemAmmo : int, bindingID : HudItemInfoBinding, slotId : int, optional forceUpdate : bool) 
{
	if( bindingID == HudItemInfoBinding_steelsword ) {
		currItem = thePlayer.GetEquippedSword( true );
		UpdateItemData( currItem, bindingID );
		return;
	}
	if( bindingID == HudItemInfoBinding_silversword ) {
		currItem = thePlayer.GetEquippedSword( false );
		UpdateItemData( currItem, bindingID );
		return;
	}
	
	wrappedMethod( currItem, prevItem, prevItemAmmo, bindingID, slotId, forceUpdate );	
}
