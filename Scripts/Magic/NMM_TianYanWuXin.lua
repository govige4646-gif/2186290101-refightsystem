
local tbTable = GameMain:GetMod("MagicHelper")--获取神通模块 这里不要动
local hwMagic = tbTable:GetMagic("NMM_TianYanWuXin")--创建一个新的神通class
local RFS = GameMain:GetMod("ReFightSystem")
local mm = {}
local el = {"Jin","Mu","Shui","Huo","Tu"}
local time = 0;
--注意-
--神通脚本运行的时候有两个固定变量
--self.bind 执行神通的npcObj
--self.magic 当前神通的数据，也就是定义在xml里的数据

function hwMagic:Init()
	self.save = {};
	self.save.TunaDT = 0;
end

function hwMagic:TargetCheck(k, t)	
	return true;
end

function hwMagic:MagicEnter(IDs, IsThing)
	
end


--神通施展过程中，需要返回值
--返回值  0继续 1成功并结束 -1失败并结束
--只有葵花功法才能使用，其他功法使用都会失败。
function hwMagic:MagicStep(dt, duration)
	local npc = self.bind;

time = time + dt
if time >= 2 then
	time = 0;
		if npc and npc.PropertyMgr then
		local ling = npc.map:GetLing(npc.Key)
		 mm[1] = npc.map.Effect:GetEffect(npc.Key, CS.XiaWorld.g_emMapEffectKind.Jin)
		 mm[2] = npc.map.Effect:GetEffect(npc.Key, CS.XiaWorld.g_emMapEffectKind.Mu)
		 mm[3] = npc.map.Effect:GetEffect(npc.Key, CS.XiaWorld.g_emMapEffectKind.Shui)
		 mm[4] = npc.map.Effect:GetEffect(npc.Key, CS.XiaWorld.g_emMapEffectKind.Huo)
		 mm[5] = npc.map.Effect:GetEffect(npc.Key, CS.XiaWorld.g_emMapEffectKind.Tu)
		for i = 1, 5 do
			local jc = 0.0001*mm[i]/ling
			local k = npc.PropertyMgr:GetProperty("GongMatch_"..el[i].."AddV")*5+0.5
			jc = jc/k
			npc.PropertyMgr:ModifierProperty("GongMatch_"..el[i].."AddV", jc, 0, 0, 0)
			for j=1,mm[i]/10 do
			playeff(npc.Key)
			end
		end
		
		end
	end
	return 0
end

--施展完成/失败 success是否成功
function hwMagic:MagicLeave(success)
  
end

function hwMagic:OnGetSaveData()
	return self.save;
end

function hwMagic:OnLoadData(tbData,IDs, IsThing)	
	self.save = tbData;
end

function playeff(key)
local vector = CS.XiaWorld.GridMgr.Inst:Grid2Pos(key)
   vector =vector +  Vector3.up * math.ceil(100 / world:RandomInt(5,100))
   vector =vector +  Vector3.down * math.ceil(100 / world:RandomInt(5,100))
   vector =vector +  Vector3.left * math.ceil(100 / world:RandomInt(5,100))
   vector =vector +  Vector3.right * math.ceil(100 / world:RandomInt(5,100))
     CS.XiaWorld.EffectPool.Instance:GetEffect(world:RandomInt(1,90), vector, 1, false);
end