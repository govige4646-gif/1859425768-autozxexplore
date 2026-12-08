local tbExample = GameMain:NewMod("AutoExplore");--先注册一个新的MOD模块

function tbExample:OnInit()
	--print("Example init");
end

function tbExample:OnEnter()
	--print("Example enter");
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





