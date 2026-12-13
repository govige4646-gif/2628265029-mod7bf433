

local Gshop = GameMain:GetMod("Gshop");

local function AddCostItem(ItemName,CostItemName,CostItemCount)
	local ThingDef = CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, ItemName);
	if not ThingDef then
		print("不存在的物品：" .. ItemName)
	end
	if not CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, CostItemName) then
		print("不存在的需求物品：" .. CostItemName)
	end	
	if ThingDef.Item and ThingDef.Item.BeMade and ThingDef.Item.BeMade.CostItems then
		for k,v in pairs(ThingDef.Item.BeMade.CostItems) do
			if v.name == CostItemName then
				return;
			end
		end
	end

	local newitem = CS.XiaWorld.ItemCostData()
	newitem.name = CostItemName;
	newitem.minlevel = 1;
	newitem.maxlevel = 9999;
	newitem.count = CostItemCount;

	if not ThingDef.Item then
		ThingDef.Item = CS.XiaWorld.ItemData();
	end
	if ThingDef.Parent == "DrugBase" then
		local ParentDef = CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, "DrugBase");
		if ThingDef.Item.BeMade == ParentDef.Item.BeMade then
			ThingDef.Item.BeMade = CS.XiaWorld.ThingBeMadeData();
			ThingDef.Item.BeMade.WorkToMake = 1;
			ThingDef.Item.BeMade.CostStuffCount = 0;
		end
	end
	if not ThingDef.Item.BeMade then
		ThingDef.Item.BeMade = CS.XiaWorld.ThingBeMadeData();
	end
	if not ThingDef.Item.BeMade.CostItems then
		ThingDef.Item.BeMade.CostItems = CS.System.Collections.Generic["List`1[XiaWorld.ItemCostData]"]()
	end
	ThingDef.Item.BeMade.CostItems:Add(newitem)
end

function Gshop:OnBeforeInit()
	AddCostItem("Item_LingStone","Item_YaoLeather", 1);
	AddCostItem("Item_Wheat","Item_LingStone", 1);
	AddCostItem("Item_Cotton","Item_LingStone", 1);
	AddCostItem("Item_Pear","Item_LingStone", 1);
	AddCostItem("Item_Ginkgo","Item_LingStone", 1);
	AddCostItem("Item_Healroot","Item_LingStone", 1);
	AddCostItem("Item_Mushroom","Item_LingStone", 1);
	AddCostItem("Item_Fruit","Item_LingStone", 1);
	AddCostItem("Item_Lotusroot","Item_LingStone", 1);
	AddCostItem("Item_BambooShoot","Item_LingStone", 1);
	
	AddCostItem("Item_Wood","Item_LingStone", 1);
	AddCostItem("Item_Bamboo","Item_LingStone", 1);
	AddCostItem("Item_BrownRock","Item_LingStone", 1);
	AddCostItem("Item_IronRock","Item_LingStone", 1);
	
	AddCostItem("Item_Shit","Item_LingStone", 1);
	AddCostItem("Item_Garbage","Item_LingStone", 1);
	
end