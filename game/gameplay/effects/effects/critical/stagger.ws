/***********************************************************************/
/** 	© 2015 CD PROJEKT S.A. All rights reserved.
/** 	THE WITCHER© is a trademark of CD PROJEKT S. A.
/** 	The Witcher game is based on the prose of Andrzej Sapkowski. 
/***********************************************************************/
class W3Effect_Stagger extends W3CriticalEffect
{
	public var timeToEnableDodge : float;
	private var effectTime : float; //W3EE
	
	default timeToEnableDodge			= 1.f;
	default criticalStateType			= ECST_Stagger;
	default effectType 					= EET_Stagger;
	default isDestroyedOnInterrupt 		= true;
	default postponeHandling 			= ECH_Abort;
	default airHandling 				= ECH_Abort;
	default attachedHandling 			= ECH_Abort;
	default onHorseHandling 			= ECH_Abort;
	default usesFullBodyAnim			= true;
	default effectTime					= 0; //W3EE
	
	public function CacheSettings()
	{
		super.CacheSettings();
	
		blockedActions.PushBack(EIAB_Signs);
		blockedActions.PushBack(EIAB_DrawWeapon);
		blockedActions.PushBack(EIAB_CallHorse);
		blockedActions.PushBack(EIAB_Movement);
		blockedActions.PushBack(EIAB_Fists);
		blockedActions.PushBack(EIAB_Jump);
		
		blockedActions.PushBack(EIAB_ThrowBomb);
		blockedActions.PushBack(EIAB_Crossbow);
		blockedActions.PushBack(EIAB_UsableItem);
		blockedActions.PushBack(EIAB_SwordAttack);
		blockedActions.PushBack(EIAB_Parry);
		
		blockedActions.PushBack(EIAB_Explorations);
		blockedActions.PushBack(EIAB_Counter);
		blockedActions.PushBack(EIAB_LightAttacks);
		blockedActions.PushBack(EIAB_HeavyAttacks);
		blockedActions.PushBack(EIAB_SpecialAttackLight);
		blockedActions.PushBack(EIAB_SpecialAttackHeavy);
		blockedActions.PushBack(EIAB_QuickSlots);
	}
	
	event OnEffectAdded(optional customParams : W3BuffCustomParams)
	{
		var tags : array<name>;
		var i : int;
		var actor : CActor;
		var effAtt, speedAtt : SAbilityAttributeValue; //W3EE
		var mult, effMult, speedMult, armorMult, poiseMult : float; //W3EE
		
		if(isOnPlayer)
		{
			blockedActions.PushBack( EIAB_Dodge );
			blockedActions.PushBack( EIAB_Roll );
			//W3EE - Begin
			effAtt = target.GetAttributeValue('movement_stamina_efficiency');
			speedAtt = target.GetAttributeValue('evade_speed');
			effMult = 1.f + effAtt.valueMultiplicative;
			speedMult = 1.f + speedAtt.valueMultiplicative;
			armorMult = 1.f + Combat().CalcArmorPenalty((W3PlayerWitcher)target, false);
			poiseMult = 1.f + ((W3Effect_Poise)target.GetBuff(EET_Poise)).GetPoisePercentage();
			mult = 1.f / effMult / speedMult / armorMult / poiseMult;
			//theGame.GetGuiManager().ShowNotification("Base Time: " + ((CBaseGameplayEffect)this).GetTimeLeft() + "<br>Eff Mult: " + effMult + "<br>Speed Mult: " + speedMult + "<br>Armor Mult: " + armorMult + "<br>Poise Mult: " + poiseMult + "<br>Final Mult: " + mult);
			((CBaseGameplayEffect)this).SetTimeLeft(((CBaseGameplayEffect)this).GetTimeLeft() * mult);
			timeToEnableDodge = ((CBaseGameplayEffect)this).GetTimeLeft();
			//W3EE - End
		}
			
		super.OnEffectAdded(customParams);
				
		if (isOnPlayer && !thePlayer.IsUsingVehicle() )
		{
			actor = (CActor)EntityHandleGet(creatorHandle);
			if(actor)
			{
				thePlayer.SetCustomRotation( 'Stagger',  VecHeading( actor.GetWorldPosition() - thePlayer.GetWorldPosition() ), 0.0f, 0.2f, false );
				
				if( actor.HasTag( 'olgierd_gpl' ) && actor.HasAbility( 'SandAttack' ) )
				{
					actor.PlayEffect( 'smoke_throw_screen' );
				}
			}
		}
		
		
		tags = target.GetTags();
		for(i=0; i<tags.Size(); i+=1)
			FactsAdd("actor_"+NameToString(tags[i])+"_was_stunned",1,CeilF(duration)+1 );	
	}
	
	public function OnTimeUpdated(dt : float)
	{		
		effectTime += dt;
		timeToEnableDodge -= dt;
		if(timeToEnableDodge <= 0.f && isOnPlayer)
		{
			thePlayer.UnblockAction( EIAB_Dodge, EffectTypeToName( effectType ) );
			thePlayer.UnblockAction( EIAB_Roll, EffectTypeToName( effectType ) );
		}
		
		if(target.IsInAir())
		{
			target.RequestCriticalAnimStop(false);
		}
		
		super.OnTimeUpdated(dt);
	}
	
	event OnEffectRemoved()
	{
		super.OnEffectRemoved();
		//W3EE - Begin
		if( target.IsHuman() && (effectTime > 1.f || (CR4Player)target) )
		{
			target.NotifyStaggerEnd();
		}
		//W3EE - End
		if(isOnPlayer)
		{
			thePlayer.UnblockAction( EIAB_Dodge, EffectTypeToName( effectType ) );
			thePlayer.UnblockAction( EIAB_Roll, EffectTypeToName( effectType ) );
		}
		
		effectTime = 0; //W3EE
	}
}