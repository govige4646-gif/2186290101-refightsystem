--瀚海灵光·辉耀
local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("RFS_SpellBaoFa2Jin");
local dtt = 1;
local scc = 1;
local kk = 1;
--注意：自定义modidifer要注意离开的时候将自定义效果移除
--进入modifier
function tbModifier:Enter(modifier, npc)
end

--modifier step
function tbModifier:Step(modifier, npc, dt)

end

--层数更新
function tbModifier:UpdateStack(modifier, npc, add)
if add < 0 then 
kk= modifier.Duration*modifier.Scale*1000;
npc:AddLing(-kk);
WorldLua:PlayEffect(47,npc.Key, 2)
WorldLua:PlayEffect(44,npc.Key, 2)
end

end

--离开modifier
function tbModifier:Leave(modifier, npc)
--print(kk)
end

--获取存档数据
function tbModifier:OnGetSaveData()
end

--载入存档数据
function tbModifier:OnLoadData(modifier, npc, tbData)
  tbData = tbData or {}
end