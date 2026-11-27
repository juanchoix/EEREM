//////////////////////////////////////////////////////////////////
//-- scripts\game\gui\_old\components\guiTooltipComponent.ws --//
////////////////////////////////////////////////////////////////

@addMethod(W3TooltipComponent)
public function GetTooltipQuantity ( itemName : name ) : string
{
	var quantityValue : int;
	var quantityDesc, tmpStr : string;
	var horseInv : CInventoryComponent;

	horseInv = GetWitcherPlayer().GetHorseManager().GetInventoryComponent();

	if( m_shopInv )
	{
		quantityValue = m_playerInv.GetItemQuantityByName( itemName ) + horseInv.GetItemQuantityByName( itemName ) + horseInv.GetItemQuantityByName( Equipment().GetItemStashVariant(itemName) );

		if( quantityValue > 0 )
		{
			quantityDesc = "(" + IntToString( quantityValue ) + " " + GetLocStringByKey("fhud_item_quant_owned") + ") ";
			return quantityDesc;
		}
		else
			return "";
	}
	else
	{
		if( GetCurrentTextLocCode() == "FR" )
			quantityValue = horseInv.GetItemQuantityByName( itemName ) + horseInv.GetItemQuantityByName( Equipment().GetItemStashVariant( itemName ) );
		else
			quantityValue = horseInv.GetItemQuantityByName( itemName );

		if( quantityValue > 0 )
		{
			tmpStr = "(" + IntToString( quantityValue ) + " " + GetLocStringByKey("Redux_item_quant_on_Roach");
			quantityValue = horseInv.GetItemQuantityByName( Equipment().GetItemStashVariant( itemName ) );

			if( quantityValue > 0 && GetCurrentTextLocCode() != "FR")
			{
				quantityDesc = tmpStr + ", " + IntToString( quantityValue ) + " " + GetLocStringByKey("fhud_item_quant_in_stash") + ") ";
			}
			else
			{
				quantityDesc = tmpStr + ") ";
			}
			return quantityDesc;
		}
		else
		{
			quantityValue = horseInv.GetItemQuantityByName( Equipment().GetItemStashVariant( itemName ) );

			if( quantityValue > 0 )
			{
				quantityDesc = "(" + IntToString(quantityValue) + " " + GetLocStringByKey("fhud_item_quant_in_stash") + ") ";
				return quantityDesc;
			}
			else
				return "";
		}
	}
}

@addMethod(W3TooltipComponent)
public function GetTooltipPriceRatio ( inv : CInventoryComponent, item : SItemUniqueId, invItemPrice : int ) : string
{
	var BasePrice, PriceRatio : int;
	var PriceDesc, tmpStr : string;

	BasePrice   = inv.GetItemBasePrice( item );
	PriceRatio = RoundMath((invItemPrice * 1.f) / (BasePrice * 1.f) * 100.f);
	PriceDesc = " [" + BasePrice + " : " + PriceRatio + "%]";

	return PriceDesc;
}