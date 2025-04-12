--These are the variables. The base ranges are listed in the comments. Going beyond the ranges may cause issues.

--Levels
Party_Level  = 99 --1 to 99
Summon_Level  = 7 --1 to 7
Valor_Level  = 7 --1 to 7
Wisdom_Level = 7 --1 to 7
Limit_Level  = 7 --1 to 7
Master_Level = 7 --1 to 7
Final_Level  = 7 --1 to 7
Anti_Points  = 0 --0 to 255

--Sora's stats
Sora_Max_HP = 60 --20 to 120 (60 in Crit)
Sora_Max_MP = 120 --100 to 140 (120 in Crit)
Sora_Max_Drive = 9 --3 to 9
Sora_Strength_Boosts = 100 --0 to 100
Sora_Magic_Boosts    = 100 --0 to 100
Sora_Defense_Boosts  = 100 --0 to 100

--Magic
Fire     = 3 --0 to 3
Blizzard = 3 --0 to 3
Thunder  = 3 --0 to 3
Cure     = 3 --0 to 3
Magnet   = 3 --0 to 3
Reflect  = 3 --0 to 3

--Forms
Have_Valor  = true
Have_Wisdom = true
Have_Limit  = true
Have_Master = true
Have_Final  = true
Have_Anti   = false

--Summons
Have_Chicken = true
Have_Genie   = true
Have_Stitch  = true
Have_PanTink = true

--Growth Abilities
High_Jump_Level    = 3 --1 to 4
Quick_Run_Level    = 3 --1 to 4
Dodge_Roll_Level   = 3 --1 to 4
Aerial_Dodge_Level = 3 --1 to 4
Glide_Level        = 3 --1 to 4



--ANYTHING BELOW THIS IS ACTUAL CODE. DO NOT EDIT THOSE.

-----------------------------------------------------------------------------------------------------------

function _OnInit()
GameVersion = 0
StatsEdit = true
end

function GetVersion() --Define anchor addresses
if (GAME_ID == 0xF266B00B or GAME_ID == 0xFAF99301) and ENGINE_TYPE == "ENGINE" then --PCSX2
	OnPC = false
	GameVersion = 1
	print('GoA PS2 Version')
	Now = 0x032BAE0 --Current Location
	Sve = 0x1D5A970 --Saved Location
	Save = 0x032BB30 --Save File
	Obj0Pointer = 0x1D5BA10 --00objentry.bin Pointer Address
	Sys3Pointer = 0x1C61AF8 --03system.bin Pointer Address
	Btl0Pointer = 0x1C61AFC --00battle.bin Pointer Address
	ARDPointer  = 0x034ECF4 --ARD Pointer Address
	Music = 0x0347D34 --Background Music
	Pause = 0x0347E08 --Ability to Pause
	React = 0x1C5FF4E --Reaction Command
	Cntrl = 0x1D48DB8 --Sora Controllable
	Timer = 0x0349DE8
	Songs = 0x035DAC4 --Atlantica Stuff
	GScre = 0x1F8039C --Gummi Score
	GMdal = 0x1F803C0 --Gummi Medal
	GKill = 0x1F80856 --Gummi Kills
	CamTyp = 0x0348750 --Camera Type
	GamSpd = 0x0349E0C --Game Speed
	CutNow = 0x035DE20 --Cutscene Timer
	CutLen = 0x035DE28 --Cutscene Length
	CutSkp = 0x035DE08 --Cutscene Skip
	BtlTyp = 0x1C61958 --Battle Status (Out-of-Battle, Regular, Forced)
	BtlEnd = 0x1D490C0 --End-of-Battle camera & signal
	TxtBox = 0x1D48D54 --Last Displayed Textbox
	DemCln = 0x1D48DEC --Demyx Clone Status (might have to do with other mission status/signal?)
	Slot1    = 0x1C6C750 --Unit Slot 1
	NextSlot = 0x268
	Point1   = 0x1D48EFC
	NxtPoint = 0x38
	Gauge1   = 0x1D48FA4
	NxtGauge = 0x34
	Menu1    = 0x1C5FF18 --Menu 1 (main command menu)
	NextMenu = 0x4
	Obj0 = ReadInt(Obj0Pointer)
	Sys3 = ReadInt(Sys3Pointer)
	Btl0 = ReadInt(Btl0Pointer)
	MSN = 0x04FA440
elseif GAME_ID == 0x431219CC and ENGINE_TYPE == 'BACKEND' then --PC
	OnPC = true
	if ReadString(0x9A9330,4) == 'KH2J' then --EGS
		GameVersion = 2
		print('GoA Epic Version')
		Now = 0x0716DF8
		Sve = 0x2A0BFC0
		Save = 0x09A9330
		Obj0Pointer = 0x2A24AB0
		Sys3Pointer = 0x2AE58D0
		Btl0Pointer = 0x2AE58D8
		ARDPointer = 0x2A0F2A8
		Music = 0x0ABA7C4
		Pause = 0x0ABB2F8
		React = 0x2A10BE2
		Cntrl = 0x2A16C68
		Timer = 0x0ABB2D0
		Songs = 0x0B657F4
		GScre = 0x072AEB0
		GMdal = 0x072B044
		GKill = 0x0AF6BC6
		CamTyp = 0x0718A98
		GamSpd = 0x0717214
		CutNow = 0x0B64A18
		CutLen = 0x0B64A34
		CutSkp = 0x0B64A1C
		BtlTyp = 0x2A10E84
		BtlEnd = 0x2A0F760
		TxtBox = 0x074DCB0
		DemCln = 0x2A0F334
		Slot1    = 0x2A23018
		NextSlot = 0x278
		Point1   = 0x2A0F4C8
		NxtPoint = 0x50
		Gauge1   = 0x2A0F5B8
		NxtGauge = 0x48
		Menu1    = 0x2A10B90
		NextMenu = 0x8
		Obj0 = ReadLong(Obj0Pointer)
		Sys3 = ReadLong(Sys3Pointer)
		Btl0 = ReadLong(Btl0Pointer)
		MSN = BASE_ADDR + 0x0BF2C80
	elseif ReadString(0x9A98B0,4) == 'KH2J' then --Steam Global
		GameVersion = 3
		print('GoA Steam Global Version')
		Now = 0x0717008
		Sve = 0x2A0C540
		Save = 0x09A98B0
		Obj0Pointer = 0x2A25030
		Sys3Pointer = 0x2AE5E50
		Btl0Pointer = 0x2AE5E58
		ARDPointer = 0x2A0F828
		Music = 0x0ABAD44
		Pause = 0x0ABB878
		React = 0x2A11162
		Cntrl = 0x2A171E8
		Timer = 0x0ABB850
		Songs = 0x0B65D44
		GScre = 0x072B130
		GMdal = 0x072B2C4
		GKill = 0x0AF7146
		CamTyp = 0x0718CA8
		GamSpd = 0x0717424
		CutNow = 0x0B64F98
		CutLen = 0x0B64FB4
		CutSkp = 0x0B64F9C
		BtlTyp = 0x2A11404
		BtlEnd = 0x2A0FCE0
		TxtBox = 0x074DF20
		DemCln = 0x2A0F8B4
		Slot1    = 0x2A23598
		NextSlot = 0x278
		Point1   = 0x2A0FA48
		NxtPoint = 0x50
		Gauge1   = 0x2A0FB38
		NxtGauge = 0x48
		Menu1    = 0x2A11110
		NextMenu = 0x8
		Obj0 = ReadLong(Obj0Pointer)
		Sys3 = ReadLong(Sys3Pointer)
		Btl0 = ReadLong(Btl0Pointer)
		MSN = BASE_ADDR + 0x0BF33C0
	elseif ReadString(0x9A98B0,4) == 'KH2J' then --Steam JP (same as Global for now)
		GameVersion = 4
		print('GoA Steam JP Version')
		Now = 0x0717008
		Sve = 0x2A0C540
		Save = 0x09A98B0
		Obj0Pointer = 0x2A25030
		Sys3Pointer = 0x2AE5E50
		Btl0Pointer = 0x2AE5E58
		ARDPointer = 0x2A0F828
		Music = 0x0ABAD44
		Pause = 0x0ABB878
		React = 0x2A11162
		Cntrl = 0x2A171E8
		Timer = 0x0ABB850
		Songs = 0x0B65D74
		GScre = 0x072B130
		GMdal = 0x072B2C4
		GKill = 0x0AF7146
		CamTyp = 0x0718CA8
		GamSpd = 0x0717424
		CutNow = 0x0B64F98
		CutLen = 0x0B64FB4
		CutSkp = 0x0B64F9C
		BtlTyp = 0x2A11404
		BtlEnd = 0x2A0FCE0
		TxtBox = 0x074DF20
		DemCln = 0x2A0F8B4
		Slot1    = 0x2A23598
		NextSlot = 0x278
		Point1   = 0x2A0FA48
		NxtPoint = 0x50
		Gauge1   = 0x2A0FB38
		NxtGauge = 0x48
		Menu1    = 0x2A11110
		NextMenu = 0x8
		Obj0 = ReadLong(Obj0Pointer)
		Sys3 = ReadLong(Sys3Pointer)
		Btl0 = ReadLong(Btl0Pointer)
		MSN = BASE_ADDR + 0x0BF33C0
	elseif ReadString(0x9A7070,4) == "KH2J" or ReadString(0x9A70B0,4) == "KH2J" or ReadString(0x9A92F0,4) == "KH2J" then
		GameVersion = -1
		print("Epic Version is outdated. Please update the game.")
	elseif ReadString(0x9A9830,4) == "KH2J" then
		GameVersion = -1
		print("Steam Global Version is outdated. Please update the game.")
	elseif ReadString(0x9A8830,4) == "KH2J" then
		GameVersion = -1
		print("Steam JP Version is outdated. Please update the game.")
	end
end
if GameVersion ~= 0 then
	--[[Slot2  = Slot1 - NextSlot
	Slot3  = Slot2 - NextSlot
	Slot4  = Slot3 - NextSlot
	Slot5  = Slot4 - NextSlot
	Slot6  = Slot5 - NextSlot
	Slot7  = Slot6 - NextSlot
	Slot8  = Slot7 - NextSlot
	Slot9  = Slot8 - NextSlot
	Slot10 = Slot9 - NextSlot
	Slot11 = Slot10 - NextSlot
	Slot12 = Slot11 - NextSlot
	Point2 = Point1 + NxtPoint
	Point3 = Point2 + NxtPoint
	Gauge2 = Gauge1 + NxtGauge
	Gauge3 = Gauge2 + NxtGauge--]]
	Menu2  = Menu1 + NextMenu
	--Menu3  = Menu2 + NextMenu
end
end

function Warp(W,R,D,M,B,E) --Warp into the appropriate World, Room, Door, Map, Btl, Evt
M = M or ReadShort(Save + 0x10 + 0x180*W + 0x6*R)
B = B or ReadShort(Save + 0x10 + 0x180*W + 0x6*R + 2)
E = E or ReadShort(Save + 0x10 + 0x180*W + 0x6*R + 4)
WriteByte(Now+0x00,W)
WriteByte(Now+0x01,R)
WriteShort(Now+0x02,D)
WriteShort(Now+0x04,M)
WriteShort(Now+0x06,B)
WriteShort(Now+0x08,E)
--Record Location in Save File
WriteByte(Save+0x000C,W)
WriteByte(Save+0x000D,R)
WriteShort(Save+0x000E,D)
end

function Events(M,B,E) --Check for Map, Btl, and Evt
return ((Map == M or not M) and (Btl == B or not B) and (Evt == E or not E))
end

function BAR(File,Subfile,Offset) --Get address within a BAR file
local Subpoint = File + 0x08 + 0x10*Subfile
local Address
--Detect errors
if ReadInt(File,OnPC) ~= 0x01524142 then --Header mismatch
	return
elseif Subfile > ReadInt(File+4,OnPC) then --Subfile over count
	return
elseif Offset >= ReadInt(Subpoint+4,OnPC) then --Offset exceed subfile length
	return
end
--Get address
Address = File + (ReadInt(Subpoint,OnPC) - ReadInt(File+8,OnPC)) + Offset
return Address
end

function BitOr(Address,Bit,Abs)
WriteByte(Address, ReadByte(Address, Abs and OnPC)|Bit, Abs and OnPC)
end

function BitNot(Address,Bit,Abs)
WriteByte(Address, ReadByte(Address, Abs and OnPC)&~Bit, Abs and OnPC)
end

function InventoryBit(Address,Bit,Owned)
if Owned then
	BitOr(Address,Bit)
else
	BitNot(Address,Bit)
end
end

function _OnFrame()
if GameVersion == 0 then --Get anchor addresses
	GetVersion()
	return
elseif GameVersion < 0 then --Incompatible version
	return
end
if true then --Define current values for common addresses
	World  = ReadByte(Now+0x00)
	Room   = ReadByte(Now+0x01)
	Place  = ReadShort(Now+0x00)
	Door   = ReadShort(Now+0x02)
	Map    = ReadShort(Now+0x04)
	Btl    = ReadShort(Now+0x06)
	Evt    = ReadShort(Now+0x08)
	PrevPlace = ReadShort(Now+0x30)
	if not OnPC then
		ARD = ReadInt(ARDPointer)
	else
		ARD = ReadLong(ARDPointer)
	end
end
NewGame()
GoA()
end

function SetStats()
if true then --Levels
	for Member = 0,12 do --Party level
		WriteByte(Save+0x24FF + 0x114*Member, Party_Level)
	end
	WriteByte(Save+0x3526,Summon_Level)
	WriteByte(Save+0x32F6,Valor_Level)
	WriteByte(Save+0x332E,Wisdom_Level)
	WriteByte(Save+0x3366,Limit_Level)
	WriteByte(Save+0x339E,Master_Level)
	WriteByte(Save+0x33D6,Final_Level)
	WriteByte(Save+0x3410,Anti_Points)
end
if true then --Sora's stats
	WriteByte(Slot1+0x004,Sora_Max_HP)
	WriteByte(Slot1+0x184,Sora_Max_MP)
	WriteByte(Slot1+0x1B2,Sora_Max_Drive)
	WriteByte(Save+0x24F9,Sora_Strength_Boosts)
	WriteByte(Save+0x24FA,Sora_Magic_Boosts)
	WriteByte(Save+0x24FB,Sora_Defense_Boosts)
end
if true then --Magic
	WriteByte(Save+0x3594,Fire)
	WriteByte(Save+0x3595,Blizzard)
	WriteByte(Save+0x3596,Thunder)
	WriteByte(Save+0x3597,Cure)
	WriteByte(Save+0x35CF,Magnet)
	WriteByte(Save+0x35D0,Reflect)
end
if true then --Forms
	InventoryBit(Save+0x36C0,0x02,Have_Valor)
	InventoryBit(Save+0x36C0,0x04,Have_Wisdom)
	InventoryBit(Save+0x36CA,0x08,Have_Limit)
	InventoryBit(Save+0x36C0,0x40,Have_Master)
	InventoryBit(Save+0x36C0,0x10,Have_Final)
	InventoryBit(Save+0x36C0,0x20,Have_Anti)
end
if true then --Summons
	InventoryBit(Save+0x36C0,0x08,Have_Chicken)
	InventoryBit(Save+0x36C4,0x10,Have_Genie)
	InventoryBit(Save+0x36C0,0x01,Have_Stitch)
	InventoryBit(Save+0x36C4,0x20,Have_PanTink)
end
if true then --Growth Abilities
	if true then --High Jump
		local AbilityAddress = Save + 0x2576
		local Equipped = ReadShort(AbilityAddress) & 0x8000
		local AbilityLevel = High_Jump_Level
		local AbilityId
		if AbilityLevel == 1 then AbilityId = 0x05E
		elseif AbilityLevel == 2 then AbilityId = 0x05F
		elseif AbilityLevel == 3 then AbilityId = 0x060
		else AbilityId = 0x061
		end
		WriteShort(AbilityAddress, Equipped+AbilityId)
	end
	if true then --Quick Run
		local AbilityAddress = Save + 0x2578
		local Equipped = ReadShort(AbilityAddress) & 0x8000
		local AbilityLevel = Quick_Run_Level
		local AbilityId
		if AbilityLevel == 1 then AbilityId = 0x062
		elseif AbilityLevel == 2 then AbilityId = 0x063
		elseif AbilityLevel == 3 then AbilityId = 0x064
		else AbilityId = 0x065
		end
		WriteShort(AbilityAddress, Equipped+AbilityId)
	end
	if true then --Dodge Roll
		local AbilityAddress = Save + 0x257A
		local Equipped = ReadShort(AbilityAddress) & 0x8000
		local AbilityLevel = Dodge_Roll_Level
		local AbilityId
		if AbilityLevel == 1 then AbilityId = 0x234
		elseif AbilityLevel == 2 then AbilityId = 0x235
		elseif AbilityLevel == 3 then AbilityId = 0x236
		else AbilityId = 0x237
		end
		WriteShort(AbilityAddress, Equipped+AbilityId)
	end
	if true then --Aerial Dodge
		local AbilityAddress = Save + 0x257C
		local Equipped = ReadShort(AbilityAddress) & 0x8000
		local AbilityLevel = Aerial_Dodge_Level
		local AbilityId
		if AbilityLevel == 1 then AbilityId = 0x066
		elseif AbilityLevel == 2 then AbilityId = 0x067
		elseif AbilityLevel == 3 then AbilityId = 0x068
		else AbilityId = 0x069
		end
		WriteShort(AbilityAddress, Equipped+AbilityId)
	end
	if true then --Glide
		local AbilityAddress = Save + 0x257E
		local Equipped = ReadShort(AbilityAddress) & 0x8000
		local AbilityLevel = Glide_Level
		local AbilityId
		if AbilityLevel == 1 then AbilityId = 0x06A
		elseif AbilityLevel == 2 then AbilityId = 0x06B
		elseif AbilityLevel == 3 then AbilityId = 0x06C
		else AbilityId = 0x06D
		end
		WriteShort(AbilityAddress, Equipped+AbilityId)
	end
end
--Form Movement
if true then
	if Valor_Level == 1 or Valor_Level == 2 then WriteShort(Save+0x32FC,0x805E)
	elseif Valor_Level == 3 or Valor_Level == 4 then WriteShort(Save+0x32FC,0x805F)
	elseif Valor_Level == 5 or Valor_Level == 6 then WriteShort(Save+0x32FC,0x8060)
	elseif Valor_Level == 7 then WriteShort(Save+0x32FC,0x8061) end
	if Wisdom_Level == 1 or Wisdom_Level == 2 then WriteShort(Save+0x3334,0x8062)
	elseif Wisdom_Level == 3 or Wisdom_Level == 4 then WriteShort(Save+0x3334,0x8063)
	elseif Wisdom_Level == 5 or Wisdom_Level == 6 then WriteShort(Save+0x3334,0x8064)
	elseif Wisdom_Level == 7 then WriteShort(Save+0x3334,0x8065) end
	if Limit_Level == 1 or Limit_Level == 2 then WriteShort(Save+0x336C,0x8234)
	elseif Limit_Level == 3 or Limit_Level == 4 then WriteShort(Save+0x336C,0x8235)
	elseif Limit_Level == 5 or Limit_Level == 6 then WriteShort(Save+0x336C,0x8236)
	elseif Limit_Level == 7 then WriteShort(Save+0x336C,0x8237) end
	if Master_Level == 1 or Master_Level == 2 then WriteShort(Save+0x33A4,0x8066)
	elseif Master_Level == 3 or Master_Level == 4 then WriteShort(Save+0x33A4,0x8067)
	elseif Master_Level == 5 or Master_Level == 6 then WriteShort(Save+0x33A4,0x8068)
	elseif Master_Level == 7 then WriteShort(Save+0x33A4,0x8069) end
	if Final_Level == 1 or Final_Level == 2 then WriteShort(Save+0x33DC,0x806A)
	elseif Final_Level == 3 or Final_Level == 4 then WriteShort(Save+0x33DC,0x806B)
	elseif Final_Level == 5 or Final_Level == 6 then WriteShort(Save+0x33DC,0x806C)
	elseif Final_Level == 7 then WriteShort(Save+0x33DC,0x806D) end
end
StatsEdit = false
end

function NewGame()
--Before New Game
if OnPC and ReadByte(BAR(Sys3,0x6,0x0E5F),OnPC) == 0x19 then --Change Form's Icons in PC from Analog Stick
	WriteByte(BAR(Sys3,0x6,0x0E5F),0xCE,OnPC) --Valor
	WriteByte(BAR(Sys3,0x6,0x0E77),0xCE,OnPC) --Wisdom
	WriteByte(BAR(Sys3,0x6,0x0E8F),0xCE,OnPC) --Limit
	WriteByte(BAR(Sys3,0x6,0x0EA7),0xCE,OnPC) --Master
	WriteByte(BAR(Sys3,0x6,0x0EBF),0xCE,OnPC) --Final
	WriteByte(BAR(Sys3,0x6,0x0ED7),0xCE,OnPC) --Anti
	WriteByte(BAR(Sys3,0x6,0x253F),0xCE,OnPC) --Valor DUMMY (Navigational Map)
	WriteByte(BAR(Sys3,0x6,0x265F),0xCE,OnPC) --Final DUMMY (Window of Time 2 Map)
end
--Start New Game
if ReadByte(Save+0x24F8) < 100 then --Use Sora's AP Boosts as conditional
	--Starting Items
	BitNot(Save+0x41A5,0x06)   --Default No Summon Animations
	if true then --Sora
		WriteByte(Save+0x24F8,100) --AP Boost
		WriteByte(Save+0x2500,4)   --Armor Slot
		WriteByte(Save+0x2501,4)   --Accessory Slot
		WriteByte(Save+0x2502,8)   --Item Slot
		WriteShort(Save+0x2544,0x052) --Guard
		WriteShort(Save+0x2546,0x089) --Upper Slash
		WriteShort(Save+0x2548,0x10F) --Horizontal Slash
		WriteShort(Save+0x254A,0x10B) --Finishing Leap
		WriteShort(Save+0x254C,0x111) --Retaliating Slash
		WriteShort(Save+0x254E,0x106) --Slapshot
		WriteShort(Save+0x2550,0x107) --Dodge Slash
		WriteShort(Save+0x2552,0x22F) --Flash Step
		WriteShort(Save+0x2554,0x108) --Slide Dash
		WriteShort(Save+0x2556,0x232) --Vicinity Break
		WriteShort(Save+0x2558,0x109) --Guard Break
		WriteShort(Save+0x255A,0x10A) --Explosion
		WriteShort(Save+0x255C,0x10D) --Aerial Sweep
		WriteShort(Save+0x255E,0x230) --Aerial Dive
		WriteShort(Save+0x2560,0x10E) --Aerial Spiral
		WriteShort(Save+0x2562,0x110) --Aerial Finish
		WriteShort(Save+0x2564,0x231) --Magnet Burst
		WriteShort(Save+0x2566,0x10C) --Counterguard
		WriteShort(Save+0x2568,0x181) --Auto Valor
		WriteShort(Save+0x256A,0x182) --Auto Wisdom
		WriteShort(Save+0x256C,0x238) --Auto Limit
		WriteShort(Save+0x256E,0x183) --Auto Master
		WriteShort(Save+0x2570,0x184) --Auto Final
		WriteShort(Save+0x2572,0x185) --Auto Summon
		WriteShort(Save+0x2574,0x0C6) --Trinity Limit
		--WriteShort(Save+0x2576,0x05E) --High Jump LV1
		--WriteShort(Save+0x2578,0x062) --Quick Run LV1
		--WriteShort(Save+0x257A,0x234) --Dodge Roll LV1
		--WriteShort(Save+0x257C,0x066) --Aerial Dodge LV1
		--WriteShort(Save+0x257E,0x06A) --Glide LV1
		WriteShort(Save+0x2580,0x08A) --Scan
		WriteShort(Save+0x2582,0x09E) --Aerial Recovery
		WriteShort(Save+0x2584,0x21B) --Combo Master
		WriteShort(Save+0x2586,0x0A2) --Combo Plus
		WriteShort(Save+0x2588,0x0A2) --Combo Plus
		WriteShort(Save+0x258A,0x0A3) --Air Combo Plus
		WriteShort(Save+0x258C,0x0A3) --Air Combo Plus
		WriteShort(Save+0x258E,0x186) --Combo Boost
		WriteShort(Save+0x2590,0x187) --Air Combo Boost
		WriteShort(Save+0x2592,0x188) --Reaction Boost
		WriteShort(Save+0x2594,0x188) --Reaction Boost
		WriteShort(Save+0x2596,0x189) --Finishing Plus
		WriteShort(Save+0x2598,0x189) --Finishing Plus
		WriteShort(Save+0x259A,0x18A) --Negative Combo
		WriteShort(Save+0x259C,0x18B) --Berserk Charge
		WriteShort(Save+0x259E,0x18C) --Damage Drive
		WriteShort(Save+0x25A0,0x18D) --Drive Boost
		WriteShort(Save+0x25A2,0x18E) --Form Boost
		WriteShort(Save+0x25A4,0x18E) --Form Boost
		WriteShort(Save+0x25A6,0x18F) --Summon Boost
		WriteShort(Save+0x25A8,0x190) --Combination Boost
		WriteShort(Save+0x25AA,0x191) --Experience Boost
		WriteShort(Save+0x25AC,0x192) --Leaf Bracer
		WriteShort(Save+0x25AE,0x193) --Magic Lock-On
		WriteShort(Save+0x25B0,0x195) --Draw
		WriteShort(Save+0x25B2,0x195) --Draw
		WriteShort(Save+0x25B4,0x195) --Draw
		WriteShort(Save+0x25B6,0x196) --Jackpot
		WriteShort(Save+0x25B8,0x197) --Lucky Lucky
		WriteShort(Save+0x25BA,0x197) --Lucky Lucky
		WriteShort(Save+0x25BC,0x197) --Lucky Lucky
		WriteShort(Save+0x25BE,0x21C) --Drive Converter
		WriteShort(Save+0x25C0,0x198) --Fire Boost
		WriteShort(Save+0x25C2,0x199) --Blizzard Boost
		WriteShort(Save+0x25C4,0x19A) --Thunder Boost
		WriteShort(Save+0x25C6,0x19B) --Item Boost
		WriteShort(Save+0x25C8,0x19C) --MP Rage
		WriteShort(Save+0x25CA,0x19D) --MP Haste
		WriteShort(Save+0x25CC,0x1A5) --MP Hastera
		WriteShort(Save+0x25CE,0x19E) --Defender
		WriteShort(Save+0x25D0,0x21E) --Damage Control
		WriteShort(Save+0x25D2,0x19F) --Second Chance
		WriteShort(Save+0x25D4,0x1A0) --Once More
		WriteShort(Save+0x25D6,0x194) --No Experience
	end
	if true then --Keyblades
		WriteByte(Save+0x35A2,1) --Oathkeeper
		WriteByte(Save+0x35A3,1) --Oblivion
		WriteByte(Save+0x367B,1) --Star Seeker
		WriteByte(Save+0x367C,1) --Hidden Dragon
		WriteByte(Save+0x367F,1) --Hero's Crest
		WriteByte(Save+0x3680,1) --Monochrome
		WriteByte(Save+0x3681,1) --Follow the Wind
		WriteByte(Save+0x3682,1) --Circle of Life
		WriteByte(Save+0x3683,1) --Photon Debugger
		WriteByte(Save+0x3684,1) --Gull Wing
		WriteByte(Save+0x3685,1) --Rumbling Rose
		WriteByte(Save+0x3686,1) --Guardian Soul
		WriteByte(Save+0x3687,1) --Wishing Lamp
		WriteByte(Save+0x3688,1) --Decisive Pumpkin
		WriteByte(Save+0x368A,1) --Sweet Memories
		WriteByte(Save+0x368B,1) --Mysterious Abyss
		WriteByte(Save+0x3689,1) --Sleeping Lion
		WriteByte(Save+0x368D,1) --Bond of Flame
		WriteByte(Save+0x3698,1) --Two Become One
		WriteByte(Save+0x368C,1) --Fatal Crest
		WriteByte(Save+0x368E,1) --Fenrir
		WriteByte(Save+0x368F,1) --Ultima Weapon
		WriteByte(Save+0x3699,1) --Winner's Proof
		--WriteByte(Save+0x3651,1) --Struggle Sword
		--WriteByte(Save+0x3690,1) --Struggle Wand
		--WriteByte(Save+0x3691,1) --Struggle Hammer
	end
	if true then --Staves
		WriteByte(Save+0x35EF,1) --Hammer Staff
		WriteByte(Save+0x35F0,1) --Victory Bell
		WriteByte(Save+0x35F2,1) --Comet Staff
		WriteByte(Save+0x35F3,1) --Lord's Broom
		WriteByte(Save+0x35F4,1) --Wisdom Wand
		WriteByte(Save+0x35F1,1) --Meteor Staff
		WriteByte(Save+0x35F5,1) --Rising Dragon
		WriteByte(Save+0x35F7,1) --Shaman's Relic
		WriteByte(Save+0x36B6,1) --Shaman's Relic+
		WriteByte(Save+0x35F6,1) --Nobody Lance
		WriteByte(Save+0x369A,1) --Centurion
		WriteByte(Save+0x369B,1) --Centurion+
		WriteByte(Save+0x367D,1) --Save the Queen
		WriteByte(Save+0x3692,1) --Save the Queen+
		WriteByte(Save+0x369C,1) --Plain Mushroom
		WriteByte(Save+0x369D,1) --Plain Mushroom+
		WriteByte(Save+0x369E,1) --Precious Mushroom
		WriteByte(Save+0x369F,1) --Precious Mushroom+
		WriteByte(Save+0x36A0,1) --Premium Mushroom
	end
	if true then --Shields
		WriteByte(Save+0x35E6,1) --Adamant Shield
		WriteByte(Save+0x35E7,1) --Chain Gear
		WriteByte(Save+0x35E9,1) --Falling Star
		WriteByte(Save+0x35EA,1) --Dreamcloud
		WriteByte(Save+0x35EB,1) --Knight Defender
		WriteByte(Save+0x35E8,1) --Ogre Shield
		WriteByte(Save+0x35EC,1) --Genji Shield
		WriteByte(Save+0x35ED,1) --Akashic Record
		WriteByte(Save+0x36B7,1) --Akashic Record+
		WriteByte(Save+0x35EE,1) --Nobody Guard
		WriteByte(Save+0x36A1,1) --Frozen Pride
		WriteByte(Save+0x36A2,1) --Frozen Pride+
		WriteByte(Save+0x367E,1) --Save the King
		WriteByte(Save+0x3693,1) --Save the King+
		WriteByte(Save+0x36A3,1) --Joyous Mushroom
		WriteByte(Save+0x36A4,1) --Joyous Mushroom+
		WriteByte(Save+0x36A5,1) --Majestic Mushroom
		WriteByte(Save+0x36A6,1) --Majestic Mushroom+
		WriteByte(Save+0x36A7,1) --Ultimate Mushroom
	end
	if true then --Armor
		WriteByte(Save+0x35BC,69) --Elven Bandanna
		WriteByte(Save+0x35BD,69) --Divine Bandanna
		WriteByte(Save+0x35C7,1)  --Protect Belt
		WriteByte(Save+0x35CA,1)  --Gaia Belt
		WriteByte(Save+0x35BE,69) --Power Band
		WriteByte(Save+0x35C6,69) --Buster Band
		WriteByte(Save+0x35D1,1)  --Cosmic Belt
		WriteByte(Save+0x35D7,69) --Fire Bangle
		WriteByte(Save+0x35D8,69) --Fira Bangle
		WriteByte(Save+0x35D9,69) --Firaga Bangle
		WriteByte(Save+0x35DA,69) --Firagun Bangle
		WriteByte(Save+0x35DC,69) --Blizzard Armlet
		WriteByte(Save+0x35DD,69) --Blizzara Armlet
		WriteByte(Save+0x35DE,69) --Blizzaga Armlet
		WriteByte(Save+0x35DF,69) --Blizzagun Armlet
		WriteByte(Save+0x35E2,69) --Thunder Trinket
		WriteByte(Save+0x35E3,69) --Thundara Trinket
		WriteByte(Save+0x35E4,69) --Thundaga Trinket
		WriteByte(Save+0x35E5,69) --Thundagun Trinket
		WriteByte(Save+0x35D2,69) --Shock Charm
		WriteByte(Save+0x35D3,69) --Shock Charm+
		WriteByte(Save+0x35F9,69) --Shadow Anklet
		WriteByte(Save+0x35FB,69) --Dark Anklet
		WriteByte(Save+0x35FC,69) --Midnight Anklet
		WriteByte(Save+0x35FD,69) --Chaos Anklet
		WriteByte(Save+0x3603,1)  --Champion Belt
		WriteByte(Save+0x35FF,69) --Abas Chain
		WriteByte(Save+0x3600,69) --Aegis Chain
		WriteByte(Save+0x3601,69) --Acrisius
		WriteByte(Save+0x3605,69) --Acrisius+
		WriteByte(Save+0x3606,1)  --Cosmic Chain
		WriteByte(Save+0x3604,69) --Petite Ribbon
		WriteByte(Save+0x3602,69) --Ribbon
		WriteByte(Save+0x35D4,1)  --Grand Ribbon
	end
	if true then --Accessory
		WriteByte(Save+0x3587,69) --Ability Ring
		WriteByte(Save+0x3588,69) --Engineer's Ring
		WriteByte(Save+0x3589,69) --Technician's Ring
		WriteByte(Save+0x359F,1)  --Skill Ring
		WriteByte(Save+0x35A0,1)  --Skillful Ring
		WriteByte(Save+0x358A,69) --Expert's Ring
		WriteByte(Save+0x359B,69) --Master's Ring
		WriteByte(Save+0x35AD,1)  --Cosmic Ring
		WriteByte(Save+0x36B5,1)  --Executive's Ring
		WriteByte(Save+0x358B,69) --Sardonyx Ring
		WriteByte(Save+0x358C,69) --Tourmaline Ring
		WriteByte(Save+0x358D,69) --Aquamarine Ring
		WriteByte(Save+0x358E,69) --Garnet Ring
		WriteByte(Save+0x358F,69) --Diamond Ring
		WriteByte(Save+0x3590,69) --Silver Ring
		WriteByte(Save+0x3591,69) --Gold Ring
		WriteByte(Save+0x3592,69) --Platinum Ring
		WriteByte(Save+0x3593,69) --Mythril Ring
		WriteByte(Save+0x359A,69) --Orichalcum Ring
		WriteByte(Save+0x35A6,69) --Soldier Earring
		WriteByte(Save+0x35A7,69) --Fencer Earring
		WriteByte(Save+0x35A8,69) --Mage Earring
		WriteByte(Save+0x35AC,69) --Slayer Earring
		WriteByte(Save+0x35B0,1)  --Medal
		WriteByte(Save+0x359C,69) --Moon Amulet
		WriteByte(Save+0x359E,69) --Star Charm
		WriteByte(Save+0x35B1,1)  --Cosmic Arts
		WriteByte(Save+0x35B2,69) --Shadow Archive
		WriteByte(Save+0x35B7,69) --Shadow Archive+
		WriteByte(Save+0x35B9,69) --Full Bloom
		WriteByte(Save+0x35BB,69) --Full Bloom+
		WriteByte(Save+0x35BA,69) --Draw Ring
		WriteByte(Save+0x35B8,69) --Lucky Ring
	end
	--Tutorial Flags
	BitOr(Save+0x36E8,0x01) --Enable Item in Command Menu
	WriteShort(Save+0x4270,0x1FF) --Pause Menu Tutorial Prompts Seen Flags
	WriteShort(Save+0x4274,0x1FF) --Status Form & Summon Seen Flags
	BitOr(Save+0x49F0,0x03) --Shop Tutorial Prompt Flags (1=Big Shops, 2=Small Shops)
end
end

function GoA()
if Place == 0x1A04 then
	if PrevPlace == 0x1A04 and StatsEdit then
		SetStats()
	end
	local GoAMusic = 0
	local GoAWorld = ReadShort(Save+0x06B0) --GoA EVT
	local MemtAddress = BAR(Sys3,0x08,0x018)
	local RNG = ReadByte(Save+0x1CF8)
	if RNG == 0 then
		WriteByte(Save+0x1CF8,math.random(2))
	end
	if GoAWorld == 0 then
		GoAMusic = 0x89 --A Twinkle in the Sky
		WriteByte(Save+0x1CF8,0) --Reset RNG
	elseif GoAWorld == 1 then
		GoAMusic = 0x36 --Sacred Moon
		MemtAddress = BAR(Sys3,0x08,0x594)
	elseif GoAWorld == 2 then
		GoAMusic = 0x74 --The Home of Dragons
		MemtAddress = BAR(Sys3,0x08,0x560)
	elseif GoAWorld == 3 then
		GoAMusic = 0x65 --Waltz of the Damned
		MemtAddress = BAR(Sys3,0x08,0x4F8)
	elseif GoAWorld == 4 then
		if RNG == 1 then
			GoAMusic = 0x90 --This is Halloween
			MemtAddress = BAR(Sys3,0x08,0x45C)
		elseif RNG == 2 then
			GoAMusic = 0x40 --What a Surprise?!
			MemtAddress = BAR(Sys3,0x08,0x490)
		end
	elseif GoAWorld == 5 then
		GoAMusic = 0x7F --A Day in Agrabah
		MemtAddress = BAR(Sys3,0x08,0x428)
	elseif GoAWorld == 6 then
		if RNG == 1 then
			GoAMusic = 0x67 --Olympus Coliseum
		elseif RNG == 2 then
			GoAMusic = 0x64 --The Underworld
		end
		MemtAddress = BAR(Sys3,0x08,0x38C)
	elseif GoAWorld == 7 then
		GoAMusic = 0xBA --Adventures in the Savannah
		MemtAddress = BAR(Sys3,0x08,0x700)
	elseif GoAWorld == 8 then
		if RNG == 1 then
			GoAMusic = 0x34 --The Afternoon Streets
		elseif RNG == 2 then
			GoAMusic = 0x85 --Magical Mystery
		end
	elseif GoAWorld == 9 then
		GoAMusic = 0x98 --Reviving Hollow Bastion
	elseif GoAWorld == 10 then
		GoAMusic = 0x9A --Nights of the Cursed
		MemtAddress = BAR(Sys3,0x08,0x288)
	elseif GoAWorld == 11 then
		if RNG == 1 then
			GoAMusic = 0x8F --Mickey Mouse Club March
		elseif RNG == 2 then
			GoAMusic = 0xBD --Monochrome Dreams
			MemtAddress = BAR(Sys3,0x08,0x6CC)
		end
	elseif GoAWorld == 12 then
		GoAMusic = 0x87 --Space Paranoids
		MemtAddress = BAR(Sys3,0x08,0x698)
	elseif GoAWorld == 13 then
		if RNG == 1 then
			GoAMusic = 0x76 --Lazy Afternoons
		elseif RNG == 2 then
			GoAMusic = 0x32 --Dive into the Heart
		end
		MemtAddress = BAR(Sys3,0x08,0x0B4)
	elseif GoAWorld == 14 then
		GoAMusic = 0x8D --Winnie the Pooh
	elseif GoAWorld == 15 then
		GoAMusic = 0x81 --Isn't it lovely?
		MemtAddress = BAR(Sys3,0x08,0x734)
	elseif GoAWorld == 22 then
		GoAMusic = 0x78 --Beneath the Ground
	elseif GoAWorld == 25 then
		GoAMusic = 0x44 --Cavern of Remembrance
	end
	WriteShort(BAR(Sys3,0x05,0x22A4),GoAMusic,OnPC)
	WriteShort(BAR(Sys3,0x05,0x22A6),0,OnPC)
	--Change guest party members
	local Party = Save + 0x3544
	local Costume = BAR(Sys3,0x08,0x150)
	local MemtData = ReadArray(MemtAddress,18,OnPC)
	WriteArray(Costume,MemtData,OnPC)
	if GoAWorld == 0x04 and RNG == 2 then --Special case for Santa Jack
		WriteShort(Costume+6,0x060)
	end
	if MemtAddress == BAR(Sys3,0x08,0x018) or MemtAddress == BAR(Sys3,0x08,0x6CC) then --No Guest
		WriteInt(Party,0x12020100)
	elseif MemtAddress == BAR(Sys3,0x08,0x734) or MemtAddress == BAR(Sys3,0x08,0x0B4) then --Roxas & Mermaid Sora
		WriteInt(Party,0x12121200)
	else --Yes Guest
		WriteInt(Party,0x83020100)
	end
	WriteByte(Save+0x3DB0,0) --Mickey points
	if true then --Items
		WriteByte(Save+0x3580,69) --Potion
		WriteByte(Save+0x3581,69) --Hi-Potion
		WriteByte(Save+0x3582,69) --Ether
		WriteByte(Save+0x3583,69) --Elixir
		WriteByte(Save+0x3584,69) --Mega-Potion
		WriteByte(Save+0x3585,69) --Mega-Ether
		WriteByte(Save+0x3586,69) --Megalixir
		WriteByte(Save+0x3664,69) --Drive Recovery
		WriteByte(Save+0x3665,69) --High Drive Recovery
	end
elseif Place == 0x2004 or Place == 0x2104 or Place == 0x2204 or Place == 0x2604 then --Revert costume on AS fights
	local Costume = BAR(Sys3,0x08,0x150)
	local MemtAddress = BAR(Sys3,0x08,0x018)
	local MemtData = ReadArray(MemtAddress,18,OnPC)
	WriteArray(Costume,MemtData,OnPC)
end
--MSN Editing
if ReadInt(MSN+4,OnPC) > 1 then --MSN is loaded
	BitNot(BAR(MSN,0x01,0x05),0x10,OnPC) --Disable Retry
	WriteByte(BAR(MSN,0x01,0x0D),0,OnPC) --Remove bonus level
	local OldMSNType = ReadByte(BAR(MSN,0x01,0x08),OnPC)
	local NewMSNType = 0
	if OldMSNType == 0 then --Can access equipment menu
	elseif OldMSNType == 8 or OldMSNType == 32 then --No continue option
		NewMSNType = 32
	elseif OldMSNType == 5 or OldMSNType == 20 or OldMSNType == 25 then --No help option
		NewMSNType = 25
	elseif OldMSNType == 30 then --Cups
		NewMSNType = 30
	else --Has all options
		NewMSNType = 2
	end
	--Mission ending by room transitioning (crashes on quit/retry)
	if Place == 0x0308 and Events(0x47,0x47,0x47) or --Mountain Trail Run
		Place == 0x0506 and Events(0x6F,0x6F,0x6F) or --Hades Escape
		Place == 0x1004 and Events(0x41,0x41,0x41) or --Ravine Trail Heartless IV
		Place == 0x0411 and Events(0x38,0x38,0x38) then --I/O Tower Hallway Heartless
			NewMSNType = 35
	end
	WriteByte(BAR(MSN,0x01,0x08),NewMSNType,OnPC)
end
end

--[[Unused Bytes Repurposed:
Save+0x1CF1 Abilities Bitmask (Roxas, Ping, Tron)
Save+0x1CF2 STT Fire
Save+0x1CF3 STT Blizzard
Save+0x1CF4 STT Thunder
Save+0x1CF5 STT Cure
Save+0x1CF6 STT Magnet
Save+0x1CF7 STT Reflect
Save+0x1CF8 GoA RNG
[Save+0x1CF9,Save+0x1CFA] STT Keyblade
Save+0x3599 Button Toggle Flag
--]]
