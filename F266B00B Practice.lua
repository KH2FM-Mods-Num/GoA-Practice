function _OnInit()
GameVersion = 0
print('GoA v1.54.2')
GoAOffset = 0x7C
SeedCleared = false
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
		MSN = 0x0BF2C80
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
		MSN = 0x0BF33C0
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
		MSN = 0x0BF33C0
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

function Increment(Address,Value,Min,Max)
local InitValue = ReadByte(Address)
if Buttons() == 'L2' and InitValue > Min then
	WriteByte(Address,InitValue-Value)
	WriteByte(Save+0x3599,1)
elseif Buttons() == 'R2' and InitValue < Max then
	WriteByte(Address,InitValue+Value)
	WriteByte(Save+0x3599,1)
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
TWtNW()
LoD()
BC()
HT()
Ag()
OC()
PL()
TT()
HB()
PR()
DC()
SP()
STT()
AW()
At()
Data()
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
if Place == 0x2002 and Events(0x01,Null,0x01) then --Station of Serenity Weapons
	WriteByte(Pause,2) --Disable Pause
	--Starting Stats
	WriteByte(Slot1+0x1B0,100) --Starting Drive %
	WriteByte(Slot1+0x1B1,5)   --Starting Drive Current
	WriteByte(Slot1+0x1B2,5)   --Starting Drive Max
	BitNot(Save+0x41A5,0x06)   --Default No Summon Animations
	--Tutorial Flags & Form Weapons
	BitOr(Save+0x36E8,0x01)  --Enable Item in Command Menu
	WriteShort(Save+0x4270,0x1FF) --Pause Menu Tutorial Prompts Seen Flags
	WriteShort(Save+0x4274,0x1FF) --Status Form & Summon Seen Flags
	BitOr(Save+0x49F0,0x03) --Shop Tutorial Prompt Flags (1=Big Shops, 2=Small Shops)
	--Start at 2nd Visits
	WriteByte(Save+0x1D9F,5) --Land of Dragons
	WriteByte(Save+0x1D3F,8) --Beast's Castle
	WriteByte(Save+0x1E5F,8) --Halloween Town
	WriteByte(Save+0x1D7F,7) --Agrabah
	WriteByte(Save+0x1D6F,9) --Olympus Coliseum
	WriteByte(Save+0x1DDF,8) --Pride Lands
	WriteByte(Save+0x1D0D,11)--Twilight Town
	WriteByte(Save+0x1D2F,3) --Hollow Bastion
	WriteByte(Save+0x1E9F,6) --Port Royal
	WriteByte(Save+0x1E1F,3) --Disney Castle
	WriteByte(Save+0x1EBF,4) --Space Paranoids
end
end

function GoA()
--Clear Conditions
if not SeedCleared then
	local ObjectiveCount = ReadShort(BAR(Sys3,0x6,0x4F4),OnPC)
	if ObjectiveCount == 0 then
		if ReadByte(Save+0x36B2) > 0 and ReadByte(Save+0x36B3) > 0 and ReadByte(Save+0x36B4) > 0 then --All Proofs Obtained
			SeedCleared = true
		end
	else
		if ReadByte(Save+0x363D) >= ObjectiveCount then --Requisite Objective Count Achieved
			SeedCleared = true
		end
	end
end
--Garden of Assemblage Rearrangement
if Place == 0x1A04 then
	--Open Promise Charm Path
	if SeedCleared and ReadByte(Save+0x3694) > 0 then --Seed Cleared & Promise Charm
		WriteShort(BAR(ARD,0x06,0x05C),0x77A,OnPC) --Text
	end
	--Demyx's Portal Text
	if ReadByte(Save+0x1D2E) > 0 then --Hollow Bastion Cleared
		WriteShort(BAR(ARD,0x05,0x25C),0x779,OnPC) --Radiant Garden
	end
end
--World Map -> Garden of Assemblage
if Place == 0x000F then
	local WarpDoor = false
	if Door == 0x0C then --The World that Never Was
		WarpDoor = 0x15
	elseif Door == 0x03 then --Land of Dragons
		WarpDoor = 0x16
	elseif Door == 0x04 then --Beast's Castle
		WarpDoor = 0x17
	elseif Door == 0x09 then --Halloween Town	
		WarpDoor = 0x18
	elseif Door == 0x0A then --Agrabah
		WarpDoor = 0x19
	elseif Door == 0x05 then --Olympus Coliseum
		WarpDoor = 0x1A
	elseif Door == 0x0B then --Pride Lands
		WarpDoor = 0x1B
	elseif Door == 0x01 then --Twilight Town
		if ReadByte(Save+0x1CFF) == 8 then --Twilight Town
			WarpDoor = 0x1C
		elseif ReadByte(Save+0x1CFF) == 13 then --Simulated Twilight Town
			WarpDoor = 0x21
		end
	elseif Door == 0x02 then --Hollow Bastion
		WarpDoor = 0x1D
	elseif Door == 0x08 then --Port Royal
		WarpDoor = 0x1E
	elseif Door == 0x06 then --Disney Castle
		WarpDoor = 0x1F
	elseif Door == 0x07 then --Atlantica
		WarpDoor = 0x01
	end
	if WarpDoor then
		Warp(0x04,0x1A,WarpDoor)
	end
end
--Visit Locks
if true then
	--Namine's Sketches
	VisitLock(Save+0x3642, 1, Save+0x1CD0, 0x01) --TT_START_1
	--Ice Cream
	VisitLock(Save+0x3649, 1, Save+0x1CD2, 0x10) --TT_INIT
	VisitLock(Save+0x3649, 2, Save+0x1C92, 0x08) --ZZ_TT_CHECK_1_GOA
	VisitLock(Save+0x3649, 3, Save+0x1C92, 0x10) --ZZ_TT_CHECK_2_GOA
	--Membership Card
	VisitLock(Save+0x3643, 1, Save+0x1D1B, 0x08) --HB_INIT
	VisitLock(Save+0x3643, 2, Save+0x1C92, 0x20) --ZZ_HB_CHECK_1_GOA
	VisitLock(Save+0x3643, 0, Save+0x1C92, 0x40) --ZZ_HB_CHECK_2_GOA
	--Beast's Claw
	VisitLock(Save+0x35B3, 1, Save+0x1D31, 0x08) --BB_INIT
	VisitLock(Save+0x35B3, 2, Save+0x1C92, 0x80) --ZZ_BB_CHECK_GOA
	--Battlefields of War
	VisitLock(Save+0x35AE, 1, Save+0x1D53, 0x20) --HE_INIT
	VisitLock(Save+0x35AE, 2, Save+0x1C93, 0x01) --ZZ_HE_CHECK_GOA
	--Scimitar
	VisitLock(Save+0x35C0, 1, Save+0x1D73, 0x02) --AL_INIT
	VisitLock(Save+0x35C0, 2, Save+0x1C93, 0x02) --ZZ_AL_CHECK_GOA
	--Sword of the Ancestors
	VisitLock(Save+0x35AF, 1, Save+0x1D91, 0x01) --MU_INIT
	VisitLock(Save+0x35AF, 2, Save+0x1C93, 0x04) --ZZ_MU_CHECK_GOA
	--Proud Fang
	VisitLock(Save+0x35B5, 1, Save+0x1DD5, 0x04) --LK_INIT
	VisitLock(Save+0x35B5, 2, Save+0x1C94, 0x01) --ZZ_LK_CHECK_GOA
	--Royal Summons (DUMMY 13)
	VisitLock(Save+0x365D, 1, Save+0x1E12, 0x08) --DC_INIT
	VisitLock(Save+0x365D, 2, Save+0x1C94, 0x20) --ZZ_DC_CHECK_GOA
	--Bone Fist
	VisitLock(Save+0x35B4, 1, Save+0x1E56, 0x08) --NM_INIT
	VisitLock(Save+0x35B4, 2, Save+0x1C94, 0x40) --ZZ_NM_CHECK_GOA
	--Skill and Crossbones
	VisitLock(Save+0x35B6, 1, Save+0x1E99, 0x04) --CA_INIT
	VisitLock(Save+0x35B6, 2, Save+0x1C94, 0x80) --ZZ_CA_CHECK_GOA
	--Identity Disk
	VisitLock(Save+0x35C2, 1, Save+0x1EB5, 0x20) --TR_INIT
	VisitLock(Save+0x35C2, 2, Save+0x1C95, 0x01) --ZZ_TR_CHECK_GOA
	--Way to the Dawn
	VisitLock(Save+0x35C1, 1, Save+0x1C95, 0x02) --ZZ_EH_CHECK_1_GOA
	VisitLock(Save+0x35C1, 2, Save+0x1C95, 0x04) --ZZ_EH_CHECK_2_GOA
else --Remove the item requirements
	--Namine's Sketches
	VisitLock(Save+0x3642, 0, Save+0x1CD0, 0x01) --TT_START_1
	--Ice Cream
	VisitLock(Save+0x3649, 0, Save+0x1CD2, 0x10) --TT_INIT
	VisitLock(Save+0x3649, 0, Save+0x1C92, 0x08) --ZZ_TT_CHECK_1_GOA
	VisitLock(Save+0x3649, 0, Save+0x1C92, 0x10) --ZZ_TT_CHECK_2_GOA
	--Membership Card
	VisitLock(Save+0x3643, 0, Save+0x1D1B, 0x08) --HB_INIT
	VisitLock(Save+0x3643, 0, Save+0x1C92, 0x20) --ZZ_HB_CHECK_1_GOA
	VisitLock(Save+0x3643, 0, Save+0x1C92, 0x40) --ZZ_HB_CHECK_2_GOA
	--Beast's Claw
	VisitLock(Save+0x35B3, 0, Save+0x1D31, 0x08) --BB_INIT
	VisitLock(Save+0x35B3, 0, Save+0x1C92, 0x80) --ZZ_BB_CHECK_GOA
	--Battlefields of War
	VisitLock(Save+0x35AE, 0, Save+0x1D53, 0x20) --HE_INIT
	VisitLock(Save+0x35AE, 0, Save+0x1C93, 0x01) --ZZ_HE_CHECK_GOA
	--Scimitar
	VisitLock(Save+0x35C0, 0, Save+0x1D73, 0x02) --AL_INIT
	VisitLock(Save+0x35C0, 0, Save+0x1C93, 0x02) --ZZ_AL_CHECK_GOA
	--Sword of the Ancestors
	VisitLock(Save+0x35AF, 0, Save+0x1D91, 0x01) --MU_INIT
	VisitLock(Save+0x35AF, 0, Save+0x1C93, 0x04) --ZZ_MU_CHECK_GOA
	--Proud Fang
	VisitLock(Save+0x35B5, 0, Save+0x1DD5, 0x04) --LK_INIT
	VisitLock(Save+0x35B5, 0, Save+0x1C94, 0x01) --ZZ_LK_CHECK_GOA
	--Royal Summons (DUMMY 13)
	VisitLock(Save+0x365D, 0, Save+0x1E12, 0x08) --DC_INIT
	VisitLock(Save+0x365D, 0, Save+0x1C94, 0x20) --ZZ_DC_CHECK_GOA
	--Bone Fist
	VisitLock(Save+0x35B4, 0, Save+0x1E56, 0x08) --NM_INIT
	VisitLock(Save+0x35B4, 0, Save+0x1C94, 0x40) --ZZ_NM_CHECK_GOA
	--Skill and Crossbones
	VisitLock(Save+0x35B6, 0, Save+0x1E99, 0x04) --CA_INIT
	VisitLock(Save+0x35B6, 0, Save+0x1C94, 0x80) --ZZ_CA_CHECK_GOA
	--Identity Disk
	VisitLock(Save+0x35C2, 0, Save+0x1EB5, 0x20) --TR_INIT
	VisitLock(Save+0x35C2, 0, Save+0x1C95, 0x01) --ZZ_TR_CHECK_GOA
	--Way to the Dawn
	VisitLock(Save+0x35C1, 0, Save+0x1C95, 0x02) --ZZ_EH_CHECK_1_GOA
	VisitLock(Save+0x35C1, 0, Save+0x1C95, 0x04) --ZZ_EH_CHECK_2_GOA

	--Disable GoA Visit Skip
	--BitOr(Save+0x1CED,0x01) --TT_MISTERY_SKIP_GOA
	--BitOr(Save+0x1D20,0x20) --HB_SCENARIO_5_SKIP_GOA
	--BitOr(Save+0x1DB6,0x08) --PO_SCENARIO_0_SKIP_GOA
	--BitOr(Save+0x1EB1,0x01) --TR_LIGHTCYCLE_SKIP_GOA
end
--Battle Level
if true then
	local Bitmask = 0x00001
	local Visit
	--Bitmask 0x00001 for all Lv  1
	--Bitmask 0x00002 for all Lv 50
	--Bitmask 0x00004 for all Lv 80
	--Bitmask 0x00008 for all Lv 99
	if World == 0x02 then --Twilight Town & Simulated Twilight Town
		Visit = ReadByte(Save+0x3FF5)
		if Visit == 1 or Visit == 2 or Visit == 3 then
			Bitmask = 0x00040
		elseif Visit == 4 or Visit == 5 then
			Bitmask = 0x00020
		elseif Visit == 6 then
			Bitmask = 0x00010
		elseif Visit == 7 or Visit == 8 then
			Bitmask = 0x00800
		elseif Visit == 9 then
			Bitmask = 0x00200
		elseif Visit == 10 then
			Bitmask = 0x00100
		end
		--0x00080 actual TT7
		--0x00400 post-HB4
		--Lv 1, 2, 3, 6, 7, 28, 34, 47
	elseif World == 0x04 then --Hollow Bastion
		Visit = ReadByte(Save+0x3FFD)
		if Visit == 1 or Visit == 2 or Visit == 3 then
			Bitmask = 0x00200
		elseif Visit == 4 then
			Bitmask = 0x00010
		elseif Visit == 5 then
			Bitmask = 0x00080
		end
		--0x00020 actual HB2 & HB3
		--0x00040 HB4 pre-SP1
		--0x00100 post-HB4
		--Lv 8, 15, 28, 30, 34, 45
	elseif World == 0x05 then --Beast's Castle
		Visit = ReadByte(Save+0x4001)
		if Visit == 1 then
			Bitmask = 0x00020
		elseif Visit == 2 then
			Bitmask = 0x00010
		end
		--Lv 13, 36
	elseif World == 0x06 then --Olympus Coliseum
		Visit = ReadByte(Save+0x4005)
		if Visit == 1 then
			Bitmask = 0x00020
		elseif Visit == 2 then
			Bitmask = 0x00010
		end
		--Lv 16, 39
	elseif World == 0x07 then --Agrabah
		Visit = ReadByte(Save+0x4009)
		if Visit == 1 then
			Bitmask = 0x00040
		elseif Visit == 2 then
			Bitmask = 0x00010
		end
		--0x00020 AG1 post HB4
		--Lv 22, 38, 40
	elseif World == 0x08 then --The Land of Dragons
		Visit = ReadByte(Save+0x400D)
		if Visit == 1 then
			Bitmask = 0x00020
		elseif Visit == 2 then
			Bitmask = 0x00010
		end
		--Lv 10, 35
	elseif World == 0x09 then --100 Acre Wood
		Bitmask = 0x00010
		--Lv 1
	elseif World == 0x0A then --Pride Lands
		Visit = ReadByte(Save+0x4015)
		if Visit == 1 then
			Bitmask = 0x00040
		elseif Visit == 2 then
			Bitmask = 0x00010
		end
		--0x00020 PL1 post HB4
		--Lv 26, 41, 43
	elseif World == 0x0C or World == 0x0D then --Disney Castle & Timeless River
		Bitmask = 0x00010
		if ReadByte(Save+0x1E1E) > 0 then --Post-HB4
			Bitmask = 0x00020
		end
		--Lv 18, 34 for DC
		--Lv 19, 34 for TR
	elseif World == 0x0E then --Halloween Town
		Visit = ReadByte(Save+0x4025)
		if Visit == 1 then
			Bitmask = 0x00040
		elseif Visit == 2 then
			Bitmask = 0x00010
		end
		--0x00020 HT1 post HB4
		--Lv 24, 39, 41
	elseif World == 0x10 then --Port Royal
		Visit = ReadByte(Save+0x402D)
		if Visit == 1 then
			Bitmask = 0x00020
		elseif Visit == 2 then
			Bitmask = 0x00010
		end
		--Lv 20, 37
	elseif World == 0x11 then --Space Paranoids
		Visit = ReadByte(Save+0x4031)
		if Visit == 1 then
			Bitmask = 0x00040
		elseif Visit == 2 then
			Bitmask = 0x00010
		end
		--0x00020 post HB4
		--Lv 28, 34, 45
	elseif World == 0x12 then --The World that Never Was
		Bitmask = 0x00010
		--Lv 50
	end
	WriteInt(Save+0x3724,Bitmask)
end
--Fix Genie Crash
if ReadByte(Save+0x36C4)&0x10 == 0x10 then --If Lamp Charm is obtained
	local CurSubmenu
	if not OnPC then
		CurSubmenu = ReadInt(Menu2)
	else
		CurSubmenu = ReadLong(Menu2)
	end
	CurSubmenu = ReadByte(CurSubmenu,OnPC)
	if CurSubmenu == 7 and ReadByte(Save+0x36C0)&0x56 == 0x00 then --In Summon menu without Forms
		BitOr(Save+0x36C0,0x02) --Add Valor Form
		BitOr(Save+0x06B2,0x01)
	elseif ReadShort(React) == 0x059 and ReadByte(Save+0x36C0)&0x56 == 0x00 then --Genie in Auto Summon RC without Forms
		BitOr(Save+0x36C0,0x02) --Add Valor Form
		BitOr(Save+0x06B2,0x01)
	elseif CurSubmenu ~= 7 and ReadShort(React) ~= 0x059 and ReadByte(Save+0x06B2)&0x01==0x01 then --None of the above
		BitNot(Save+0x36C0,0x02) --Remove Valor Form
		BitNot(Save+0x06B2,0x01)
	end
end
--Invincibility on Cutscenes
if ReadByte(Cntrl) == 3 then --Cutscene
	WriteByte(Slot1+0x1AE,0)
else --Gameplay
	WriteByte(Slot1+0x1AE,100)
end
--Progressive Growth Abilities & Fixed Trinity Limit Slot
for Slot = 0,68 do
	local Current = Save + 0x2544 + 2*Slot
	local Ability = ReadShort(Current) & 0x0FFF
	local Initial = ReadShort(Current) & 0xF000
	if Ability >= 0x05E and Ability <= 0x061 then --High Jump
		local Slot70 = Save+0x25CE
		WriteShort(Current,0)
		if ReadShort(Slot70)|0x8000 < 0x805E then
			WriteShort(Slot70,0x005E|Initial)
		elseif ReadShort(Slot70)|0x8000 < 0x8061 then
			WriteShort(Slot70,ReadShort(Slot70)+1)
		end
	elseif Ability >= 0x062 and Ability <= 0x065 then --Quick Run
		local Slot71 = Save+0x25D0
		WriteShort(Current,0)
		if ReadShort(Slot71)|0x8000 < 0x8062 then
			WriteShort(Slot71,0x0062|Initial)
		elseif ReadShort(Slot71)|0x8000 < 0x8065 then
			WriteShort(Slot71,ReadShort(Slot71)+1)
		end
	elseif Ability >= 0x234 and Ability <= 0x237 then --Dodge Roll
		local Slot72 = Save+0x25D2
		WriteShort(Current,0)
		if ReadShort(Slot72)|0x8000 < 0x8234 then
			WriteShort(Slot72,0x0234|Initial)
		elseif ReadShort(Slot72)|0x8000 < 0x8237 then
			WriteShort(Slot72,ReadShort(Slot72)+1)
		end
	elseif Ability >= 0x066 and Ability <= 0x069 then --Aerial Dodge
		local Slot73 = Save+0x25D4
		WriteShort(Current,0)
		if ReadShort(Slot73)|0x8000 < 0x8066 then
			WriteShort(Slot73,0x0066|Initial)
		elseif ReadShort(Slot73)|0x8000 < 0x8069 then
			WriteShort(Slot73,ReadShort(Slot73)+1)
		end
	elseif Ability >= 0x06A and Ability <= 0x06D then --Glide
		local Slot74 = Save+0x25D6
		WriteShort(Current,0)
		if ReadShort(Slot74)|0x8000 < 0x806A then
			WriteShort(Slot74,0x006A|Initial)
		elseif ReadShort(Slot74)|0x8000 < 0x806D then
			WriteShort(Slot74,ReadShort(Slot74)+1)
		end
	elseif Ability == 0x0C6 and false then --Trinity Limit
		WriteShort(Current,0)
		WriteShort(Save+0x25D8,0x00C6)
	end
end
--Remove Growth Abilities from Forms
if ReadByte(BAR(Btl0,0x10,0x41),0,OnPC) ~= 0 then
	for i = 0,34 do
		WriteByte(BAR(Btl0,0x10,0x41+0x8*i),0,OnPC) --Remove Innate Growth Abilities
	end
end
--Growth Abilities during Forms
if true then
	local Growth = {0x805E,0x8062,0x8234,0x8066,0x806A}
	for form = 0,4 do --Adjust Form Movement
		local FormAddress = Save + 0x32F6 + 0x38*form
		for level = 0,6 do
			if ReadByte(FormAddress) == level+1 then
				WriteShort(FormAddress+6, Growth[form+1] + math.floor(level/2))
			end
		end
	end
end
--Munny Pouch (Olette)
while ReadByte(Save+0x363C) > ReadByte(Save+0x35C4) do
	WriteInt(Save+0x2440,ReadInt(Save+0x2440)+5000)
	WriteByte(Save+0x35C4,ReadByte(Save+0x35C4)+1)
end
--Munny Pouch (Mickey)
while ReadByte(Save+0x3695) > ReadByte(Save+0x35C5) do
	WriteInt(Save+0x2440,ReadInt(Save+0x2440)+5000)
	WriteByte(Save+0x35C5,ReadByte(Save+0x35C5)+1)
end
--DUMMY 23 = Maximum HP Increased!
while ReadByte(Save+0x3671) > 0 do
	local Bonus
	if ReadByte(Save+0x2498) < 3 then --Non-Critical
		Bonus = 5
	else --Critical
		Bonus = 2
	end
	WriteInt(Slot1+0x000,ReadInt(Slot1+0x000)+Bonus)
	WriteInt(Slot1+0x004,ReadInt(Slot1+0x004)+Bonus)
	WriteByte(Save+0x3671,ReadByte(Save+0x3671)-1)
end
--DUMMY 24 = Maximum MP Increased!
while ReadByte(Save+0x3672) > 0 do
	local Bonus
	if ReadByte(Save+0x2498) < 3 then --Non-Critical
		Bonus = 10
	else --Critical
		Bonus = 5
	end
	WriteInt(Slot1+0x180,ReadInt(Slot1+0x180)+Bonus)
	WriteInt(Slot1+0x184,ReadInt(Slot1+0x184)+Bonus)
	WriteByte(Save+0x3672,ReadByte(Save+0x3672)-1)
end
--DUMMY 25 = Drive Gauge Powered Up!
while ReadByte(Save+0x3673) > 0 do
	if ReadByte(Slot1+0x1B2) < 9 then
		WriteByte(Slot1+0x1B1,ReadByte(Slot1+0x1B1)+1)
		WriteByte(Slot1+0x1B2,ReadByte(Slot1+0x1B2)+1)
	end
	WriteByte(Save+0x3673,ReadByte(Save+0x3673)-1)
end
--DUMMY 26 = Gained Armor Slot!
while ReadByte(Save+0x3674) > 0 do
	if ReadByte(Save+0x2500) < 8 then
		WriteByte(Save+0x2500,ReadByte(Save+0x2500)+1)
	end
	WriteByte(Save+0x3674,ReadByte(Save+0x3674)-1)
end
--DUMMY 27 = Gained Accessory Slot!
while ReadByte(Save+0x3675) > 0 do
	if ReadByte(Save+0x2501) < 8 then
		WriteByte(Save+0x2501,ReadByte(Save+0x2501)+1)
	end
	WriteByte(Save+0x3675,ReadByte(Save+0x3675)-1)
end
--DUMMY 16 = Gained Item Slot!
while ReadByte(Save+0x3660) > 0 do
	if ReadByte(Save+0x2502) < 8 then
		WriteByte(Save+0x2502,ReadByte(Save+0x2502)+1)
	end
	WriteByte(Save+0x3660,ReadByte(Save+0x3660)-1)
end
--Donald's Staff Active Abilities
if true then
	local Staff   = ReadShort(Save+0x2604)
	local Ability = {} --Offset for staff's ability within 03system.bar's item
	Ability[0x04B] = 0x48A --Mage's Staff
	Ability[0x094] = 0x49A --Hammer Staff
	Ability[0x095] = 0x4AA --Victory Bell
	Ability[0x097] = 0x4CA --Comet Staff
	Ability[0x098] = 0x4DA --Lord's Broom
	Ability[0x099] = 0x4EA --Wisdom Wand
	Ability[0x096] = 0x4BA --Meteor Staff
	Ability[0x09A] = 0x4FA --Rising Dragon
	Ability[0x09C] = 0x51A --Shaman's Relic
	Ability[0x258] = 0x95A --Shaman's Relic+
	Ability[0x09B] = 0x50A --Nobody Lance
	Ability[0x221] = 0x86A --Centurion
	Ability[0x222] = 0x87A --Centurion+
	Ability[0x1E2] = 0x6DA --Save the Queen
	Ability[0x1F7] = 0x82A --Save the Queen+
	Ability[0x223] = 0x88A --Plain Mushroom
	Ability[0x224] = 0x89A --Plain Mushroom+
	Ability[0x225] = 0x8AA --Precious Mushroom
	Ability[0x226] = 0x8BA --Precious Mushroom+
	Ability[0x227] = 0x8CA --Premium Mushroom
	Ability[0x0A1] = 0x52A --Detection Staff
	if Ability[Staff] ~= nil then
		local StatOffset = 0x8 + ReadInt(BAR(Sys3,0x6,4),OnPC) * 0x18
		Ability = ReadShort(BAR(Sys3,0x6,StatOffset+Ability[Staff]),OnPC) --Currently-equipped staff's ability
		if Ability == 0x0A5 then --Donald Fire
			WriteShort(Save+0x26F6,0x80A5)
			WriteByte(BAR(Sys3,0x6,0x168F),0,OnPC)
		elseif Ability == 0x0A6 then --Donald Blizzard
			WriteShort(Save+0x26F6,0x80A6)
			WriteByte(BAR(Sys3,0x6,0x16A7),0,OnPC)
		elseif Ability == 0x0A7 then --Donald Thunder
			WriteShort(Save+0x26F6,0x80A7)
			WriteByte(BAR(Sys3,0x6,0x16BF),0,OnPC)
		elseif Ability == 0x0A8 then --Donald Cure
			WriteShort(Save+0x26F6,0x80A8)
			WriteByte(BAR(Sys3,0x6,0x16D7),0,OnPC)
		elseif ReadShort(Save+0x26F6) ~= 0 then
			WriteShort(Save+0x26F6,0) --Remove Ability Slot 80
			WriteByte(BAR(Sys3,0x6,0x168F),2,OnPC) --Restore Original AP Costs
			WriteByte(BAR(Sys3,0x6,0x16A7),2,OnPC)
			WriteByte(BAR(Sys3,0x6,0x16BF),2,OnPC)
			WriteByte(BAR(Sys3,0x6,0x16D7),3,OnPC)
		end
	end
end
--Goofy's Shield Active Abilities
if true then
	local Shield  = ReadShort(Save+0x2718)
	local Ability = {} --Offset for shield's ability within 03system.bar's item
	Ability[0x031] = 0x53A --Knight's Shield
	Ability[0x08B] = 0x54A --Adamant Shield
	Ability[0x08C] = 0x55A --Chain Gear
	Ability[0x08E] = 0x57A --Falling Star
	Ability[0x08F] = 0x58A --Dreamcloud
	Ability[0x090] = 0x59A --Knight Defender
	Ability[0x08D] = 0x56A --Ogre Shield
	Ability[0x091] = 0x5AA --Genji Shield
	Ability[0x092] = 0x5BA --Akashic Record
	Ability[0x259] = 0x96A --Akashic Record+
	Ability[0x093] = 0x5CA --Nobody Guard
	Ability[0x228] = 0x8DA --Frozen Pride
	Ability[0x229] = 0x8EA --Frozen Pride+
	Ability[0x1E3] = 0x6EA --Save the King
	Ability[0x1F8] = 0x83A --Save the King+
	Ability[0x22A] = 0x8FA --Joyous Mushroom
	Ability[0x22B] = 0x90A --Joyous Mushroom+
	Ability[0x22C] = 0x91A --Majestic Mushroom
	Ability[0x22D] = 0x92A --Majestic Mushroom+
	Ability[0x22E] = 0x93A --Ultimate Mushroom
	Ability[0x032] = 0x5DA --Detection Shield
	Ability[0x033] = 0x5EA --Test the King
	if Ability[Shield] ~= nil then
		local StatOffset = 0x8 + ReadInt(BAR(Sys3,0x6,4),OnPC) * 0x18
		Ability = ReadShort(BAR(Sys3,0x6,StatOffset+Ability[Shield]),OnPC) --Currently-equipped shield's ability
		if Ability == 0x1A7 then --Goofy Tornado
			WriteShort(Save+0x280A,0x81A7)
			WriteByte(BAR(Sys3,0x6,0x16EF),0,OnPC)
		elseif Ability == 0x1AD then --Goofy Bash
			WriteShort(Save+0x280A,0x81AD)
			WriteByte(BAR(Sys3,0x6,0x1707),0,OnPC)
		elseif Ability == 0x1A9 then --Goofy Turbo
			WriteShort(Save+0x280A,0x81A9)
			WriteByte(BAR(Sys3,0x6,0x171F),0,OnPC)
		elseif ReadShort(Save+0x280A) ~= 0 then
			WriteShort(Save+0x280A,0) --Remove Ability Slot 80
			WriteByte(BAR(Sys3,0x6,0x16EF),2,OnPC) --Restore Original AP Costs
			WriteByte(BAR(Sys3,0x6,0x1707),2,OnPC)
			WriteByte(BAR(Sys3,0x6,0x171F),2,OnPC)
		end
	end
end
--Show all items in shops (ASSEMBLY edit)
if not OnPC then
	WriteInt(0x264250,0)
elseif ReadLong(0x2FAD62) == 0x43B70F0D74D68541 then --Epic Global
	WriteByte(0x2FAD66,0)
elseif ReadLong(0x2FABA2) == 0x43B70F0D74D68541 then --Epic JP
	WriteByte(0x2FABA6,0)
elseif ReadLong(0x2FB8A2) == 0x43B70F0D74D68541 then --Steam Global
	WriteByte(0x2FB8A6,0)
elseif ReadLong(0x2FB622) == 0x43B70F0D74D68541 then --Steam JP
	WriteByte(0x2FB626,0)
end
--Alternate Party Models (adding new UCM using MEMT causes problems when shopping)
if World == 0x0C and Place ~= 0x070C then --Mage & Knight (KH I)
	WriteString(Obj0+0x16F0,'P_EX020_DC\0',OnPC)
	WriteString(Obj0+0x1750,'P_EX030_DC\0',OnPC)
	WriteString(Obj0+0x3250,'P_EX020_DC_ANGRY_NPC\0',OnPC)
	WriteString(Obj0+0x40F0,'H_ZZ020_DC\0',OnPC)
	WriteString(Obj0+0x4150,'H_ZZ030_DC\0',OnPC)
elseif Place == 0x2004 or Place == 0x2104 or Place == 0x2204 or Place == 0x2604 then --Casual (CoM)
	WriteString(Obj0+0x16F0,'P_EX020_CM\0',OnPC)
	WriteString(Obj0+0x1750,'P_EX030_CM\0',OnPC)
elseif ReadString(Obj0+0x16F0,8,OnPC) ~= 'P_EX020\0' then --Revert costume changes
	WriteString(Obj0+0x16F0,'P_EX020\0',OnPC)
	WriteString(Obj0+0x1750,'P_EX030\0',OnPC)
	WriteString(Obj0+0x3250,'P_EX020_ANGRY_NPC\0',OnPC)
	WriteString(Obj0+0x40F0,'H_ZZ020\0',OnPC)
	WriteString(Obj0+0x4150,'H_ZZ030\0',OnPC)
end
--Navigational Map Unlocks Valor Form
if ReadByte(Save+0x36C0)&0x80 == 0x80 then
	BitOr(Save+0x36C0,0x02)
end
--Window of Time Map 2 Unlocks Final Form
if ReadByte(Save+0x36C2)&0x02 == 0x02 then
	BitOr(Save+0x36C0,0x10)
end
--[[Enable Anti Form Forcing
if ReadByte(Save+0x3524) == 6 then --In Anti Form
	BitOr(Save+0x36C0,0x20) --Unlocks Anti Form
end--]]
--Anti Form Costs Max Drive Instead of a Static 9.
if ReadByte(BAR(Sys3,0x2,0x0264),OnPC) >= 5 and ReadByte(Slot1+0x1B2) >= 5 then
	WriteByte(BAR(Sys3,0x2,0x0264),ReadByte(Slot1+0x1B2),OnPC)
end
end

function NewGame()
--Before New Game
if ReadShort(Btl0+0x31A6C) == 0 then --Vanilla Lion Sora Abilities
	WriteShort(Btl0+0x31A6C,0x820E) --Dash
	WriteShort(Btl0+0x31A6E,0x820D) --Running Tackle
	WriteString(Obj0+0x13450,'SHOP_POINT\0') --Wallace -> Moogle
	WriteString(Obj0+0x13470,'N_EX960_RTN.mset\0')
	WriteShort(Sys3+0x16F40,0x001) --Stock Potion
	WriteShort(Sys3+0x16F42,0x003) --Stock Ether
end
--Start New Game 1
if Place == 0x0102 and Events(0x34,0x34,0x34) then --Opening Cutscene
	WriteShort(Save+0x03D0,0x01) --Station of Serenity MAP (Dream Weapons)
	WriteShort(Save+0x03D4,0x01) --Station of Serenity EVT
	if not OnPC then
		Warp(0x02,0x20,0x32,0x01,0x00,0x01) --Not warping here on PS2 causes freeze after skipping GoA Activation scene
	else
		Spawn('Short',0x03,0x300,0x01) --Day 1 Start -> Station of Serenity Weapons
		Spawn('Short',0x03,0x304,0x20)
		Spawn('Short',0x03,0x306,0x32)
		Spawn('Short',0x03,0x308,0x00)
		WriteByte(CutSkp,1) --Warping earlier on PC causes SoS Wallpaper
	end
end
--Start New Game 2
if Place == 0x2002 then
	Spawn('Short',0x0A,0x0E0,0x01) --Station of Serenity Nobodies -> Garden of Assemblage
	Spawn('Short',0x0A,0x0E2,0x04)
	Spawn('Short',0x0A,0x0E4,0x1A)
	Spawn('Short',0x0A,0x0E6,0x32)
	Spawn('Short',0x0A,0x0E8,0x00)
	Spawn('Short',0x0E,0x034,0x745) --Dusk -> Mickey
	Spawn('Short',0x0E,0x074,0x433) --Dusk -> Donald
	Spawn('Short',0x0E,0x0B4,0x434) --Dusk -> Goofy
	if Events(0x01,Null,0x01) then --Station of Serenity Weapons
		BitNot(Save+0x1CD2,0x80) --TT_SCENARIO_1_START (Show Gameplay Elements)
		BitOr(Save+0x1CEB,0x08)  --TT_ROXAS_START (Prepare Roxas' Flag)
		BitOr(Save+0x1CEA,0x01)  --TT_ROXAS_END (Play as Sora)
		BitOr(Save+0x1CEA,0x02)  --TT_SORA_OLD_END (Play as KH2 Sora)
		BitOr(Save+0x239E,0x08)  --Show Journal
		WriteByte(Pause,2) --Disable Pause
		if ReadInt(CutLen) == 0x246 then --Dusks attack
			WriteByte(CutSkp,1)
		end
		--Starting Stats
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
			WriteShort(Save+0x2576,0x05E) --High Jump LV1
			WriteShort(Save+0x2578,0x062) --Quick Run LV1
			WriteShort(Save+0x257A,0x234) --Dodge Roll LV1
			WriteShort(Save+0x257C,0x066) --Aerial Dodge LV1
			WriteShort(Save+0x257E,0x06A) --Glide LV1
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
		if true then --Donald
			WriteByte(Save+0x260C,100) --AP Boost
			WriteByte(Save+0x2614,2)   --Armor Slot
			WriteByte(Save+0x2615,3)   --Accessory Slot
			WriteByte(Save+0x2616,4)   --Item Slot
			WriteShort(Save+0x2658,0x0A5) --Donald Fire 
			WriteShort(Save+0x265A,0x0A6) --Donald Blizzard
			WriteShort(Save+0x265C,0x80A7)--Donald Thunder
			WriteShort(Save+0x265E,0x80A8)--Donald Cure
			WriteShort(Save+0x2660,0x0C7) --Fantasia
			WriteShort(Save+0x2662,0x0C8) --Flare Force
			WriteShort(Save+0x2664,0x195) --Draw
			WriteShort(Save+0x2666,0x196) --Jackpot
			WriteShort(Save+0x2668,0x197) --Lucky Lucky
			WriteShort(Save+0x266A,0x198) --Fire Boost
			WriteShort(Save+0x266C,0x199) --Blizzard Boost
			WriteShort(Save+0x266E,0x19A) --Thunder Boost
			WriteShort(Save+0x2670,0x19C) --MP Rage
			WriteShort(Save+0x2672,0x1A5) --MP Hastera
			WriteShort(Save+0x2674,0x1A1) --Auto Limit
			WriteShort(Save+0x2676,0x1A3) --Hyper Healing
			WriteShort(Save+0x2678,0x1A4) --Auto Healing
		end
		if true then --Goofy
			WriteByte(Save+0x2720,100) --AP Boost
			WriteByte(Save+0x2728,3)   --Armor Slot
			WriteByte(Save+0x2729,2)   --Accessory Slot
			WriteByte(Save+0x272A,6)   --Item Slot
			WriteShort(Save+0x276C,0x1A7) --Goofy Tornado
			WriteShort(Save+0x276E,0x81AD)--Goofy Bash
			WriteShort(Save+0x2770,0x1A9) --Goofy Turbo
			WriteShort(Save+0x2772,0x0C9) --Tornado Fusion
			WriteShort(Save+0x2774,0x0CA) --Teamwork
			WriteShort(Save+0x2776,0x195) --Draw
			WriteShort(Save+0x2778,0x196) --Jackpot
			WriteShort(Save+0x277A,0x197) --Lucky Lucky
			WriteShort(Save+0x277C,0x819B)--Item Boost
			WriteShort(Save+0x277E,0x19C) --MP Rage
			WriteShort(Save+0x2780,0x19E) --Defender
			WriteShort(Save+0x2782,0x21E) --Damage Control
			WriteShort(Save+0x2784,0x19F) --Second Chance
			WriteShort(Save+0x2786,0x1A0) --Once More
			WriteShort(Save+0x2788,0x1A1) --Auto Limit
			WriteShort(Save+0x278A,0x1A2) --Auto Change
			WriteShort(Save+0x278C,0x1A3) --Hyper Healing
			WriteShort(Save+0x278E,0x1A4) --Auto Healing
		end
		if true then --Mulan
			WriteByte(Save+0x2A5C,8) --AP Boost
			WriteShort(Save+0x2AAC,0x1A3) --Hyper Healing
			WriteShort(Save+0x2AAE,0x80CF)--Dragonblaze
			WriteShort(Save+0x2AB0,0x81B2)--Mushu Fire
			WriteShort(Save+0x2AB2,0x81B3)--Flametongue
			WriteShort(Save+0x2AB4,0x1A1) --Auto Limit
			WriteShort(Save+0x2AB6,0x198) --Fire Boost
		end
		if true then --Tron
			WriteByte(Save+0x30D4,8) --AP Boost
			WriteShort(Save+0x3126,0x80D3)--Complete Compilement
			WriteShort(Save+0x3128,0x81BC)--Scouting Disk
			WriteShort(Save+0x312A,0x80D7)--Pulsing Thunder
			WriteShort(Save+0x312C,0x1A1) --Auto Limit
			WriteShort(Save+0x312E,0x19A) --Thunder Boost
			WriteShort(Save+0x3130,0x19D) --MP Haste
		end
		--Starting Items
		WriteByte(Save+0x3666,99) --Power Boost
		WriteByte(Save+0x3667,99) --Magic Boost
		WriteByte(Save+0x3668,99) --Defense Boost
		WriteByte(Save+0x3669,99) --AP Boost
		if true then --Magic, Forms, Summons
			BitOr(Save+0x36C0,0x5F) --Forms & Summons
			BitOr(Save+0x36C4,0x30) --Genie & Peter Pan
			BitOr(Save+0x36CA,0x08) --Limit Form
			WriteByte(Save+0x3594,1) --Fire
			WriteByte(Save+0x3595,1) --Blizzard
			WriteByte(Save+0x3596,1) --Thunder
			WriteByte(Save+0x3597,1) --Cure
			WriteByte(Save+0x35CF,1) --Magnet
			WriteByte(Save+0x35D0,1) --Reflect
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
			WriteByte(Save+0x3651,1) --Struggle Sword
			WriteByte(Save+0x3690,1) --Struggle Wand
			WriteByte(Save+0x3691,1) --Struggle Hammer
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
		--Tutorial Flags & Form Weapons
		BitOr(Save+0x239E,0x0F)  --Pause Menu (1=Items, 2=Party, 4=Customize, 8=Journal)
		BitNot(Save+0x239E,0x80) --Show Struggle Bats Outside STT
		BitOr(Save+0x36E8,0x01)  --Enable Item in Command Menu
		WriteShort(Save+0x32F4,0x051) --Valor Form equips FAKE
		WriteShort(Save+0x339C,0x02C) --Master Form equips Detection Saber
		WriteShort(Save+0x33D4,0x02D) --Final Form equips Edge of Ultima
		WriteShort(Save+0x4270,0x1FF) --Pause Menu Tutorial Prompts Seen Flags
		WriteShort(Save+0x4274,0x1FF) --Status Form & Summon Seen Flags
		BitOr(Save+0x49F0,0x03) --Shop Tutorial Prompt Flags (1=Big Shops, 2=Small Shops)
		--Unlock Data Portals
		WriteShort(Save+0x06AC,0x02) --Garden of Assemblage MAP (Before Computer)
		WriteShort(Save+0x06B0,0x02) --Garden of Assemblage EVT
		BitOr(Save+0x1D35,0x01) --BB_216_END (Xaldin)
		BitOr(Save+0x1D23,0x08) --HB_FM_COM_VEX_END (Vexen)
		BitOr(Save+0x1D23,0x10) --HB_FM_COM_LEX_END (Lexaeus)
		BitOr(Save+0x1D23,0x40) --HB_FM_COM_ZEX_END (Zexion)
		BitOr(Save+0x1CE9,0x04) --TT_013_END (Axel)
		BitOr(Save+0x1D15,0x08) --HB_418_END (Demyx)
		BitOr(Save+0x1D23,0x80) --HB_FM_COM_MAR_END (Marluxia)
		BitOr(Save+0x1D23,0x20) --HB_FM_COM_LAR_END (Larxene)
		BitOr(Save+0x1ED9,0x01) --EH_GAME_COMPLETE (TWtNW Members)
		--Bonus Level Flag
		BitOr(Save+0x3704,0xFC)
		BitOr(Save+0x3705,0x97)
		BitOr(Save+0x3706,0xFF)
		BitOr(Save+0x3707,0xF7)
		BitOr(Save+0x3708,0xEF)
		BitOr(Save+0x3709,0xED)
		BitOr(Save+0x370A,0x46)
		BitOr(Save+0x370B,0xFF)
		BitOr(Save+0x370C,0xFF)
		BitOr(Save+0x370D,0x03)
		--Atlantica
		WriteShort(Save+0x1094,0x12) --Triton's Throne EVT
		WriteShort(Save+0x10A0,0x0D) --Undersea Courtyard EVT
		BitOr(Save+0x2393,0x20) --Part of Your World
		BitOr(Save+0x2393,0x40) --Under the Sea
		BitOr(Save+0x2393,0x80) --Ursula's Revenge
		BitOr(Save+0x2394,0x01) --A New Day is Dawning
		--100 Acre Wood
		WriteShort(Save+0x0D9A,0x02) --Starry Hill EVT
		WriteShort(Save+0x0DA6,0x03) --Rabbit's House EVT
		WriteShort(Save+0x0DAC,0x03) --Piglet's House EVT
		WriteShort(Save+0x0DB2,0x03) --Kanga's House EVT
		WriteShort(Save+0x0DCA,0x02) --Spooky Cave EVT
		BitOr(Save+0x1DB1,0x40) --PO_MS101_END_L
		BitOr(Save+0x1DB2,0x40) --PO_MS201_END_L
		BitOr(Save+0x1DB3,0x40) --PO_MS301_END_L
		BitOr(Save+0x1DB4,0x20) --PO_MS401_END_L
		BitOr(Save+0x1DB5,0x10) --PO_MS501_END_L
	end
end
end
