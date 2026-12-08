local Windows = GameMain:GetMod("Windows");--先注册一个新的MOD模块
local tbWindow = Windows:CreateWindow("ZxExploreWindow");


autoExploreTable = {};
peopleTable = {};
exploring = {};

function tbWindow:OnInit()	
	self.window.contentPane =  UIPackage.CreateObject("ZxExplore", "ZxExploreWindow");--载入UI包里的窗口
	self.window.closeButton = self:GetChild("frame"):GetChild("n5");
	self.window:Center();

end



function EnterOrCallExploreOnClick(context)
	local people = context.sender.parent.name;
	local placeSel = context.sender.parent:GetChild("place");
	local enterExplore = context.sender.parent:GetChild("enterExplore");
	--print('you click enter'..context.sender.parent.name)
	--print('you click enter'..context.sender.parent:GetChild("place").value)
	--print(placeSel.value);
	--print(people)
	autoExploreTable[people] = placeSel.value;

	placeSel.grayed =true;
	placeSel.touchable = false;

	enterExplore.grayed =true;
	enterExplore.touchable = false;

	

end


function StopExploreOnClick(context)
	local people = context.sender.parent.name;
	local placeSel = context.sender.parent:GetChild("place");
	local enterExplore = context.sender.parent:GetChild("enterExplore");

	if(autoExploreTable[people] ~= nil) then
		autoExploreTable[people] = nil
	end
	
	if(exploring[people] ~= nil) then
		exploring[people] = nil;
	end

	placeSel.grayed =false;
	placeSel.touchable = true;

	enterExplore.grayed = false;
	enterExplore.touchable = true;

end

function tbWindow:OnShowUpdate()
	
end

function tbWindow:OnShown()
	local array = {}
	local value = {}
	--table.insert(array,"iiiii")

	
	local exploreList = self:GetChild("list");
	--exploreList:RemoveChildrenToPool();

	print(exploreList)
	for k,v in pairs(PlacesMgr.Places) do
 		--print(k)
 		if(v.UnLock and PlacesMgr:GetPlaceDef(k).DisplayName ~= nil) then
 			
 			table.insert(array,PlacesMgr:GetPlaceDef(k).DisplayName);
 			table.insert(value,k);
 		end
	end

	for k,v in pairs(World.map.Things:GetPlayerActiveNpcs()) do
		if (v.IsDisciple and not v.IsVistor) then
			if(peopleTable[v] == nil) then

				if(v.PropertyMgr.Practice.TouchNeck ~= nil and v.PropertyMgr.Practice.CurNeck ~= nil  
				and v.PropertyMgr.Practice.CurNeck.NeckCountdown > 0 and not v:HasSpecialFlag(g_emNpcSpecailFlag.FLAG_PRACTICEDIE)) then 
					--TODO
					if(autoExploreTable[v.ID] ~= nil) then
						autoExploreTable[v.ID] = nil
					end
				else
					local item = exploreList:AddItemFromPool();
					item.name = v.ID;
	 				item:GetChild("people").text = v.Name;
	 				item:GetChild("place").items = array;
	 				item:GetChild("place").values = value;
	 				item:GetChild("enterExplore").onClick:Add(EnterOrCallExploreOnClick);
	 				item:GetChild("stopExplore").onClick:Add(StopExploreOnClick);

	 				--print('npc target'..v.ID);
	 				--print('add people'..item:GetChild("place").value);
	 				peopleTable[v] = v;
				end
			end
 		end
	end
end

function tbWindow:OnUpdate(dt)
	
end

function tbWindow:OnHide()

end

