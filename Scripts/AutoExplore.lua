local tbExample = GameMain:NewMod("AutoExplore");--先注册一个新的MOD模块

local AdapterRegistered = false

-- 移动端没有物理键盘，热键无法触发；通过「快捷键连接器」注册可点击按钮
local function TryRegisterAdapter()
	if AdapterRegistered then return true end
	local ok, Adapter = pcall(function() return GameMain:GetMod("Jai_HotkeyAdapter") end)
	if (not ok) or Adapter == nil or Adapter.register == nil then return false end
	Adapter:register("自动历练管理", "打开面板",
		function()
			local W = GameMain:GetMod("Windows")
			if W == nil then return end
			local win = W:GetWindow("ZxExploreWindow")
			if win ~= nil then
				win:Show()
			end
		end
	)
	AdapterRegistered = true
	return true
end

function tbExample:OnInit()
	--print("Example init");
	TryRegisterAdapter()
end

function tbExample:OnEnter()
	--print("Example enter");
	TryRegisterAdapter()
end

function tbExample:OnSetHotKey()
	
end

function tbExample:OnHotKey(ID,state)
    
end

function tbExample:OnStep(dt)
	
	for k,v in pairs(autoExploreTable) do
 		
		local npc = ThingMgr:FindThingByID(k);
		
		--print(npc.Name..v)
		if(npc ~= nil and not PlacesMgr:CheckNpcExplore(npc)) then
			

			if(exploring[k] == nil) then
				--print('开始历练1')
				npc:AddCommand('GoMapExplore',v)
			
				local goExplore = CS.XiaWorld.BehaviourGoMapExplore(CS.XiaWorld.g_emBehaviourKind.None,CS.XiaWorld.g_emBehaviourWorkKind.None,3)
				local job = goExplore:Check(npc,10000,false)
				
				local jobMgr = CS.XiaWorld.JobMgr.Instance;
				jobMgr:RegisterJob(job)
				--print('记录')
				exploring[k] = v;
				--print('开始历练2')

			end
		else
			if(exploring[k] ~= nil) then
				--print('清空')
				exploring[k] = nil;
			end
		end	
	end



end

function tbExample:OnLeave()
	
end

function tbExample:OnSave()
	
end

function tbExample:OnLoad(tbLoad)
	
end





