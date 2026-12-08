--瀚海灵光·辉耀
local tbTable = GameMain:GetMod("_ModifierScript")
local tbModifier = tbTable:GetModifier("RFS_SpellBaoFa2Huo")

--注意：自定义modidifer要注意离开的时候将自定义效果移除
--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
npc:DynamicAddLing(-modifier.Scale*modifier.Scale*5)
end

--层数更新
function tbModifier:UpdateStack(modifier, npc, add)
if add > 0 then 
    local fabaos = npc.Equip:FindFabao()
		
    for _,fabao in pairs(fabaos) do
		fabao:AddLing(-modifier.Scale*modifier.Scale*500)
	end
end
end

--离开modifier
function tbModifier:Leave(modifier, npc)
end

--获取存档数据
function tbModifier:OnGetSaveData()
end

--载入存档数据
function tbModifier:OnLoadData(modifier, npc, tbData)
  tbData = tbData or {}
end