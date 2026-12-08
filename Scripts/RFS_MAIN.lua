

--以下内容请不要修改。
local ReFightSystem = GameMain:NewMod("ReFightSystem")
ReFightSystem.Events = ReFightSystem.Events or {}
local Events = ReFightSystem.Events

function ReFightSystem:OnBeforeInit()
end

function ReFightSystem:OnInit()
  
	if world:GetWorldFlag(6403) < 1 or world:GetWorldFlag(6403) == nil then
		world:SetWorldFlag(6403,1)
	end
	
	if world:GetWorldFlag(6400) ~= 11 then 
	local num = math.ceil(GameEventMgr:GetCurDriver().FightDifficultCoefficient*50)
	world:SetWorldFlag(6401,num)
	world:SetWorldFlag(6402,0)
	if  CS.XiaWorld.PracticeMgr.Instance:GetGongDef("Gong_SS").Name == "Gong_SS" then 
		world:SetWorldFlag(6401,10)
		print("无限修仙专属难度")
	end
	world:ShowMsgBox("欢迎使用战斗系统重制mod，本mod理论上兼容所有mod，对原版战斗系统做出较大改进，大大增加了各种修行方向的区分度与可玩性。\n且对中前期战斗影响较小，新手也可以放心使用。\n建议配合炼器大修mod与新神通现世使用，以获得更多功法技能与法宝体验。\n装载动态难度系统，新手与大佬都可以获得合适体验。\nf10帮助文档有简要mod说明，若需要源码或详细说明，可联系作者加群号：54031418，答案：我很快乐。我们一起讨论","mod作者的留言")
	world:SetWorldFlag(6400,11)
	end
  
end
function ReFightSystem:OnEnter() 
end