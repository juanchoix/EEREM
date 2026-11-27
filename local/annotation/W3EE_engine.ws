@wrapMethod(CScriptSoundSystem)
function CalculateThreat() 
{
	var npc : CNewNPC;
	var actors : array<CActor>;
	var threatLevels : array<int>;
	var i, tempThreat, maxThreat, finalSoundValue : int;
	
	var monsterCategory : EMonsterCategory;
	var soundName : name;
	var isTeleporting : bool;
	var canBeTargeted : bool;
	var canBeHitByFists : bool;

	if( !theGame.GetDLCManager().IsDLCEnabled( 'w3ee_dlc' )
	&&	 StrLen( GetLocStringByKey("Redux_ToxMult") ) < 0 )
		wrappedMethod();
	
	monsterHunt = false;
	monster = false;
	maxThreat = 0;
	
	actors = thePlayer.GetNPCsAndPlayersInRange(70, 10, '', FLAG_Attitude_Hostile + FLAG_OnlyAliveActors);
	for(i=0; i<actors.Size(); i+=1)
	{
		npc = (CNewNPC)actors[i];
		theGame.GetMonsterParamsForActor(actors[i], monsterCategory, soundName, isTeleporting, canBeTargeted, canBeHitByFists);
		tempThreat = npc.GetThreatLevel();
		
		if( tempThreat > maxThreat )
		{
			if( maxThreat > 0 )
				threatLevels.PushBack(maxThreat);
			maxThreat = tempThreat;
		}
		else
			threatLevels.PushBack(tempThreat);
		
		if( npc.useSoundValue == true )
		{
			finalSoundValue += npc.GetSoundValue();
			LogSound("finalSoundValue is " + finalSoundValue); 
		}
		
		if( MonsterCategoryIsMonster(monsterCategory) )
			monster = true;
	}
	
	desiredThreatRating = maxThreat;
	for(i=0; i<threatLevels.Size(); i+=1)
	{
		switch(threatLevels[i])
		{
			case 10:	desiredThreatRating *= 1.10f;	break;
			case 50:	desiredThreatRating *= 1.25f;	break;
			default:	break;
		}
		
		if( desiredThreatRating >= 100 )
		{
			desiredThreatRating = 100;
			break;
		}
	}
	desiredThreatRating += finalSoundValue;
	
	lastThreatUpdateTime = theGame.GetEngineTimeAsSeconds();
	LogSound("Threat rating recalculated - current desired value = " + desiredThreatRating);
}
