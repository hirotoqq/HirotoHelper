script_name('HirotoHelper')
script_author('Hiroto')
script_version('1.1.0')
require'lib.moonloader'
do
local real,live=lua_thread,{}
if real then
local function keep(t)
for i=#live,1,-1 do
local ok,dead=pcall(function()return live[i]:status()=='dead'end)
if ok and dead then table.remove(live,i)end
end
live[#live+1]=t
return t
end
lua_thread=setmetatable({
create=function(...)return keep(real.create(...))end,
create_suspended=function(...)return keep(real.create_suspended(...))end,
},{__index=real})
end
end
do
local ffi=require'ffi'
local ROOT=getWorkingDirectory()
local LIB=ROOT..'\\lib'
local TMP=ROOT..'\\config\\HirotoHelper\\libs'
local AE_INIT=[==[
local module = require("arizona-events.core")
local IO          = module.INTERFACE.BitStream.IO
local INCOMING    = module.INTERFACE.INCOMING
local OUTGOING    = module.INTERFACE.OUTGOING
local INCOMING_EX = module.INTERFACE.INCOMING_EX
local OUTGOING_EX = module.INTERFACE.OUTGOING_EX
INCOMING[10] = {
"onArizonaLoadJs",
{ IO.byteArray[16], "_unknown" },
{ IO.maybeEncoded,  "js" },
{ IO.maybeEncoded,  "any" },
{ IO.uint32,        "server_id" }
}
INCOMING[12] = {
"onArizonaPlayMediaOnBillboard",
{ IO.int32,         "billboard_id" },
{ IO.byteArray[12], "_unknown1" },
{ IO.maybeEncoded,  "link" },
{ IO.maybeEncoded,  "user_agent" },
{ IO.byteArray[12], "_unknown2" }
}
INCOMING[17] = {
"onArizonaDisplay",
{ IO.uint32,       "server_id" },
{ IO.maybeEncoded, "text"}
}
INCOMING[25] = {
"onArizonaToggleCursor",
{ IO.uint32, "_unknown1" },
{ IO.bool8,  "status" },
{ IO.uint16, "_unknown2" }
}
INCOMING[27] = {
"onArizonaSetPlayerUnknownState",
{ IO.uint16, "player_id" },
{ IO.bool,   "_unknown1" },
{ IO.uint8,  "state" }
}
INCOMING[36] = {
"onArizonaSetChatGroup",
{ IO.uint8,   "chat_id" },
{ IO.string8, "command" },
{ IO.int32,   "color" },
{ IO.string8, "chat_name" }
}
INCOMING[108] = {
"onArizonaSwitchChatState",
{ IO.uint32, "player_id" },
{ IO.bool,   "is_open" }
}
INCOMING[120] = {
"onArizonaSetPlayerNametagFlags",
{ IO.uint16,  "player_id" },
{ IO.bool,    "_unknown1" },
{
{
{ IO.string8, 1 },
{ IO.string8, 2 },
{ IO.string8, 3 },
{ IO.string8, 4 }
}, "flags"
}
}
INCOMING[127] = {
"onArizonaSetMapIcon",
{ IO.uint8,         "icon_id" },
{ IO.byteArray[14], "_unknown1" },
{ IO.uint16,        "icon_model" },
{ IO.vector3d,      "position" },
{ IO.string8,       "icon_name" },
{ IO.uint8,         "_unknown2" }
}
INCOMING[153] = {
"onArizonaSetVehicleNumberPlate",
{ IO.uint16, "vehicle_id" },
{
{
{ IO.uint8,        "type" },
{ IO.string8,      "text" },
{ IO.stringUnread, "region" }
},
"plate"
}
}
INCOMING[155] = {
"onArizonaSetPlayerAttachedObject",
{ IO.uint16, "player_id" },
{ IO.int32,  "index" },
{ IO.bool,   "create" },
{
{
{ IO.int32,    "bone" },
{ IO.int32,    "model_id" },
{ IO.vector3d, "offset" },
{ IO.vector3d, "rotation" },
{ IO.vector3d, "scale" },
{ IO.int32,    "color1" },
{ IO.int32,    "color2" }
}, "object"
}
}
INCOMING[165] = {
"onArizonaLoadBinary",
{ IO.string8, "text" }
}
INCOMING[172] = {
"onArizonaSetCurrentTask",
{ IO.uint8,        "_unused" },
{ IO.string8,      "text" },
{ IO.stringUnread, "emoji" }
}
INCOMING[174] = {
"onArizonaToggleDrawInterface",
{ IO.bool8, "status" }
}
INCOMING[183] = {
"onArizonaSetVirtualWorld",
{ IO.uint32, "world" }
}
INCOMING[187] = {
"onArizonaSetVehicleDriftMode",
{ IO.uint16, "vehicle_id" },
{ IO.bool8, "state" }
}
INCOMING[193] = {
"onArizonaSetVehicleLights",
{ IO.uint16, "vehicle_id" },
{ IO.string8, "light_name" }
}
INCOMING[209] = {
"onArizonaSetVehicleStrobeligths",
{ IO.uint16,       "vehicle_id" },
{ IO.byteArray[6], "_unknown1" }
}
OUTGOING[0] = {
"onArizonaSendKey",
{ IO.uint8, "key" },
{ IO.uint8, "_unknown" }
}
OUTGOING[1] = {
"onArizonaSendSwitchChatState",
{ IO.bool, "is_open" }
}
OUTGOING[17] = {
"onArizonaSendOpenInterface",
{ IO.uint32, "server_id" },
{ IO.uint32, "menu_id" }
}
OUTGOING[18] = {
"onArizonaSend",
{ IO.string16, "text" },
{ IO.uint32,   "server_id" }
}
OUTGOING[24] = {
"onArizonaSendToggleDrawInterface",
{ IO.uint32, "server_id" },
{ IO.bool,   "status" }
}
OUTGOING[38] = {
"onArizonaSendHash",
{ IO.string[64], "hash" }
}
OUTGOING[140] = {
"onArizonaSendClientJoin",
{ IO.string16, "text" }
}
INCOMING_EX[50] = {
"onArizonaBotStreamIn",
{ IO.uint16,       "bot_id" },
{ IO.int16,        "model_id" },
{ IO.vector3d,     "position" },
{ IO.float,        "rotation" },
{ IO.bool,         "_padding" },
{ IO.float,        "health" },
{ IO.float,        "armour" },
{ IO.byteArray[3], "_unknown1" },
{
{
{ IO.int32, "color" },
{ IO.string32, "text" }
},
"nametag_1"
},
{ IO.byteArray[1],  "_unknown2" },
{
{
{ IO.int32, "color" },
{ IO.string32, "text" }
},
"nametag_2"
},
{ IO.byteArray[7],  "_unknown3" }
}
INCOMING_EX[51] = {
"onArizonaBotStreamOut",
{ IO.uint16, "bot_id" }
}
INCOMING_EX[52] = {
"onArizonaBotHealthSync",
{ IO.uint16,       "bot_id" },
{ IO.byteArray[4], "_unknown1" },
{ IO.bool,         "_padding" },
{ IO.float,        "health" },
{ IO.float,        "max_health" },
{ IO.float,        "armour" },
{ IO.float,        "max_armour" },
{ IO.byteArray[1], "_unknown2" }
}
INCOMING_EX[65] = {
"onArizonaSetBotWeapon",
{ IO.uint16, "bot_id" },
{ IO.uint16, "weapon_id" },
{ IO.uint8,  "_unknown1" }
}
INCOMING_EX[66] = {
"onArizonaSetBotPos",
{ IO.uint16, "bot_id" },
{ IO.vector3d, "position" }
}
INCOMING_EX[67] = {
"onArizonaSetBotTargetPos",
{ IO.uint16,       "bot_id" },
{ IO.vector3d,     "position" },
{ IO.uint16,       "_unknown1" },
{ IO.uint32,       "_unknown2" }
}
INCOMING_EX[69] = {
"onArizonaApplyBotAnimation",
{ IO.uint16,       "bot_id" },
{ IO.string32,     "anim_lib" },
{ IO.string32,     "anim_name" },
{ IO.byteArray[9], "_unknown" }
}
INCOMING_EX[81] = {
"onArizonaBotEnterVehicle",
{ IO.uint16, "bot_id" },
{ IO.uint16, "vehicle_id" },
{ IO.int16,  "_unknown1" },
{ IO.uint32, "_unknown2" },
}
INCOMING_EX[82] = {
"onArizonaBotPassengerSync",
{ IO.uint16, "bot_id" },
{ IO.uint16, "vehicle_id" },
{ IO.int16,  "seat_id" },
{ IO.float,  "health" },
{ IO.float,  "armour" }
}
INCOMING_EX[84] = {
"onArizonaBotExitVehicle",
{ IO.uint16, "bot_id" }
}
INCOMING_EX[85] = {
"onArizonaBotChatBubble",
{ IO.uint16,   "bot_id" },
{ IO.string32, "text" },
{ IO.int32,    "color" },
{ IO.float,    "distance" },
{ IO.int32,    "duration" }
}
INCOMING_EX[86] = {
"onArizonaSetBotAttachedObject",
{ IO.uint16,   "bot_id" },
{ IO.uint16,   "slot" },
{ IO.int32,    "model_id" },
{ IO.int16,    "bone_id" },
{ IO.vector3d, "offset" },
{ IO.vector3d, "rotation" },
{ IO.vector3d, "scale" },
{ IO.int32,    "color1" },
{ IO.int32,    "color2" }
}
INCOMING_EX[87] = {
"onArizonaRemoveAttachedObjectFromBot",
{ IO.uint16, "bot_id" },
{ IO.uint16, "slot" }
}
INCOMING_EX[102] = {
"onArizonaDestroyBot",
{ IO.uint16, "bot_id" },
{ IO.bool8,  "_unknown1" }
}
INCOMING_EX[103] = {
"onArizonaSetBotAttachedSimpleObject",
{ IO.uint16,   "bot_id" },
{ IO.uint16,   "slot" },
{ IO.int32,    "model_id" },
{ IO.int16,    "bone_id" },
{ IO.vector3d, "offset" },
{ IO.vector3d, "rotation" },
{ IO.vector3d, "scale" },
{ IO.int32,    "color1" },
{ IO.int32,    "color2" }
}
OUTGOING_EX[53] = {
"onArizonaSendBotOnfootSync",
{ IO.uint16,       "bot_id" },
{ IO.vector3d,     "position" },
{ IO.byteArray[4], "_unknown1" },
{ IO.bool,         "_padding" },
{ IO.float,        "heading" },
{ IO.byteArray[3], "_unknown2" }
}
OUTGOING_EX[73] = {
"onArizonaSendBotDamage",
{ IO.bool,   "give_or_take" },
{ IO.uint16, "bot_id" },
{ IO.float,  "damage" },
{ IO.int32,  "weapon" },
{ IO.int32,  "bodypart" },
{ IO.uint16, "_unknown" },
{ IO.uint16, "player_id" }
}
return module]==]
local AE_CORE=[==[
local BitStream = require("arizona-events.bitstream")
local PACKET_ID_ARIZONA_CEF = 220
local PACKET_ID_ARIZONA_CEF_EX = 221
local module = {}
module.INTERFACE = {}
module.INTERFACE.BitStream = BitStream
local packet_io_t = (function()
local this = {}
local function pair_read(bs, pair)
if pair[1].read then
return pair[1].read(bs)
else
local t = {}
for _, jpair in ipairs(pair[1]) do
t[(jpair[2])] = pair_read(bs, jpair)
end
return t
end
end
local function pair_write(bs, pair, packet)
if pair[1].write then
pair[1].write(bs, packet[(pair[2])])
else
for _, jpair in ipairs(pair[1]) do
pair_write(bs, jpair, packet[(pair[2])])
end
end
end
function this:read(bs, packet)
if self.sizeof == 0 then
local size = math.ceil(BitStream.getNumberOfUnreadBits(bs) / 8)
packet.bytes = {}
for i = 1, size do
packet.bytes[i] = BitStream.IO.uint8.read(bs)
end
BitStream.setReadOffset(bs, 8)
packet.bs = bs
else
for _, pair in ipairs(self.struct) do
packet[(pair[2])] = pair_read(bs, pair)
end
end
end
function this:write(bs, packet)
if self.sizeof == 0 then
for i, v in ipairs(packet.bytes) do
BitStream.IO.uint8.write(bs, v)
end
else
for _, pair in ipairs(self.struct) do
pair_write(bs, pair, packet)
end
end
end
local function constructor(_, event, struct)
local t = {}
t.event = event
t.struct = struct or {}
t.sizeof = #t.struct
return setmetatable(t, { __index = this })
end
return setmetatable(this, { __call = constructor })
end)()
local packet_pool = (function()
local this = {}
this.data = {}
function this:push(id, event, base)
self.data[event] = { id = id, base = base }
end
function this:get(event)
return self.data[event]
end
return this
end)()
local function create_packet_handler(id, first_field, default_event)
local this = {}
local meta = {}
setmetatable(this, meta)
this.id = id
this.first_field = first_field
this.default_io = packet_io_t(default_event)
function this.read(bs)
local packet = {}
packet.id = this.first_field.read(bs)
local packet_io = this[packet.id] or this.default_io
packet_io:read(bs, packet)
return packet_io.event, { packet }
end
function this.write(bs, data)
local packet = data[1]
local packet_io = this[packet.id] or this.default_io
this.first_field.write(bs, packet.id)
packet_io:write(bs, packet)
end
function meta:__newindex(k, v)
local packet_io
if v.event then
packet_io = v
else
local event = v[1]
table.remove(v, 1)
packet_io = packet_io_t(event, v)
end
rawset(self, k, packet_io)
packet_pool:push(k, packet_io.event, this)
end
this[-1] = this.default_io
return this
end
function module.emul(event, packet)
local t = packet_pool:get(event)
if t then
packet.id = packet.id or t.id
local bs = BitStream.new()
t.base.write(bs, { packet })
BitStream.emul(t.base.id, bs)
BitStream.delete(bs)
end
end
function module.send(event, packet)
local t = packet_pool:get(event)
if t then
packet.id = packet.id or t.id
local bs = BitStream.new()
BitStream.IO.uint8.write(bs, t.base.id)
t.base.write(bs, { packet })
BitStream.send(bs)
BitStream.delete(bs)
end
end
module.INTERFACE.INCOMING = create_packet_handler(PACKET_ID_ARIZONA_CEF, BitStream.IO.uint8, "onArizonaAnyIn")
module.INTERFACE.OUTGOING = create_packet_handler(PACKET_ID_ARIZONA_CEF, BitStream.IO.uint8, "onArizonaAnyOut")
module.INTERFACE.INCOMING_EX = create_packet_handler(PACKET_ID_ARIZONA_CEF_EX, BitStream.IO.uint16, "onArizonaAnyInEx")
module.INTERFACE.OUTGOING_EX = create_packet_handler(PACKET_ID_ARIZONA_CEF_EX, BitStream.IO.uint16, "onArizonaAnyOutEx")
local handlers = {
INCOMING = {
[PACKET_ID_ARIZONA_CEF] = module.INTERFACE.INCOMING,
[PACKET_ID_ARIZONA_CEF_EX] = module.INTERFACE.INCOMING_EX
},
OUTGOING = {
[PACKET_ID_ARIZONA_CEF] = module.INTERFACE.OUTGOING,
[PACKET_ID_ARIZONA_CEF_EX] = module.INTERFACE.OUTGOING_EX
}
}
local function process_packet(id, bs, handlers)
local handler = handlers[id]
if handler then
BitStream.ignoreBits(bs, 8)
local event, data = handler.read(bs)
if module[event] then
local result = module[event](data[1])
if result == false then
return false
elseif type(result) == "table" then
BitStream.setWriteOffset(bs, 8)
handler.write(bs, result)
end
end
end
end
local add_handler = addEventHandler or registerHandler
add_handler("onReceivePacket", function(id, bs)
return process_packet(id, bs, handlers.INCOMING)
end)
add_handler("onSendPacket", function(id, bs)
return process_packet(id, bs, handlers.OUTGOING)
end)
return module]==]
local AE_BITSTREAM=[==[
local vector3d = require("vector3d")
local BitStream = {
IO = {}
}
local IO = BitStream.IO
local bitStream = bitStream or {}
BitStream.new = raknetNewBitStream or bitStream.new
BitStream.delete = raknetDeleteBitStream or function() end
BitStream.emul = raknetEmulPacketReceiveBitStream or function() end
BitStream.send = raknetSendBitStream or bitStream.sendPacket
BitStream.ignoreBits = raknetBitStreamIgnoreBits or bitStream.ignoreBits
BitStream.setReadOffset = raknetBitStreamSetReadOffset or bitStream.setReadOffset
BitStream.setWriteOffset = raknetBitStreamSetWriteOffset or bitStream.setWriteOffset
BitStream.getNumberOfUnreadBits = raknetBitStreamGetNumberOfUnreadBits or bitStream.getNumberOfUnreadBits
IO.bool = {
read = raknetBitStreamReadBool or bitStream.readBool,
write = raknetBitStreamWriteBool or bitStream.writeBool
}
IO.uint8 = {
read = raknetBitStreamReadInt8 or bitStream.readUInt8,
write = raknetBitStreamWriteInt8 or bitStream.writeUInt8
}
IO.uint16 = {
read = raknetBitStreamReadInt16 or bitStream.readUInt16,
write = raknetBitStreamWriteInt16 or bitStream.writeUInt16
}
IO.uint32 = {
read = raknetBitStreamReadInt32 and (function(bs)
local v = raknetBitStreamReadInt32(bs)
return v < 0 and 0x100000000 + v or v
end) or bitStream.readUInt32,
write = raknetBitStreamWriteInt32 or bitStream.writeUInt32
}
IO.int8 = {
read = raknetBitStreamReadInt8 and (function(bs)
local v = raknetBitStreamReadInt8(bs)
return v >= 0x80 and v - 0x100 or v
end) or bitStream.readInt8,
write = raknetBitStreamWriteInt8 or bitStream.writeInt8
}
IO.int16 = {
read = raknetBitStreamReadInt16 and (function(bs)
local v = raknetBitStreamReadInt16(bs)
return v >= 0x8000 and v - 0x10000 or v
end) or bitStream.readInt16,
write = raknetBitStreamWriteInt16 or bitStream.writeInt16
}
IO.int32 = {
read = raknetBitStreamReadInt32 or bitStream.readInt32,
write = raknetBitStreamWriteInt32 or bitStream.writeInt32
}
IO.float = {
read = raknetBitStreamReadFloat or bitStream.readFloat,
write = raknetBitStreamWriteFloat or bitStream.writeFloat
}
IO.string8 = {
read = function(bs)
local len = IO.uint8.read(bs)
if len <= 0 then return "" end
return IO.string.read(bs, len)
end,
write = function(bs, value)
IO.uint8.write(bs, #value)
IO.string.write(bs, value)
end
}
IO.string16 = {
read = function(bs)
local len = IO.uint16.read(bs)
if len <= 0 then return "" end
return IO.string.read(bs, len)
end,
write = function(bs, value)
IO.uint16.write(bs, #value)
IO.string.write(bs, value)
end
}
IO.string32 = {
read = function(bs)
local len = IO.uint32.read(bs)
if len <= 0 then return "" end
return IO.string.read(bs, len)
end,
write = function(bs, value)
IO.uint32.write(bs, #value)
IO.string.write(bs, value)
end
}
IO.bool8 = {
read = function(bs)
return IO.uint8.read(bs) ~= 0
end,
write = function(bs, value)
IO.uint8.write(bs, value == true and 1 or 0)
end
}
IO.bool32 = {
read = function(bs)
return IO.uint32.read(bs) ~= 0
end,
write = function(bs, value)
IO.uint32.write(bs, value == true and 1 or 0)
end
}
IO.int1 = {
read = function(bs)
return IO.bool.read(bs) and 1 or 0
end,
write = function(bs, value)
IO.bool.write(bs, value ~= 0 and true or false)
end
}
IO.vector3d = {
read = function(bs)
local x, y, z = IO.float.read(bs), IO.float.read(bs), IO.float.read(bs)
return vector3d(x, y, z)
end,
write = function(bs, value)
IO.float.write(bs, value.x)
IO.float.write(bs, value.y)
IO.float.write(bs, value.z)
end
}
IO.vector2d = {
read = function(bs)
return {
x = IO.float.read(bs),
y = IO.float.read(bs)
}
end,
write = function(bs, value)
IO.float.write(bs, value.x)
IO.float.write(bs, value.y)
end
}
IO.encodedString = (function()
local this = {}
local meta = {}
this.read = raknetBitStreamDecodeString or bitStream.readEncoded
this.write = raknetBitStreamEncodeString or bitStream.writeEncoded
function meta:__index(size)
return {
read = function(bs) return this.read(bs, size) end,
write = this.write
}
end
return setmetatable(this, meta)
end)()
IO.string = (function()
local this = {}
local meta = {}
this.read = raknetBitStreamReadString or bitStream.readString
this.write = raknetBitStreamWriteString or bitStream.writeString
function meta:__index(size)
return {
read = function(bs) return this.read(bs, size) end,
write = this.write
}
end
return setmetatable(this, meta)
end)()
IO.byteArray = (function()
local this = {}
local meta = {}
function this.read(bs, size)
local t = {}
for i = 1, size do
t[i] = IO.uint8.read(bs)
end
return t
end
function this.write(bs, value)
for i, v in ipairs(bytes) do
IO.uint8.write(bs, v)
end
end
function meta:__index(size)
return {
read = function(bs)
local t = {}
for i = 1, size do
t[i] = IO.uint8.read(bs)
end
return t
end,
write = this.write
}
end
return setmetatable(this, meta)
end)()
IO.maybeEncoded = (function()
local this = {}
function this.read(bs)
local length = IO.uint16.read(bs)
local encoded = IO.uint8.read(bs)
return (encoded == 0) and IO.string.read(bs, length) or IO.encodedString.read(bs, length + 1)
end
function this.write(bs, str)
IO.uint16.write(bs, #str)
IO.uint8.write(bs, 0)
IO.string.write(bs, str)
end
return this
end)()
IO.stringUnread = (function()
local this = {}
function this.read(bs)
local size = math.ceil(BitStream.getNumberOfUnreadBits(bs) / 8)
return (size > 0) and IO.string.read(bs, size) or ""
end
function this.write(bs, value)
IO.string.write(bs, value)
end
return this
end)()
return BitStream]==]
local AE_SUBPROCESS=[==[
local BitStream = require("arizona-events.bitstream")
local task_t = (function()
local ffi = require("ffi")
local this = {}
local meta = {}
meta.__index = this
local queue = {}
queue[1] = 1
local os_clock
local table_unpack = table.unpack
local select = select
if jit.os == "Windows" then
ffi.cdef "unsigned __stdcall GetTickCount(void);"
os_clock = ffi.C.GetTickCount
else
os_clock = os.clock
end
function this:push(...)
self[1] = self[1] + 1
self[(self[1])] = {...}
return self
end
function this:join()
self[2] = os_clock()
queue[1] = queue[1] + 1
queue[(queue[1])] = self
end
function this:consume()
local clock = os_clock()
for i = queue[1], 2, -1 do
local s = queue[i]
local d = clock - s[2]
for j = s[1], 3, -1 do
local n = s[j]
if n[1] < d then
if n[6] then
n[2](select(3, table_unpack(n)))
elseif n[3] then
n[2](n[3], n[4], n[5])
else
n[2]()
end
s[j] = s[(s[1])]
s[1] = s[1] - 1
end
end
if s[1] == 2 then
queue[i] = queue[(queue[1])]
queue[(queue[1])] = nil
queue[1] = queue[1] - 1
end
end
end
local function constructor()
return setmetatable({ 2, 0 }, meta)
end
return setmetatable(this, { __call = constructor })
end)()
local subprocess = {}
local thread
function subprocess.push(id, packet, write)
task_t():push(-1, function()
local bs = BitStream.new()
write(bs, packet)
BitStream.emul(id, bs)
BitStream.delete(bs)
end):join()
if thread:status() ~= "yielded" then
thread:run()
end
end
if lua_thread then
thread = lua_thread.create_suspended(function()
while true do
task_t.consume()
wait(0)
end
end)
else
thread = {}
function thread:run() end
function thread:status() end
end
return subprocess]==]
local LIBS={
{name='mimgui',
files={'mimgui\\init.lua','mimgui\\imgui.lua','mimgui\\cdefs.lua','mimgui\\cimguidx9.dll'},
zip='https://github.com/THE-FYP/mimgui/releases/download/v1.7.0/mimgui-v1.7.0.zip',
marker='cimguidx9.dll',dest='mimgui',
manual='https://github.com/THE-FYP/mimgui/releases'},
{name='SAMP.Lua',
files={'samp\\events.lua'},
zip='https://github.com/THE-FYP/SAMP.Lua/archive/HEAD.zip',
marker='events.lua',dest='samp',
manual='https://github.com/THE-FYP/SAMP.Lua'},
{name='arizona-events',
files={'arizona-events\\init.lua','arizona-events\\core.lua',
'arizona-events\\bitstream.lua','arizona-events\\subprocess.lua'},
bundle={
{'arizona-events\\init.lua',AE_INIT},
{'arizona-events\\core.lua',AE_CORE},
{'arizona-events\\bitstream.lua',AE_BITSTREAM},
{'arizona-events\\subprocess.lua',AE_SUBPROCESS},
},
manual='папка arizona-events в moonloader/lib (init.lua, core.lua, bitstream.lua, subprocess.lua)'},
}
local function exists(path)
local f=io.open(path,'rb')
if f then f:close()return true end
return false
end
local function missing(l)
for _,f in ipairs(l.files)do
if not exists(LIB..'\\'..f)then return true end
end
return false
end
local todo={}
for _,l in ipairs(LIBS)do
if missing(l)then todo[#todo+1]=l end
end
if#todo>0 then
local okL,lfs=pcall(require,'lfs')
if not okL then lfs=nil end
pcall(ffi.cdef,'long URLDownloadToFileA(void*, const char*, const char*, unsigned long, void*);')
pcall(ffi.cdef,'unsigned int WinExec(const char*, unsigned int);')
pcall(ffi.cdef,'void Sleep(unsigned long);')
local k32=ffi.load('kernel32')
local function sleep(ms)
if not pcall(function()k32.Sleep(ms)end)then
local t=os.clock()
while os.clock()-t<ms/1000 do end
end
end
local function mkdirs(path)
local cur=''
for part in path:gmatch('[^\\]+')do
cur=(cur=='')and part or(cur..'\\'..part)
if not cur:find(':$')then pcall(lfs.mkdir,cur)end
end
end
local function download(url,path)
os.remove(path)
local hr=ffi.load('urlmon').URLDownloadToFileA(nil,url,path,0,nil)
return tonumber(hr)==0 and exists(path)
end
local function extract(zipPath,outDir)
local done=TMP..'\\done.flag'
os.remove(done)
local cmd=string.format(
'cmd /c (tar -xf "%s" -C "%s" || powershell -NoProfile -ExecutionPolicy Bypass -Command '
..'"Expand-Archive -LiteralPath \'%s\' -DestinationPath \'%s\' -Force") && echo ok>"%s" || echo fail>"%s"',
zipPath,outDir,zipPath,outDir,done,done)
k32.WinExec(cmd,0)
local t0=os.time()
while os.time()-t0<90 do
if exists(done)then
sleep(150)
local f=io.open(done,'rb')
local txt=f and f:read('*a')or''
if f then f:close()end
return txt:find('ok')~=nil
end
sleep(100)
end
return false
end
local function findDir(root,marker)
local queue,qi={root},1
while queue[qi]do
local dir=queue[qi];qi=qi+1
local subs={}
for name in lfs.dir(dir)do
if name~='.'and name~='..'then
local full=dir..'\\'..name
local mode=lfs.attributes(full,'mode')
if mode=='file'and name:lower()==marker:lower()then return dir end
if mode=='directory'then subs[#subs+1]=full end
end
end
for _,sub in ipairs(subs)do queue[#queue+1]=sub end
end
end
local function copyFile(src,dst)
local i=io.open(src,'rb')
if not i then return false end
local o=io.open(dst,'wb')
if not o then i:close()return false end
while true do
local b=i:read(65536)
if not b then break end
o:write(b)
end
i:close();o:close()
return true
end
local function copyTree(src,dst)
mkdirs(dst)
for name in lfs.dir(src)do
if name~='.'and name~='..'then
local a,b=src..'\\'..name,dst..'\\'..name
if lfs.attributes(a,'mode')=='directory'then copyTree(a,b)else copyFile(a,b)end
end
end
end
local function rmTree(path)
local mode=lfs.attributes(path,'mode')
if mode=='directory'then
for name in lfs.dir(path)do
if name~='.'and name~='..'then rmTree(path..'\\'..name)end
end
lfs.rmdir(path)
elseif mode then
os.remove(path)
end
end
local function install(l)
mkdirs(LIB)
if l.bundle then
for _,item in ipairs(l.bundle)do
local path=LIB..'\\'..item[1]
mkdirs(path:match('^(.*)\\[^\\]+$'))
local f=io.open(path,'wb')
if not f then return false,'не удалось записать файл в lib'end
f:write(item[2])
f:close()
end
elseif l.zip then
local zipPath=TMP..'\\'..l.name..'.zip'
local outDir=TMP..'\\'..l.name
rmTree(outDir);mkdirs(outDir)
if not download(l.zip,zipPath)then return false,'не удалось скачать архив'end
if not extract(zipPath,outDir)then return false,'не удалось распаковать архив'end
local src=findDir(outDir,l.marker)
if not src then return false,'в архиве нет нужных файлов'end
copyTree(src,LIB..'\\'..l.dest)
else
return false,'не указана ссылка для скачивания'
end
if missing(l)then return false,'после установки файлы не найдены'end
return true
end
if not lfs then
error('[HirotoHelper] Нет библиотеки lfs, автоустановка невозможна. Не хватает: '..todo[1].name,0)
end
local names={}
for _,l in ipairs(todo)do names[#names+1]=l.name end
print('[HirotoHelper] Не хватает библиотек: '..table.concat(names,', ')..'. Начинаю автоустановку...')
mkdirs(TMP)
local failed={}
for _,l in ipairs(todo)do
local ok,res,why=pcall(install,l)
if ok and res then
print('[HirotoHelper] Установлено: '..l.name)
else
local reason=tostring(ok and why or res)
print('[HirotoHelper] Не удалось установить '..l.name..': '..reason)
failed[#failed+1]=l.name..' ('..reason..'), вручную: '..l.manual
end
end
pcall(rmTree,TMP)
if#failed>0 then
error('[HirotoHelper] Не все библиотеки установлены. Положите их в moonloader/lib вручную: '
..table.concat(failed,'; '),0)
end
print('[HirotoHelper] Все библиотеки установлены, продолжаю загрузку.')
end
end
local imgui=require'mimgui'
local encoding=require'encoding'
local inicfg=require'inicfg'
local sampev=require'lib.samp.events'
encoding.default='CP1251'
local u8=encoding.UTF8
local V2=imgui.ImVec2
local CMD='hh'
local VERSION=thisScript().version
HH=HH or{}
function HH.verNum(v)
local a,b,c=tostring(v):match('^(%d+)%.(%d+)%.?(%d*)')
if not a then return 0 end
return tonumber(a)*10000+tonumber(b)*100+(tonumber(c)or 0)
end
local VERSION_N=HH.verNum(VERSION)
local UPDATES_URL='https://raw.githubusercontent.com/hirotoqq/HirotoHelper/main/updates.json'
local SCRIPT_URL='https://raw.githubusercontent.com/hirotoqq/HirotoHelper/main/%21HirotoHelper.lua'
do
local old=getWorkingDirectory()..'\\config\\'
HH.DIR=old..'HirotoHelper\\'
pcall(function()
if not doesDirectoryExist(old)then createDirectory(old)end
if not doesDirectoryExist(old..'HirotoHelper')then createDirectory(old..'HirotoHelper')end
end)
local t=io.open(HH.DIR..'check.tmp','wb')
if t then t:close();os.remove(HH.DIR..'check.tmp')
else HH.DIR=old..'HirotoHelper_'end
local function read(p)
local f=io.open(p,'rb')
if not f then return end
local v=f:read('*a')
f:close()
return v
end
local function move(from,to)
from,to=old..from,HH.DIR..to
local data=read(from)
if not data or from==to or read(to)then return end
if not os.rename(from,to)then
local f=io.open(to,'wb')
if not f then return end
f:write(data);f:close()
if read(to)==data then os.remove(from)end
end
end
for _,m in ipairs({{'hirotohelper.ini','settings.ini'},{'HirotoHelper_journal.txt','journal.txt'},{'HirotoHelper_journal.txt.bak','journal.txt.bak'},
{'HirotoHelper_backup.lua','backup.lua'},{'HirotoHelper_net_rt.dat','net.dat'},{'VisualAccessories_server.txt','acs_seen.txt'},
{'QuickEnterByDarkP1xel.asi','QuickEnterByDarkP1xel.asi'},{'samp-cursor-patch.asi','samp-cursor-patch.asi'}})do move(m[1],m[2])end
for _,n in ipairs({'update.json','new.lua','knock.tmp','net_auth.json','net_put.json','net_users.json','net_all.json','net_old.json','net_del.json'})do os.remove(old..'HirotoHelper_'..n)end
for i=0,15 do os.remove(old..'HirotoHelper_net_c'..i..'.cfg')end
end
local CFG_FILE=HH.DIR..'settings.ini'
local CREATOR_NAME='Hiroto'
local YOUTUBE_URL='https://www.youtube.com/@hirotolovec'
local TELEGRAM_URL='https://t.me/hiroto52'
local RC_ALL,RC_LEFT=15,5
math.randomseed(os.time())
local S=1
local WIN_W,WIN_H,SIDE_W,PAD=1100,720,210,26
local function D(n)return math.floor(n*S+0.5)end
local function calcLayout()
local sw,sh=getScreenResolution()
S=math.max(0.8,math.min(1.5,sh/1080))
WIN_W=math.min(D(1100),sw-40)
WIN_H=math.min(D(720),sh-40)
SIDE_W=D(210)
PAD=D(26)
end
local function defMain()
return{theme=1,anim=true,speed=1.0,opacity=0.97,rounding=14,
custom=false,winter=false,ar=0.55,ag=0.36,ab=0.96,
particles=true,pcount=60,dim=0.55,
welcomed=false,fastgrad=true,autoupdate=true,
minimal=false,seenN=0,confwarn=true}
end
local ini=inicfg.load({main=defMain(),features={},bindings={}},CFG_FILE)
ini.main=ini.main or{}
ini.features=ini.features or{}
ini.bindings=ini.bindings or{}
ini.captcha=ini.captcha or{randomDelay=false}
ini.captcha.randomDelay=ini.captcha.randomDelay==true
ini.captcha.purchaseText=ini.captcha.purchaseText or''
ini.captcha.centerX=tonumber(ini.captcha.centerX)or 240
ini.captcha.centerY=tonumber(ini.captcha.centerY)or 125
for k,v in pairs(defMain())do
if ini.main[k]==nil then ini.main[k]=v end
end
local dirty=false
local function save()
if HH.AC and HH.AC.pack then HH.AC.pack()end
local ok=inicfg.save(ini,CFG_FILE);dirty=false;return ok end
function HH.dirtyTick()
if not dirty then HH.dirtySince=nil;return end
local now=os.clock()
if not HH.dirtySince then HH.dirtySince=now;return end
if isKeyDown(1)and now-HH.dirtySince<15 then return end
if now-HH.dirtySince>=1.5 then HH.dirtySince=nil;save()end
end
ini.wpline=ini.wpline or{
lineWidth=2,
lineColor=0xFFFFFFFF,
hideDistance=50.0,
groundOffset=0.03,
markerRadius=0.4,
markerWidth=2,
markerColor=0xFFFFFFFF,
}
local function numW(v,lo,hi,d)
v=tonumber(v)or d
return math.max(lo,math.min(hi,v))
end
ini.wpline.lineWidth=numW(ini.wpline.lineWidth,1,6,2)
ini.wpline.hideDistance=numW(ini.wpline.hideDistance,5,1000,50.0)
ini.wpline.groundOffset=numW(ini.wpline.groundOffset,-2,2,0.03)
ini.wpline.markerRadius=numW(ini.wpline.markerRadius,0.3,6,0.4)
ini.wpline.markerWidth=numW(ini.wpline.markerWidth,1,6,2)
HH.mapDef=ini.fastmap and'std'or'color'
ini.fastmap=ini.fastmap or{offsetX=0,offsetY=0,sizeOffset=0,alpha=230}
ini.fastmap.offsetX=tonumber(ini.fastmap.offsetX)or 0
ini.fastmap.offsetY=tonumber(ini.fastmap.offsetY)or 0
ini.fastmap.sizeOffset=tonumber(ini.fastmap.sizeOffset)or 0
ini.fastmap.alpha=math.max(0,math.min(255,tonumber(ini.fastmap.alpha)or 230))
ini.fogdist=ini.fogdist or{first=600,second=1200,active=false}
ini.fogdist.first=math.max(0,math.min(3600,tonumber(ini.fogdist.first)or 600))
ini.fogdist.second=math.max(0,math.min(3600,tonumber(ini.fogdist.second)or 1200))
function HH.remoteN(e)
if type(e)~='table'then return nil end
local n=HH.verNum(e.version)
if n>0 then return n end
return tonumber(e.version_n)
end
HH.ini=ini
HH.save=save
HH.dec=function(s)return u8:decode(s)end
function HH.sect(name,defs)
local s=ini[name]
if type(s)~='table'then s={};ini[name]=s end
for k,d in pairs(defs)do
local v,t=s[k],type(d)
if t=='number'then
v=tonumber(v)
if v==nil or v~=v then v=d end
elseif t=='boolean'then
if type(v)~='boolean'then v=d end
else
if v==nil then v=d end
v=tostring(v)
end
s[k]=v
end
return s
end
function HH.clamp(s,k,lo,hi)s[k]=math.max(lo,math.min(hi,s[k]))end
do
local sw,sh=getScreenResolution()
HH.sect('captcha',{randomDelay=false,purchaseText='',purchaseDelay=0,centerX=240,centerY=125,
record=0,vcode=0,ncode=0,zero=false,zeroChance=0.8,
timerChat=true,timerScreen=false,showBar=true,jtErrors=true,buyColor=1941201407})
HH.clamp(ini.captcha,'purchaseDelay',0,5000)
HH.clamp(ini.captcha,'zeroChance',0.1,1.0)
HH.sect('eject',{interval=100,autooff=true,suppress=false,chatsucc=false,succtext='',
useignore=true,ignorelist='',dist=10.0,onlyMine=true})
HH.clamp(ini.eject,'interval',0,10000)
HH.clamp(ini.eject,'dist',1,100)
HH.sect('pluschat',{x=math.floor(sw/2-300),y=math.floor(sh/2-50),font='Arial',size=12,
style=5,lines=4,timestamp=false,ttl=0,showAll=false,
words=HH.dec('Негде жить? Арендуйте номер|Проживая в отеле, Вы получаете множество бонусов|Подробнее: /hotel')})
HH.clamp(ini.pluschat,'size',1,60)
HH.clamp(ini.pluschat,'lines',1,20)
HH.clamp(ini.pluschat,'ttl',0,600)
HH.sect('ctime',{x=math.floor(sw/2),y=math.floor(sh/2),font='Arial',size=20,style=13,
color=0xFFFFFF,ms=false})
HH.clamp(ini.ctime,'size',1,80)
HH.sect('vehiclehp',{hp=true,speed=true,lock=true,color=0xAAAAAA,
font='Arial',size=10,style=5})
HH.clamp(ini.vehiclehp,'size',6,40)
if ini.vehiclehp.font==''or ini.vehiclehp.font=='Segoe Fluent Icons'then ini.vehiclehp.font='Arial'end
HH.sect('cmds',{stime='stime',sweather='sweather',lock=false,hour=12,weather=1,lockH=-1,lockW=-1})
HH.sect('limit',{first=30,second=0})
HH.sect('fogdist',{active=false})
HH.sect('wpline',{markerSegments=24,autoRotate=true,autoRemove=true,showDistance=true,
lineOn=true,lineWidth=2,lineColor=0xFFFFFFFF,lineFromH=0.0,lineToH=0.0,
markerColor=0xFFFFFFFF,dotStart=true,dotEnd=true,dotPx=9,dotOwn=false,dotColor=0xFFFFFFFF})
HH.clamp(ini.wpline,'dotPx',4,30)
for _,k in ipairs{'dotsOn','dotSize','dotGap','dotRun','removeDist','startCircle','lineShadow'}do ini.wpline[k]=nil end
HH.sect('winpos',{})
HH.sect('recnicks',{})
HH.sect('reconnect',{cmdon=false,cmd='recc',pause=2,tries=5})
HH.clamp(ini.reconnect,'pause',1,20)
HH.clamp(ini.reconnect,'tries',1,20)
ini.reconnect.cmd=ini.reconnect.cmd:gsub('[^%w_]','')
HH.clamp(ini.wpline,'lineFromH',0,2)
HH.clamp(ini.wpline,'lineToH',0,3)
HH.clamp(ini.wpline,'lineWidth',1,6)
HH.sect('keysview',{layout=2,custom='',size=1.0,opacity=0.85,theme=true,
keyColor=0x14121F,actColor=0x8B5CF6,txtColor=0xFFFFFF})
HH.clamp(ini.keysview,'layout',1,5)
ini.keysview.layout=math.floor(ini.keysview.layout)
HH.clamp(ini.keysview,'size',0.6,2)
HH.clamp(ini.keysview,'opacity',0.2,1)
HH.sect('keylog',{view=2,limit=10,time=true,mouse=true,bg=true,size=1.0,opacity=0.75,theme=true,
keyColor=0x14121F,actColor=0x8B5CF6,txtColor=0xFFFFFF})
ini.keylog.view=ini.keylog.view==1 and 1 or 2
HH.clamp(ini.keylog,'limit',3,20)
ini.keylog.limit=math.floor(ini.keylog.limit)
HH.clamp(ini.keylog,'size',0.6,2)
HH.clamp(ini.keylog,'opacity',0.2,1)
ini.trhist=nil
HH.sect('fastmap',{map=HH.mapDef,playerNew=false,cpNew=false,hold=true,gpsLine=true,gpsWidth=3,gpsColor=0xFFFF4B4B,gpsDist=false,
cpColor=0xFA3C3C,cpSize=12,ringColor=0xFF2D3D,ringSize=20,ringWidth=2.5,dotColor=0xFF2D3D,dotSize=6})
for k,v in pairs({cpSize={6,40},ringSize={10,60},ringWidth={1,10},dotSize={0,40}})do
HH.clamp(ini.fastmap,k,v[1],v[2])
end
ini.fastmap.gpsShadow,ini.fastmap.gpsCp=nil,nil
HH.clamp(ini.fastmap,'gpsWidth',1,8)
HH.msDef={
chat=true,dialogs=true,textdraws=true,texts3d=true,cefhud=true,gtasync=true,
cefglobal=true,cefinputs=true,ceftrade=true,
sep_chat='.',sep_dialogs='.',sep_textdraws='.',sep_texts3d='.',sep_object_material='.',
sep_cef_global='.',sep_cef_hud='{space}',sep_cef_inputs='{space}',sep_cef_trade='{space}',
pfx_chat='$',pfx_dialogs='$',pfx_textdraws='$',pfx_texts3d='$',
pfx_cef_global='$',pfx_cef_hud='$',pfx_cef_inputs='$',pfx_cef_trade='$',
}
HH.sect('moneysep',HH.msDef)
HH.clamp(ini.wpline,'markerSegments',8,120)
for _,k in ipairs{'stime','sweather'}do ini.cmds[k]=ini.cmds[k]:gsub('[^%w_]','')end
if ini.cmds.stime==''then ini.cmds.stime='stime'end
if ini.cmds.sweather==''then ini.cmds.sweather='sweather'end
end
local themes={
{grp='Тёмные',name='Тёмная',sub='чёрно-фиолетовая',
bg={0.030,0.025,0.065},panel={0.055,0.045,0.115},card={0.095,0.080,0.200},
text={0.94,0.93,0.98},dim={0.62,0.60,0.76},off={0.22,0.20,0.34},
accent={0.55,0.36,0.96},accent2={0.25,0.75,1.00},star={0.90,0.92,1.00},
neb=1.0,glow=1.0,shadow=0.0},
{grp='Светлые',name='Светлая',sub='мягкая белая',
bg={0.93,0.94,0.98},panel={1.00,1.00,1.00},card={0.88,0.90,0.96},
text={0.10,0.11,0.17},dim={0.40,0.43,0.54},off={0.72,0.74,0.82},
accent={0.30,0.45,0.98},accent2={0.65,0.35,0.95},star={0.35,0.40,0.75},
neb=0.45,glow=0.30,shadow=1.0},
{grp='Тёмные',name='Красная',sub='чёрно-красная',
bg={0.065,0.025,0.035},panel={0.100,0.040,0.055},card={0.170,0.070,0.090},
text={0.97,0.93,0.93},dim={0.72,0.56,0.58},off={0.32,0.18,0.20},
accent={0.95,0.22,0.30},accent2={1.00,0.55,0.20},star={1.00,0.88,0.85},
neb=1.0,glow=1.0,shadow=0.0},
{grp='Тёмные',name='Синяя',sub='голубой неон',
bg={0.025,0.055,0.100},panel={0.040,0.085,0.150},card={0.065,0.135,0.240},
text={0.92,0.96,1.00},dim={0.55,0.67,0.82},off={0.18,0.28,0.42},
accent={0.15,0.65,1.00},accent2={0.45,0.35,1.00},star={0.85,0.95,1.00},
neb=1.0,glow=1.0,shadow=0.0},
}
themes.groups={'Тёмные','Неоновые','Светлые'}
do
local function add(grp,name,sub,bg,panel,card,text,dim,off,accent,accent2,star,neb,glow,shadow)
themes[#themes+1]={grp=grp,name=name,sub=sub,bg=bg,panel=panel,card=card,
text=text,dim=dim,off=off,accent=accent,accent2=accent2,star=star,
neb=neb,glow=glow,shadow=shadow}
end
add('Тёмные','Индиго','глубокий синий',
{0.030,0.030,0.090},{0.050,0.050,0.140},{0.085,0.085,0.225},
{0.93,0.93,1.00},{0.62,0.64,0.86},{0.20,0.21,0.45},
{0.38,0.40,1.00},{0.70,0.45,1.00},{0.88,0.88,1.00},1.0,1.0,0.0)
add('Тёмные','Полночь','чистый AMOLED',
{0.004,0.004,0.008},{0.035,0.035,0.048},{0.075,0.075,0.098},
{0.95,0.95,0.98},{0.60,0.60,0.68},{0.20,0.20,0.26},
{0.55,0.60,1.00},{0.80,0.82,1.00},{0.90,0.90,1.00},0.35,0.70,0.0)
add('Тёмные','Графит','строгая серая',
{0.075,0.080,0.090},{0.110,0.115,0.130},{0.160,0.170,0.190},
{0.93,0.94,0.96},{0.62,0.65,0.72},{0.26,0.28,0.33},
{0.40,0.70,0.95},{0.55,0.85,0.75},{0.85,0.90,0.95},0.50,0.60,0.0)
add('Тёмные','Кофейная','тёплый шоколад',
{0.060,0.045,0.035},{0.095,0.072,0.055},{0.150,0.115,0.088},
{0.97,0.93,0.88},{0.72,0.63,0.54},{0.30,0.23,0.17},
{0.85,0.60,0.38},{0.95,0.78,0.50},{1.00,0.92,0.80},0.55,0.60,0.0)
add('Тёмные','Ночной лес','хвойная чаща',
{0.025,0.045,0.035},{0.040,0.075,0.055},{0.065,0.120,0.085},
{0.90,0.96,0.92},{0.56,0.70,0.62},{0.17,0.27,0.21},
{0.35,0.78,0.45},{0.85,0.80,0.35},{0.85,0.95,0.85},0.80,0.80,0.0)
add('Неоновые','Изумрудная','зелёный неон',
{0.020,0.060,0.045},{0.030,0.095,0.070},{0.050,0.150,0.110},
{0.92,0.99,0.95},{0.55,0.76,0.66},{0.16,0.30,0.24},
{0.15,0.85,0.55},{0.55,0.95,0.30},{0.85,1.00,0.92},1.0,1.0,0.0)
add('Неоновые','Розовая','розовый неон',
{0.075,0.025,0.055},{0.115,0.040,0.085},{0.190,0.065,0.140},
{0.99,0.93,0.97},{0.78,0.56,0.70},{0.34,0.17,0.27},
{0.98,0.30,0.66},{0.72,0.38,1.00},{1.00,0.88,0.95},1.0,1.0,0.0)
add('Неоновые','Золотая','золото и тьма',
{0.060,0.045,0.020},{0.100,0.075,0.030},{0.165,0.125,0.050},
{0.99,0.96,0.88},{0.76,0.68,0.50},{0.32,0.26,0.13},
{0.98,0.74,0.15},{1.00,0.50,0.15},{1.00,0.94,0.75},1.0,1.0,0.0)
add('Неоновые','Закат','оранжево-розовая',
{0.070,0.030,0.025},{0.115,0.050,0.040},{0.185,0.085,0.065},
{0.99,0.94,0.91},{0.78,0.60,0.54},{0.34,0.19,0.15},
{1.00,0.45,0.25},{0.95,0.30,0.55},{1.00,0.88,0.82},1.0,1.0,0.0)
add('Неоновые','Океан','бирюзовая волна',
{0.015,0.060,0.070},{0.025,0.095,0.105},{0.040,0.150,0.165},
{0.91,0.99,1.00},{0.52,0.76,0.80},{0.14,0.30,0.34},
{0.10,0.85,0.85},{0.20,0.55,1.00},{0.85,1.00,1.00},1.0,1.0,0.0)
add('Неоновые','Киберпанк','жёлтый и маджента',
{0.045,0.020,0.080},{0.075,0.035,0.130},{0.125,0.055,0.210},
{0.96,0.95,1.00},{0.70,0.62,0.86},{0.27,0.16,0.42},
{1.00,0.85,0.10},{1.00,0.20,0.65},{1.00,0.92,0.60},1.0,1.1,0.0)
add('Неоновые','Синтвейв','ретро-волна',
{0.050,0.020,0.090},{0.085,0.030,0.150},{0.140,0.050,0.240},
{0.98,0.94,1.00},{0.76,0.60,0.90},{0.30,0.15,0.45},
{1.00,0.30,0.75},{0.25,0.80,1.00},{1.00,0.80,1.00},1.0,1.1,0.0)
add('Неоновые','Матрица','цифровой дождь',
{0.000,0.035,0.010},{0.010,0.070,0.025},{0.020,0.115,0.045},
{0.80,1.00,0.85},{0.40,0.70,0.48},{0.08,0.26,0.13},
{0.10,1.00,0.35},{0.55,1.00,0.20},{0.70,1.00,0.75},0.60,1.0,0.0)
add('Неоновые','Магма','раскалённая лава',
{0.060,0.015,0.010},{0.105,0.030,0.015},{0.180,0.050,0.025},
{1.00,0.93,0.88},{0.80,0.55,0.45},{0.36,0.15,0.08},
{1.00,0.27,0.10},{1.00,0.70,0.10},{1.00,0.85,0.70},1.0,1.0,0.0)
add('Неоновые','Аврора','северное сияние',
{0.020,0.035,0.075},{0.035,0.060,0.120},{0.055,0.095,0.185},
{0.93,0.98,1.00},{0.58,0.72,0.84},{0.17,0.27,0.42},
{0.25,0.95,0.70},{0.55,0.50,1.00},{0.85,1.00,0.95},1.0,1.0,0.0)
add('Светлые','Лаванда','нежно-фиолетовая',
{0.955,0.935,0.985},{1.00,0.99,1.00},{0.915,0.885,0.965},
{0.16,0.11,0.24},{0.46,0.40,0.60},{0.78,0.72,0.88},
{0.55,0.32,0.90},{0.85,0.35,0.85},{0.55,0.40,0.80},0.45,0.30,1.0)
add('Светлые','Мята','свежая зелёная',
{0.925,0.975,0.955},{0.99,1.00,0.995},{0.875,0.945,0.915},
{0.08,0.20,0.16},{0.35,0.52,0.46},{0.70,0.84,0.78},
{0.08,0.62,0.45},{0.10,0.60,0.80},{0.25,0.60,0.50},0.45,0.30,1.0)
add('Светлые','Сакура','розовая светлая',
{0.990,0.940,0.955},{1.00,0.985,0.99},{0.975,0.895,0.925},
{0.27,0.10,0.16},{0.58,0.38,0.46},{0.90,0.75,0.82},
{0.90,0.25,0.50},{0.98,0.50,0.35},{0.85,0.45,0.60},0.45,0.30,1.0)
add('Светлые','Небо','ясный голубой',
{0.925,0.955,0.995},{0.995,1.00,1.00},{0.865,0.920,0.985},
{0.07,0.14,0.26},{0.36,0.48,0.64},{0.68,0.78,0.92},
{0.10,0.52,0.95},{0.05,0.75,0.85},{0.30,0.55,0.85},0.45,0.30,1.0)
add('Светлые','Песок','тёплая бежевая',
{0.975,0.955,0.915},{1.00,0.99,0.965},{0.945,0.905,0.830},
{0.22,0.16,0.08},{0.52,0.44,0.32},{0.85,0.78,0.64},
{0.85,0.50,0.10},{0.85,0.30,0.25},{0.75,0.55,0.25},0.45,0.30,1.0)
add('Светлые','Туман','спокойная серая',
{0.925,0.930,0.940},{0.985,0.985,0.990},{0.870,0.880,0.900},
{0.12,0.13,0.16},{0.42,0.45,0.50},{0.72,0.74,0.78},
{0.28,0.45,0.70},{0.35,0.65,0.60},{0.40,0.48,0.60},0.40,0.25,1.0)
end
do
local m=ini.main
local function num(v,lo,hi,d)
v=tonumber(v)or d
return math.max(lo,math.min(hi,v))
end
local function bool(v,d)if type(v)=='boolean'then return v end return d end
local th=tonumber(m.theme)
m.theme=(th and themes[th])and th or 1
m.speed=num(m.speed,0.3,3.0,1.0)
m.opacity=num(m.opacity,0.5,1.0,0.97)
m.rounding=num(m.rounding,0,24,14)
m.pcount=num(m.pcount,20,120,60)
m.dim=num(m.dim,0.0,0.9,0.55)
m.ar,m.ag,m.ab=num(m.ar,0,1,0.55),num(m.ag,0,1,0.36),num(m.ab,0,1,0.96)
m.px,m.py=nil,nil
m.anim=bool(m.anim,true)
m.custom=bool(m.custom,false)
m.winter=bool(m.winter,false)
m.particles=bool(m.particles,true)
m.welcomed=bool(m.welcomed,false)
m.fastgrad=bool(m.fastgrad,true)
m.autoupdate=bool(m.autoupdate,true)
m.minimal=bool(m.minimal,false)
m.seenN=tonumber(m.seenN)or 0
m.confwarn=bool(m.confwarn,true)
m.owncursor=nil
end
save()
local show,fade,openT=false,0,0
local basePos=nil
local OPEN_DUR=0.40
local tab,contentFade=1,1
local featureGroup=1
local featureGroupAnim,featureGroupDir=1,1
local layoutOffset=0
local anim={}
local fonts={}
local cardH={}
local winOpen=imgui.new.bool(true)
local frameDt=0
local animT=0
local baseAlpha=1
local curAlpha=1
local cardIdx=0
local ripples={}
local tabErr={}
local resetArm=0
local tipRequest,tipKey,tipT=nil,nil,0
local lowFx,fpsAvg,slowT=false,1/60,0
local ui={
anim=imgui.new.bool(ini.main.anim),
speed=imgui.new.float(ini.main.speed),
opacity=imgui.new.float(ini.main.opacity),
rounding=imgui.new.float(ini.main.rounding),
custom=imgui.new.bool(ini.main.custom),
accent=imgui.new.float[3](ini.main.ar,ini.main.ag,ini.main.ab),
particles=imgui.new.bool(ini.main.particles),
minimal=imgui.new.bool(ini.main.minimal),
pcount=imgui.new.float(ini.main.pcount),
dim=imgui.new.float(ini.main.dim),
}
local T={}
local WHITE={1,1,1}
local GREEN={0.25,0.85,0.55}
local RED={0.95,0.30,0.35}
local depth={alpha=0,font=0,col=0,group=0}
local function snapshot()return{depth.alpha,depth.font,depth.col,depth.group}end
local function recover(s)
while depth.group>s[4]do imgui.EndGroup();depth.group=depth.group-1 end
while depth.col>s[3]do imgui.PopStyleColor();depth.col=depth.col-1 end
while depth.font>s[2]do imgui.PopFont();depth.font=depth.font-1 end
while depth.alpha>s[1]do imgui.PopStyleVar();depth.alpha=depth.alpha-1 end
curAlpha=baseAlpha
end
local function lerp(a,b,t)return a+(b-a)*t end
local function clamp(x,a,b)return math.max(a,math.min(b,x))end
local function ease(t)return 1-(1-t)^3 end
local function lerpColor(a,b,t)return{lerp(a[1],b[1],t),lerp(a[2],b[2],t),lerp(a[3],b[3],t)}end
local function v4(c,a)return imgui.ImVec4(c[1],c[2],c[3],a or 1)end
local function b8(x)
if x<=0 then return 0 elseif x>=1 then return 255 end
return math.floor(x*255+0.5)
end
local function u32(c,a)
return b8(c[1])+b8(c[2])*256+b8(c[3])*65536+b8((a or 1)*curAlpha)*16777216
end
local function pushA(a)
imgui.PushStyleVarFloat(imgui.StyleVar.Alpha,a)
curAlpha=a;depth.alpha=depth.alpha+1
end
local function popA(prev)
imgui.PopStyleVar();depth.alpha=depth.alpha-1
curAlpha=prev
end
local function rad()return math.max(D(5),ini.main.rounding*0.7*S)end
local function cp()return HH.padK or D(16)end
local function tgW()return D(44)end
local function tgH()return D(24)end
local function now()return(imgui.GetTime and imgui.GetTime())or os.clock()end
local function msg(text,color)
if not color then
local a=T.accent or{0.55,0.36,0.96}
color=0xFF000000+math.floor(a[1]*255+0.5)*65536+math.floor(a[2]*255+0.5)*256
+math.floor(a[3]*255+0.5)
end
sampAddChatMessage(u8:decode('[Hiroto Helper] '..text),color)
end
HH.msg=msg
function HH.animOn()return ini.main.anim and not ini.main.minimal end
local dlstatus=require('moonloader').download_status
local UPD_JSON=HH.DIR..'update.json'
local UPD_NEW=HH.DIR..'new.lua'
local UPD_BAK=HH.DIR..'backup.lua'
HH.upd={info=nil,available=false,checking=false,applying=false,
apply=false,failed=false,status='',last='',t0=0,checkAt=0}
local function readFile(path)
local f=io.open(path,'rb')
if not f then return nil end
local s=f:read('*a')
f:close()
return s
end
function HH.checkUpdates(manual,quiet)
local U=HH.upd
if U.checking or U.applying then return end
if not manual and not ini.main.autoupdate then return end
U.checking,U.t0=true,os.clock()
U.failed=false
U.status='Проверка обновлений...'
os.remove(UPD_JSON)
downloadUrlToFile(UPDATES_URL,UPD_JSON,function(id,status)
if status~=dlstatus.STATUS_ENDDOWNLOADDATA then return end
if not U.checking then return end
U.checking=false
U.last=os.date('%H:%M:%S')
local txt=readFile(UPD_JSON)
os.remove(UPD_JSON)
local ok,data=pcall(decodeJson,txt or'')
local remoteN=(ok and type(data)=='table'and type(data.info)=='table')and HH.remoteN(data.info)or nil
if not remoteN then
U.failed=true
U.status='Не удалось проверить обновления'
print('[HirotoHelper] обновления: не удалось разобрать updates.json, ответ: '..tostring(txt):sub(1,80))
if manual and not quiet then msg('Не удалось проверить обновления.')end
return
end
U.info=data.info
print(string.format('[HirotoHelper] обновления: на сервере v%s (n=%s), у вас v%s (n=%d)',
tostring(data.info.version),tostring(remoteN),VERSION,VERSION_N))
if remoteN>VERSION_N then
U.available=true
U.status='Доступна версия '..tostring(data.info.version)
HH.toast('Доступно обновление','Новая версия: v'..tostring(data.info.version)..'. Откройте /'..CMD..', раздел «О скрипте», чтобы обновиться.','info',10)
local okSt,st=pcall(sampGetGamestate)
if okSt and st==3 then
msg('Вышла новая версия v'..tostring(data.info.version)..'! Откройте /'..CMD..', раздел «О скрипте», чтобы обновиться.')
end
else
U.available=false
U.status='Установлена последняя версия'
if manual and not quiet then msg('У вас последняя версия.')end
end
end)
end
function HH.applyUpdate()
local U=HH.upd
if U.applying then return end
U.applying,U.t0=true,os.clock()
U.status='Загрузка обновления...'
os.remove(UPD_NEW)
msg('Обновляемся, подождите...')
downloadUrlToFile(SCRIPT_URL,UPD_NEW,function(id,status)
if status~=dlstatus.STATUS_ENDDOWNLOADDATA then return end
if not U.applying then return end
local function fail(why)
U.applying=false
U.status='Ошибка обновления: '..why
msg('Ошибка обновления: '..why)
os.remove(UPD_NEW)
end
local new=readFile(UPD_NEW)
if not new or#new<100000 or not new:find("script_name('HirotoHelper')",1,true)then
return fail('файл повреждён или не найден')
end
local chunk,err=loadstring(new)
if not chunk then print('[HirotoHelper] ошибка синтаксиса: '..tostring(err));return fail('ошибка синтаксиса в новой версии')end
local path=thisScript().path
local old=readFile(path)
if old then
local b=io.open(UPD_BAK,'wb')
if b then b:write(old);b:close()end
end
local out=io.open(path,'wb')
if not out then return fail('не удалось записать файл скрипта')end
out:write(new)
out:close()
os.remove(UPD_NEW)
msg('Скрипт успешно обновлён!')
thisScript():reload()
end)
end
function HH.updTick()
local U=HH.upd
if#HH.toasts>0 and(not fonts.body or not T.bg)then
for i=#HH.toasts,1,-1 do
local t=HH.toasts[i]
if os.clock()-t.t0>3 then
msg(tostring(t.title)..': '..tostring(t.text))
table.remove(HH.toasts,i)
end
end
end
if U.checkAt>0 and os.clock()>=U.checkAt then
U.checkAt=0
HH.checkUpdates(false)
end
if U.apply then
U.apply=false
HH.applyUpdate()
end
if(U.checking or U.applying)and os.clock()-U.t0>20 then
U.checking,U.applying=false,false
U.failed=true
U.last=os.date('%H:%M:%S')
U.status='Нет ответа от сервера обновлений'
print('[HirotoHelper] обновления: нет ответа от сервера (таймаут 20 с)')
end
end
local function openUrl(url)
local ok=pcall(function()
local ffi=require'ffi'
pcall(ffi.cdef,'void* ShellExecuteA(void*, const char*, const char*, const char*, const char*, int);')
local r=ffi.load('shell32').ShellExecuteA(nil,'open',url,nil,nil,1)
if tonumber(ffi.cast('intptr_t',r))<=32 then error('ShellExecute')end
end)
if not ok then os.execute('start "" "'..url..'"')end
end
local function animate(id,target,speed,init)
local cur=anim[id]
if cur==nil then cur=init or 0 end
if not HH.animOn()then anim[id]=target;return target end
cur=cur+(target-cur)*math.min(1,frameDt*speed*ini.main.speed)
anim[id]=cur
return cur
end
local function pushFont(f)
if f then imgui.PushFont(f);depth.font=depth.font+1 end
end
local function popFont(f)
if f then imgui.PopFont();depth.font=depth.font-1 end
end
local function pushText(c)
imgui.PushStyleColor(imgui.Col.Text,v4(c));depth.col=depth.col+1
end
local function popText()
imgui.PopStyleColor();depth.col=depth.col-1
end
function HH.plainCursor()
if imgui.SetMouseCursor and imgui.MouseCursor then imgui.SetMouseCursor(imgui.MouseCursor.Arrow)end
end
HH.UI={n=0,drop={}}
do
local UI,on=HH.UI,imgui.OnFrame
local function same()
local now=(HH.hpc or os.clock)()
local dt=math.max(0,math.min(0.1,now-(UI.at or now)))
UI.at=now
UI.dt=UI.dt and lerp(UI.dt,dt,0.05)or 0.01
local x,y=getCursorPos()
if x~=UI.x or y~=UI.y then UI.x,UI.y,UI.act=x,y,now end
if UI.force or not UI.have or not UI.calm or not UI.calm()then return false end
local want=now-(UI.act or 0)<0.5 and 110 or 60
UI.n=UI.n+1
return UI.n<math.floor(1/math.max(UI.dt,0.0005)/want+0.35)
end
local function hook()
local R=imgui.GetRenderer and imgui.GetRenderer()
UI.R=R or false
if type(R)~='table'or not(R.NewFrame and R.EndFrame and R.d3dcontext)then return end
local new,fin,lib=R.NewFrame,R.EndFrame,imgui.lib
function UI.clean()
local list=UI.drop
if#list==0 then return end
UI.drop={}
for _,t in ipairs(list)do lib.ImGui_ImplDX9_ReleaseTexture(t)end
end
function R.NewFrame(self)
UI.skip=same()
if UI.skip then return end
UI.clean()
UI.n,UI.force=0,nil
return new(self)
end
function R.EndFrame(self)
if not UI.skip then UI.have=true;return fin(self)end
UI.skip=nil
self:SwitchContext()
local data=imgui.GetDrawData()
if data~=nil and not UI.force then lib.ImGui_ImplDX9_RenderDrawData(self.d3dcontext,data)end
end
for _,n in ipairs({'ReleaseTexture','CreateFontsTexture','InvalidateFontsTexture','InvalidateDeviceObjects'})do
local f=R[n]
if f then R[n]=function(...)UI.force=true;return f(...)end end
end
for _,n in ipairs({'CreateTextureFromFile','CreateTextureFromFileInMemory'})do
local f=R[n]
if f then
R[n]=function(...)
local tex=f(...)
return tex~=nil and HH.ffi.gc(tex,function(t)UI.force=true;UI.drop[#UI.drop+1]=t end)or nil
end
end
end
end
function imgui.OnFrame(...)
local sub=on(...)
local draw=sub._draw
if draw then
sub._draw=function(self)
if UI.skip then return end
if UI.R==nil then hook()end
return draw(self)
end
end
return sub
end
local function wake()UI.force,UI.act=true,(HH.hpc or os.clock)()end
pcall(addEventHandler,'onWindowMessage',function(m)if m>=0x100 and m<=0x109 or m>0x200 and m<=0x20E then wake()end end)
pcall(addEventHandler,'onD3DDeviceLost',wake)
pcall(addEventHandler,'onD3DDeviceReset',wake)
end
function HH.overlay(cond,draw)
local sub=imgui.OnFrame(cond,draw)
sub.HideCursor=true
return sub
end
local function hoverFx(tip)
if imgui.IsItemHovered()then
if tip then tipRequest=tip end
end
end
local function Dim(s,wrapW)
pushText(T.dim)
if wrapW then
imgui.PushTextWrapPos(imgui.GetCursorPos().x+wrapW)
imgui.Text(s)
imgui.PopTextWrapPos()
else
imgui.Text(s)
end
popText()
end
local function Gap(n)imgui.SetCursorPosY(imgui.GetCursorPosY()+n)end
local scrollCur,scrollTarget,scrollReset=0,0,false
local function goTab(i)
if HH.fsBuf and HH.fsBuf[0]~=0 then HH.fsBuf[0]=0;contentFade=0;scrollReset=true end
if tab~=i then tab=i;contentFade=0;scrollReset=true;ripples={}end
end
function HH.mainHome()if not show then basePos=nil end end
local function setShow(v)
if v and not show then
contentFade=0;scrollReset=true
lowFx,fpsAvg,slowT=ini.main.minimal==true,1/60,0
end
if not v then
HH.HirotoBindCapture=nil
if dirty then save()end
end
show=v
end
local PX,PY,NX,NY,CSN={},{},{},{},{}
local HALF_PI=math.pi/2
local function c8(x)if x<=0 then return 0 elseif x>=255 then return 255 end return math.floor(x+0.5)end
function HH.primGrad(dl,a,b,c1,c2,r,alpha)
local w,h=b.x-a.x,b.y-a.y
if h<1 then return false end
local ab=b8(alpha*curAlpha)
if ab==0 then return true end
local reserve=dl.PrimReserve
local vp0,ip0,base=dl._VtxWritePtr,dl._IdxWritePtr,dl._VtxCurrentIdx
if not reserve or vp0==nil or ip0==nil or not base then return false end
if not HH.whiteUv()then HH.primOff=true;return false end
local re=math.min(r,w*0.5,h*0.5)
if re<0 then re=0 end
local segs=re<1 and 1 or math.max(3,math.min(10,math.ceil(re/2)))
local cs=CSN[segs]
if not cs then
cs={}
for i=0,segs do cs[i*2+1],cs[i*2+2]=math.cos(i/segs*HALF_PI),math.sin(i/segs*HALF_PI)end
CSN[segs]=cs
end
local N=0
for ci=0,3 do
local cx=(ci==0 or ci==3)and(a.x+re)or(b.x-re)
local cy=(ci<=1)and(a.y+re)or(b.y-re)
for i=0,segs do
local c,sn=cs[i*2+1],cs[i*2+2]
local nx,ny
if ci==0 then nx,ny=-c,-sn
elseif ci==1 then nx,ny=sn,-c
elseif ci==2 then nx,ny=c,sn
else nx,ny=-sn,c end
N=N+1
PX[N],PY[N],NX[N],NY[N]=cx+re*nx,cy+re*ny,nx,ny
end
end
local nv,ni=2*N+1,9*N
if base+nv>=65000 then return false end
local r1,g1,b1=c1[1]*255,c1[2]*255,c1[3]*255
local dr,dg,db=(c2[1]-c1[1])*255,(c2[2]-c1[2])*255,(c2[3]-c1[3])*255
local inv,ax=1/w,a.x
local ux,uy=HH.uvx,HH.uvy
dl:PrimReserve(ni,nv)
local vp,ip=dl._VtxWritePtr,dl._IdxWritePtr
base=dl._VtxCurrentIdx
local t0=0.5
local v=vp[0]
v.pos.x,v.pos.y=(a.x+b.x)*0.5,(a.y+b.y)*0.5
v.uv.x,v.uv.y=ux,uy
v.col=c8(r1+dr*t0)+c8(g1+dg*t0)*256+c8(b1+db*t0)*65536+ab*16777216
for i=1,N do
local px,py,nx,ny=PX[i],PY[i],NX[i],NY[i]
local t=(px-ax)*inv
if t<0 then t=0 elseif t>1 then t=1 end
local rgb=c8(r1+dr*t)+c8(g1+dg*t)*256+c8(b1+db*t)*65536
local vi=vp[i]
vi.pos.x,vi.pos.y=px-nx*0.5,py-ny*0.5
vi.uv.x,vi.uv.y=ux,uy
vi.col=rgb+ab*16777216
local vo=vp[N+i]
vo.pos.x,vo.pos.y=px+nx*0.5,py+ny*0.5
vo.uv.x,vo.uv.y=ux,uy
vo.col=rgb
end
local k=0
for i=1,N do
local i2=i%N+1
ip[k],ip[k+1],ip[k+2]=base,base+i,base+i2
ip[k+3],ip[k+4],ip[k+5]=base+i,base+i2,base+N+i2
ip[k+6],ip[k+7],ip[k+8]=base+i,base+N+i2,base+N+i
k=k+9
end
dl._VtxWritePtr=vp+nv
dl._IdxWritePtr=ip+ni
dl._VtxCurrentIdx=base+nv
return true
end
local function GradRect(dl,a,b,c1,c2,r,alpha)
local w=b.x-a.x
if w<1 then return end
if ini.main.minimal then
dl:AddRectFilled(a,b,u32(lerpColor(c1,c2,0.5),alpha or 1),r)
return
end
if ini.main.fastgrad and not HH.primOff then
local ok,res=pcall(HH.primGrad,dl,a,b,c1,c2,r,alpha or 1)
if ok and res then return end
if not ok then
HH.primOff=true
print('[HirotoHelper] fastgrad отключён: '..tostring(res))
end
end
local n=clamp(math.floor(w/6),6,16)
local prev=math.floor(a.x)
for i=1,n do
local nx=(i==n)and math.ceil(b.x)or math.floor(a.x+w*i/n+0.5)
if nx>prev then
dl:PushClipRect(V2(prev,a.y-2),V2(nx,b.y+2),true)
dl:AddRectFilled(a,b,u32(lerpColor(c1,c2,(i-0.5)/n),alpha),r)
dl:PopClipRect()
end
prev=nx
end
end
local function GlowRect(dl,a,b,col,alpha,r,layers,step)
if ini.main.minimal then return end
alpha=alpha*T.glow
if alpha<0.003 then return end
if lowFx then layers=math.min(layers,2)end
for i=1,layers do
local e=i*step
dl:AddRect(V2(a.x-e,a.y-e),V2(b.x+e,b.y+e),
u32(col,alpha*(1-(i-1)/layers)),r+e,RC_ALL,step)
end
end
local function ShadowRect(dl,a,b,r,k)
if ini.main.minimal then return end
local s=T.shadow*k
if s<0.01 then return end
local off,step=D(4),D(2)
local n=lowFx and 2 or 4
local col={0.22,0.25,0.45}
for i=1,n do
local e=i*step
dl:AddRect(V2(a.x-e,a.y-e+off),V2(b.x+e,b.y+e+off),
u32(col,0.10*s*(1-(i-1)/n)),r+e,RC_ALL,step)
end
end
HH.snowCache,HH.snowCacheN={},0
function HH.winter()
if ini.main.minimal then return 0 end
if show and HH.winterK then return HH.winterK end
return ini.main.winter and 1 or 0
end
function HH.hash(i,seed)
local v=math.sin(i*12.9898+seed*78.233)*43758.5453
return v-math.floor(v)
end
function HH.noise(x,seed)
local i=math.floor(x)
local f=x-i
f=f*f*(3-2*f)
local a=HH.hash(i,seed)
return a+(HH.hash(i+1,seed)-a)*f
end
function HH.whiteUv()
if HH.uvx then return true end
local ok,uv=pcall(function()return imgui.GetFontTexUvWhitePixel()end)
if not(ok and uv)then ok,uv=pcall(function()return imgui.GetIO().Fonts.TexUvWhitePixel end)end
if not(ok and uv)then return false end
HH.uvx,HH.uvy=uv.x,uv.y
return true
end
function HH.cornerY(d,r)
if d>=r then return 0 end
return r-math.sqrt(math.max(0,r*r-(r-d)*(r-d)))
end
function HH.strip(dl,n,x0,step,top,bot,colT,colB)
if n<1 or not HH.whiteUv()then return end
local nv,ni=(n+1)*4,n*18
if dl._VtxCurrentIdx+nv>=65000 then return end
dl:PrimReserve(ni,nv)
local vp,ip,base=dl._VtxWritePtr,dl._IdxWritePtr,dl._VtxCurrentIdx
local ux,uy=HH.uvx,HH.uvy
local clearT,clearB=colT%16777216,colB%16777216
for i=0,n do
local x,t,b=x0+i*step,top[i],math.max(top[i],bot[i])
for j=0,3 do
local v=vp[i*4+j]
v.pos.x=x
v.pos.y=j==0 and t-0.6 or j==1 and t+0.4 or j==2 and b-0.4 or b+0.6
v.uv.x,v.uv.y=ux,uy
v.col=j==0 and clearT or j==1 and colT or j==2 and colB or clearB
end
end
local k=0
for i=0,n-1 do
for j=0,2 do
local q=base+i*4+j
ip[k],ip[k+1],ip[k+2]=q,q+4,q+5
ip[k+3],ip[k+4],ip[k+5]=q,q+5,q+1
k=k+6
end
end
dl._VtxWritePtr=vp+nv
dl._IdxWritePtr=ip+ni
dl._VtxCurrentIdx=base+nv
end
function HH.snowCol()return lerpColor(WHITE,T.accent2,0.06),lerpColor(WHITE,lerpColor(T.accent,T.accent2,0.5),0.34)end
HH.sTop,HH.sBot={},{}
function HH.snowCap(dl,a,b,r,seed,th,alpha)
local k=HH.winter()*(alpha or 1)
local w=b.x-a.x
if k<0.01 or w<D(24)then return end
local inset=math.min(r*0.35,w*0.1)
local n=math.max(4,math.min(240,math.floor((w-inset*2)/D(3))))
local step=(w-inset*2)/n
local key=seed..':'..n
local pr=HH.snowCache[key]
if not pr then
if HH.snowCacheN>300 then HH.snowCache,HH.snowCacheN={},0 end
pr={up={},dn={}}
for i=0,n do
pr.up[i]=0.45+0.55*HH.noise(i/12,seed)
local d=HH.noise(i/4.4,seed+7)
pr.dn[i]=0.18+0.22*HH.noise(i/8,seed+3)+(d>0.62 and(d-0.62)*2.3 or 0)
end
HH.snowCache[key]=pr
HH.snowCacheN=HH.snowCacheN+1
end
local top,bot,up,dn=HH.sTop,HH.sBot,pr.up,pr.dn
local soft=r*0.8+D(8)
for i=0,n do
local d=inset+math.min(i,n-i)*step
local taper=math.min(1,(d-inset)/soft)
taper=taper*taper*(3-2*taper)*k
local y=a.y+HH.cornerY(d,r)
top[i],bot[i]=y-up[i]*th*taper,y+dn[i]*th*taper
end
local c1,c2=HH.snowCol()
HH.strip(dl,n,a.x+inset,step,top,bot,u32(c1,math.min(1,k*1.5)),u32(c2,math.min(1,k*1.5)))
end
function HH.icicles(dl,a,b,r,seed)
local k=HH.winter()
if k<0.01 or lowFx then return end
local slot=D(17)
local col,core=lerpColor(T.accent2,WHITE,0.55),lerpColor(T.accent2,WHITE,0.9)
local x=a.x+r+D(6)
local i=0
while x<b.x-r-D(6)do
i=i+1
local h=HH.hash(i,seed)
if h*HH.noise(i/3,seed+2)>0.16 then
local len=(D(6)+D(30)*h*h)*k
local hw=D(2.2)+D(2.6)*h
local y=b.y-1
dl:AddTriangleFilled(V2(x-hw,y),V2(x+hw,y),V2(x+hw*0.1,y+len),u32(col,0.60))
dl:AddTriangleFilled(V2(x-hw*0.45,y),V2(x+hw*0.2,y),V2(x,y+len*0.72),u32(core,0.75))
end
x=x+slot*(0.6+0.8*HH.hash(i,seed+5))
end
end
function HH.flake(dl,cx,cy,r,rot,col,th)
for i=0,5 do
local a=rot+i*math.pi/3
local c,s=math.cos(a),math.sin(a)
dl:AddLine(V2(cx,cy),V2(cx+c*r,cy+s*r),col,th)
if r>3.5 then
local bx,by=cx+c*r*0.55,cy+s*r*0.55
for d=-1,1,2 do
local q=a+d*0.85
dl:AddLine(V2(bx,by),V2(bx+math.cos(q)*r*0.38,by+math.sin(q)*r*0.38),col,th)
end
end
end
end
function HH.pine(dl,x,y,h,col,snow)
dl:AddRectFilled(V2(x-h*0.05,y-h*0.14),V2(x+h*0.05,y+h*0.06),col)
for i=0,2 do
local w,t,b=h*(0.30-i*0.07),y-h*(0.52+i*0.24),y-h*(0.10+i*0.25)
dl:AddTriangleFilled(V2(x-w,b),V2(x,t),V2(x+w,b),col)
dl:AddTriangleFilled(V2(x-w*0.42,t+(b-t)*0.42),V2(x,t),V2(x+w*0.42,t+(b-t)*0.42),snow)
end
end
function HH.snowHills(dl,a,b,r,scale,k)
if k<0.01 then return end
local w=b.x-a.x
local n=math.max(8,math.floor(w/D(8)))
local step=w/n
local top,bot=HH.sTop,HH.sBot
for layer=1,2 do
local far=layer==1
local base,amp,len=(far and 74 or 40)*scale,(far and 34 or 26)*scale,(far and 13 or 19)*scale
for i=0,n do
local y=b.y-HH.cornerY(math.min(i,n-i)*step,r)
top[i]=math.min(y,b.y-D(base+amp*(HH.noise(i*step/D(len*8),11*layer)-0.5))*k)
bot[i]=y
end
if far then
local tree,snow=u32(lerpColor(T.bg,T.accent,0.26),k),u32(lerpColor(T.bg,WHITE,0.42),k)
local i=0
local x=a.x+r+D(10*scale)
while x<b.x-r-D(10*scale)do
i=i+1
local h=HH.hash(i,31)
local idx=math.floor((x-a.x)/step+0.5)
HH.pine(dl,x,top[idx]+D(5*scale),D((20+30*h)*scale)*k,tree,snow)
x=x+D((24+70*HH.hash(i,17))*scale)
end
end
local tint=lerpColor(WHITE,lerpColor(T.accent,T.accent2,far and 0.2 or 0.6),0.55)
local c=lerpColor(T.bg,tint,far and 0.16 or 0.30)
HH.strip(dl,n,a.x,step,top,bot,u32(lerpColor(c,lerpColor(tint,WHITE,0.5),far and 0.12 or 0.28),0.95*k),u32(lerpColor(c,T.bg,0.5),0.95*k))
end
end
function HH.snowBack(dl,sw,sh,t,k)
if k<0.01 or lowFx or not ini.main.particles then return end
for i=1,46 do
local z=0.35+0.65*HH.hash(i,3)
local y=(HH.hash(i,1)+t*(0.020+0.035*z))%1.06-0.03
local x=HH.hash(i,2)+math.sin(t*(0.25+0.3*z)+i)*0.012
dl:AddCircleFilled(V2(x*sw,y*sh),D(1.2+2.2*z),u32(WHITE,0.10+0.22*z*k),10)
end
end
HH.seasonStars={{0.60,0.22},{0.71,0.40,true},{0.83,0.30,true},{0.93,0.52,true},{0.80,0.72,true},
{0.10,0.80},{0.22,0.66,true},{0.34,0.84,true},{0.50,0.62},{0.58,0.88,true},{0.66,0.66,true},{0.93,0.86}}
function HH.seasonTile(id,name,sub,w,h,selected,snowy)
local p=imgui.GetCursorScreenPos()
local clicked=imgui.InvisibleButton('##season'..id,V2(w,h))
hoverFx()
local hv=animate('ssh'..id,imgui.IsItemHovered()and 1 or 0,14)
local act=animate('ssa'..id,selected and 1 or 0,12,selected and 1 or 0)
local dl,r=imgui.GetWindowDrawList(),rad()
local a,b=p,V2(p.x+w,p.y+h)
if act>0.01 or hv>0.01 then GlowRect(dl,a,b,T.accent,0.45*math.max(act,hv*0.6),r,3,D(2))end
dl:AddRectFilled(a,b,u32(lerpColor(T.bg,T.panel,0.5)),r)
dl:AddRectFilledMultiColor(V2(a.x+r*0.5,a.y+1),V2(b.x-r*0.5,a.y+h*0.6),
u32(T.accent,0.22),u32(T.accent2,0.22),u32(T.accent2,0),u32(T.accent,0))
dl:PushClipRect(V2(a.x,a.y-D(12)),b,true)
local t=animT
if snowy then
HH.snowHills(dl,a,b,r,0.46,1)
for i=1,16 do
local z=HH.hash(i,8)
local x,y=a.x+w*HH.hash(i,5),a.y+h*((HH.hash(i,6)+t*(0.04+0.05*z))%1)
if z>0.62 then HH.flake(dl,x,y,D(5),t*0.5+i,u32(T.star,0.75),1)
else dl:AddCircleFilled(V2(x,y),D(1+z),u32(T.star,0.65),8)end
end
local old,oldShow=HH.winterK,ini.main.minimal
HH.winterK,ini.main.minimal=1,false
HH.snowCap(dl,a,b,r,4,D(6))
HH.winterK,ini.main.minimal=old,oldShow
else
local px,py
for i,s in ipairs(HH.seasonStars)do
local x,y=a.x+w*s[1],a.y+h*s[2]
if s[3]then dl:AddLine(V2(px,py),V2(x,y),u32(T.accent,0.45),1)end
px,py=x,y
local tw=0.6+0.4*math.sin(t*2+i)
dl:AddCircleFilled(V2(x,y),D(4),u32(T.star,0.10*tw),12)
dl:AddCircleFilled(V2(x,y),D(1.3+HH.hash(i,23)),u32(T.star,tw),8)
end
end
dl:PopClipRect()
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.35+0.5*act),r,RC_ALL,1+act)
pushFont(fonts.h)
local ns=imgui.CalcTextSize(name)
popFont(fonts.h)
local ss=imgui.CalcTextSize(sub)
local x,y=a.x+D(14),a.y+D(14)
dl:AddRectFilled(V2(x-D(6),y-D(3)),V2(x+math.max(ns.x,ss.x)+D(8),y+ns.y+ss.y+D(7)),u32(T.bg,0.62),D(7))
pushFont(fonts.h);dl:AddText(V2(x,y),u32(T.text),name);popFont(fonts.h)
dl:AddText(V2(x,y+ns.y+D(1)),u32(T.dim),sub)
if selected then
local cx,cy=b.x-D(20),a.y+D(24)
dl:AddCircleFilled(V2(cx,cy),D(9),u32(T.accent2),20)
dl:AddLine(V2(cx-D(4),cy),V2(cx-D(1),cy+D(3)),u32(T.bg),2)
dl:AddLine(V2(cx-D(1),cy+D(3)),V2(cx+D(4),cy-D(3)),u32(T.bg),2)
end
return clicked
end
local PAL={'bg','panel','card','text','dim','off','accent','accent2','star'}
local SC={'neb','glow','shadow'}
local Tfrom,Tto,themeT={},{},1
local function targetPalette()
local base=themes[ini.main.theme]or themes[1]
local p={}
for _,k in ipairs(SC)do p[k]=base[k]end
for _,k in ipairs(PAL)do p[k]=base[k]end
if ini.main.custom then
local a={ini.main.ar,ini.main.ag,ini.main.ab}
p.accent=a
p.accent2=lerpColor(a,{a[2],a[3],a[1]},0.6)
end
return p
end
local function copyPalette(src)
local p={}
for _,k in ipairs(SC)do p[k]=src[k]end
for _,k in ipairs(PAL)do local c=src[k];p[k]={c[1],c[2],c[3]}end
return p
end
local function blendTheme(f)
for _,k in ipairs(PAL)do T[k]=lerpColor(Tfrom[k],Tto[k],f)end
for _,k in ipairs(SC)do T[k]=lerp(Tfrom[k],Tto[k],f)end
end
local function applyMetrics()
local s=imgui.GetStyle()
s.WindowBorderSize=0
s.ChildBorderSize=0
s.PopupBorderSize=0
s.FrameRounding=D(ini.main.rounding*0.5)
s.GrabRounding=D(ini.main.rounding)
s.PopupRounding=D(ini.main.rounding*0.5)
s.ScrollbarSize=D(6)
s.ScrollbarRounding=D(6)
s.ItemSpacing=V2(D(12),D(12))
s.FramePadding=V2(D(10),D(6))
end
local function applyColors()
local C,c=imgui.GetStyle().Colors,imgui.Col
C[c.Text]=v4(T.text)
C[c.TextDisabled]=v4(T.dim)
C[c.WindowBg]=v4(T.bg,0)
C[c.ChildBg]=v4(T.bg,0)
C[c.PopupBg]=v4(T.panel)
C[c.Border]=v4(T.off,0.5)
C[c.FrameBg]=v4(T.bg)
C[c.FrameBgHovered]=v4(lerpColor(T.bg,T.accent,0.15))
C[c.FrameBgActive]=v4(lerpColor(T.bg,T.accent,0.25))
C[c.ScrollbarBg]=v4(T.bg,0)
C[c.ScrollbarGrab]=v4(T.off)
C[c.ScrollbarGrabHovered]=v4(T.accent,0.7)
C[c.ScrollbarGrabActive]=v4(T.accent)
local function setc(name,col)if c[name]then C[c[name]]=col end end
setc('CheckMark',v4(T.accent2));setc('SliderGrab',v4(T.accent));setc('SliderGrabActive',v4(T.accent2))
setc('Button',v4(lerpColor(T.card,T.accent,0.15)));setc('ButtonHovered',v4(lerpColor(T.card,T.accent,0.35)))
setc('ButtonActive',v4(T.accent));setc('Separator',v4(T.off,0.6))
setc('Header',v4(lerpColor(T.card,T.accent,0.20)));setc('HeaderHovered',v4(lerpColor(T.card,T.accent,0.35)))
setc('HeaderActive',v4(T.accent));setc('ModalWindowDimBg',imgui.ImVec4(0,0,0,0.45))
end
local function setThemeInstant()
Tto=targetPalette();Tfrom=Tto;themeT=1
blendTheme(1);applyColors()
end
local function setThemeSmooth()
if not HH.animOn()or not T.bg then setThemeInstant();return end
Tfrom=copyPalette(T);Tto=targetPalette();themeT=0
end
local function applyStyle()
applyMetrics()
setThemeInstant()
end
local stars,shoot,nextShoot={},nil,3
local function newStar()
return{x=math.random(),y=math.random(),
vx=(math.random()-0.5)*0.012,vy=-(0.008+math.random()*0.022),
r=0.8+math.random()*1.5,ph=math.random()*6.28,
sp=0.6+math.random()*1.8,mix=math.random()}
end
local function syncStars()
local n=math.floor(ini.main.pcount+0.5)
while#stars<n do stars[#stars+1]=newStar()end
while#stars>n do stars[#stars]=nil end
end
local function isWinter()
return ini.main.winter==true
end
local function updateSpace(dt)
if isWinter()then
local now=os.clock()
for _,s in ipairs(stars)do
s.y=s.y+(0.012+s.r*0.016)*dt
s.x=s.x+(s.vx*0.5+math.sin(now*0.6+s.ph)*0.010+0.004)*dt
if s.y>1.02 then s.y=-0.02;s.x=math.random()end
if s.x<-0.02 then s.x=1.02 elseif s.x>1.02 then s.x=-0.02 end
end
shoot=nil
return
end
for _,s in ipairs(stars)do
s.x=s.x+s.vx*dt
s.y=s.y+s.vy*dt
if s.y<-0.02 then s.y=1.02;s.x=math.random()end
if s.x<-0.02 then s.x=1.02 elseif s.x>1.02 then s.x=-0.02 end
end
nextShoot=nextShoot-dt
if not shoot and nextShoot<=0 then
shoot={x=0.55+math.random()*0.35,y=0.05+math.random()*0.25,life=0,dur=1.0}
nextShoot=4+math.random()*6
end
if shoot then
shoot.life=shoot.life+dt
if shoot.life>=shoot.dur then shoot=nil end
end
end
local function vis(lx,ly,W,H,R)
local m=D(5)
if lx<m or ly<m or lx>W-m or ly>H-m then return 0 end
local cx=(lx<R)and R or((lx>W-R)and W-R or nil)
local cy=(ly<R)and R or((ly>H-R)and H-R or nil)
if cx and cy then
local dx,dy=lx-cx,ly-cy
if dx*dx+dy*dy>(R-m)^2 then return 0 end
end
return 1
end
local blobX,blobY,BLOB_SEG,BLOB_RING={},{},40,9
for i=0,BLOB_SEG-1 do blobX[i],blobY[i]=math.cos(i/BLOB_SEG*2*math.pi),math.sin(i/BLOB_SEG*2*math.pi)end
local function Blob(dl,cx,cy,r,col,a)
local q=a/14*T.neb*curAlpha
local nv,ni=BLOB_RING*BLOB_SEG+1,BLOB_SEG*3+(BLOB_RING-1)*BLOB_SEG*6
if q<0.002 or not HH.whiteUv()or dl._VtxCurrentIdx+nv>=65000 then return end
local base=b8(col[1])+b8(col[2])*256+b8(col[3])*65536
dl:PrimReserve(ni,nv)
local vp,ip,at,ux,uy=dl._VtxWritePtr,dl._IdxWritePtr,dl._VtxCurrentIdx,HH.uvx,HH.uvy
local v=vp[0]
v.pos.x,v.pos.y,v.uv.x,v.uv.y,v.col=cx,cy,ux,uy,b8(1-(1-q)^14)*16777216+base
local n,k=1,0
for ring=1,BLOB_RING do
local d=ring/BLOB_RING
local rr,c=r*d,b8(1-(1-q)^(14*(1-d*d)))*16777216+base
for i=0,BLOB_SEG-1 do
v=vp[n]
v.pos.x,v.pos.y,v.uv.x,v.uv.y,v.col=cx+blobX[i]*rr,cy+blobY[i]*rr,ux,uy,c
local here,nxt=at+n,at+n+(i==BLOB_SEG-1 and 1-BLOB_SEG or 1)
if ring==1 then
ip[k],ip[k+1],ip[k+2]=at,here,nxt
k=k+3
else
ip[k],ip[k+1],ip[k+2]=here-BLOB_SEG,here,nxt
ip[k+3],ip[k+4],ip[k+5]=here-BLOB_SEG,nxt,nxt-BLOB_SEG
k=k+6
end
n=n+1
end
end
dl._VtxWritePtr,dl._IdxWritePtr,dl._VtxCurrentIdx=vp+nv,ip+ni,at+nv
end
local function drawNebula(dl,wp,W,H,t)
if lowFx then return end
dl:PushClipRect(wp,V2(wp.x+W,wp.y+H),true)
Blob(dl,wp.x+W*(0.78+0.02*math.sin(t*0.20)),wp.y+H*(0.26+0.02*math.cos(t*0.17)),
D(200),T.accent,0.26)
Blob(dl,wp.x+W*(0.38+0.02*math.cos(t*0.15)),wp.y+H*(0.98+0.01*math.sin(t*0.21)),
D(280),T.accent2,0.20)
dl:PopClipRect()
end
local function drawParticles(dl,wp,W,H,R,t)
if not ini.main.particles or ini.main.minimal then return end
dl:PushClipRect(wp,V2(wp.x+W,wp.y+H),true)
local n=#stars
for i=1,n do
local s=stars[i]
s.px,s.py=wp.x+s.x*W,wp.y+s.y*H
s.v=vis(s.px-wp.x,s.py-wp.y,W,H,R)
end
if isWinter()then
for i=1,n do
local s=stars[i]
if s.v>0 then
if s.r>1.55 then
local r=D(2.2)*s.r
HH.flake(dl,s.px,s.py,r,t*(s.mix-0.5)*1.6+s.ph,u32(T.star,0.45+0.35*s.mix),lowFx and 1 or math.max(1,D(1.2)))
else
dl:AddCircleFilled(V2(s.px,s.py),(s.r*0.9+0.4)*S,u32(T.star,0.35+0.35*s.mix),10)
end
end
end
dl:PopClipRect()
return
end
if not lowFx then
local maxd=D(95)
local maxd2=maxd*maxd
if not HH.conPairs or HH.conN~=n or t<(HH.conT or 0)or t-HH.conT>0.1 then
HH.conT,HH.conN=t,n
local list,reach2={},(maxd*1.2)^2
for i=1,n do
local a=stars[i]
for j=i+1,n do
local b=stars[j]
local dx,dy=a.px-b.px,a.py-b.py
if dx*dx+dy*dy<reach2 then
list[#list+1]=i;list[#list+1]=j
end
end
end
HH.conPairs=list
end
local list=HH.conPairs
for m=1,#list,2 do
local a,b=stars[list[m]],stars[list[m+1]]
if a and b and a.v>0 and b.v>0 then
local dx,dy=a.px-b.px,a.py-b.py
local d2=dx*dx+dy*dy
if d2<maxd2 then
local k=1-math.sqrt(d2)/maxd
dl:AddLine(V2(a.px,a.py),V2(b.px,b.py),u32(T.accent,0.28*k),1)
end
end
end
end
for i=1,n do
local s=stars[i]
if s.v>0 then
local tw=0.55+0.45*math.sin(t*s.sp+s.ph)
local col=lerpColor(T.star,T.accent2,s.mix*0.5)
local r=s.r*S
if s.r>1.7 and not lowFx then
dl:AddCircleFilled(V2(s.px,s.py),r*3.4,u32(col,0.10*tw),14)
end
dl:AddCircleFilled(V2(s.px,s.py),r,u32(col,0.30+0.70*tw),8)
end
end
if shoot and not lowFx then
local p=shoot.life/shoot.dur
local env=math.sin(math.pi*p)
local len=D(240)
local dirx,diry=-0.80,0.60
local hx=wp.x+shoot.x*W+dirx*len*p
local hy=wp.y+shoot.y*H+diry*len*p
local segs,tail=9,D(90)
for k=0,segs-1 do
local f0,f1=k/segs,(k+1)/segs
local a=V2(hx-dirx*tail*f0,hy-diry*tail*f0)
local b=V2(hx-dirx*tail*f1,hy-diry*tail*f1)
dl:AddLine(a,b,u32(WHITE,0.85*env*(1-f0)),2*S)
end
dl:AddCircleFilled(V2(hx,hy),D(5),u32(T.accent2,0.25*env),14)
dl:AddCircleFilled(V2(hx,hy),D(2),u32(WHITE,env),10)
end
dl:PopClipRect()
end
local function GradText(dl,pos,text,font,t,glow)
pushFont(font)
local x=pos.x
local i=0
for ch in text:gmatch('[%z\1-\127\194-\244][\128-\191]*')do
i=i+1
local k=0.5+0.5*math.sin(t*2.2+i*0.75)
local col=lerpColor(T.accent,T.accent2,k)
if glow and not lowFx then
local g=D(1)
local gc=u32(col,0.20*T.glow)
dl:AddText(V2(x+g,pos.y),gc,ch)
dl:AddText(V2(x-g,pos.y),gc,ch)
dl:AddText(V2(x,pos.y+g),gc,ch)
dl:AddText(V2(x,pos.y-g),gc,ch)
end
dl:AddText(V2(x,pos.y),u32(col),ch)
x=x+imgui.CalcTextSize(ch).x
end
popFont(font)
return x-pos.x
end
local function Toggle(id,ptr,tip)
local w,h=tgW(),tgH()
local p=imgui.GetCursorScreenPos()
local clicked=imgui.InvisibleButton('##tg'..id,V2(w,h))
hoverFx(tip)
if clicked then ptr[0]=not ptr[0]end
local t=animate('tg'..id,ptr[0]and 1 or 0,14,ptr[0]and 1 or 0)
local hov=animate('tgh'..id,imgui.IsItemHovered()and 1 or 0,14)
local dl=imgui.GetWindowDrawList()
local a,b=p,V2(p.x+w,p.y+h)
if t>0.02 or hov>0.02 then
GlowRect(dl,a,b,T.accent,0.30*math.max(t*0.7,hov),h/2,3,D(2))
end
dl:AddRectFilled(a,b,u32(T.off),h/2)
if t>0.02 then GradRect(dl,a,b,T.accent,T.accent2,h/2,t)end
local kr=h/2-D(3)
local kx=p.x+h/2+t*(w-h)
dl:AddCircleFilled(V2(kx,p.y+h/2+1),kr+1,u32({0,0,0},0.25),20)
dl:AddCircleFilled(V2(kx,p.y+h/2),kr,u32(WHITE),20)
local wk=HH.winter()
if wk>0.01 then HH.flake(dl,kx,p.y+h/2,kr*0.72,t*1.6,u32(lerpColor(T.off,T.accent,t),wk),1)end
return clicked
end
local function ToggleTR(p,w,id,ptr,y,tip)
local cur=imgui.GetCursorScreenPos()
imgui.SetCursorScreenPos(V2(p.x+w-cp()-tgW(),y or(p.y+cp())))
local c=Toggle(id,ptr,tip)
imgui.SetCursorScreenPos(cur)
return c
end
local function Button(label,w,h,kind,id)
kind=kind or'secondary'
id=id or label
local p=imgui.GetCursorScreenPos()
local clicked=imgui.InvisibleButton('##b'..id,V2(w,h))
hoverFx()
local hv=animate('bh'..id,imgui.IsItemHovered()and 1 or 0,16)
local pr=animate('bp'..id,imgui.IsItemActive()and 1 or 0,24)
local c1,c2,t1,t2
if kind=='primary'then
c1,c2,t1,t2=T.accent,T.accent2,WHITE,WHITE
elseif kind=='danger'then
c1,c2,t1,t2={0.85,0.22,0.30},{0.98,0.45,0.30},WHITE,WHITE
elseif kind=='bind'then
c1,c2=lerpColor(T.card,T.accent,0.10),lerpColor(T.card,T.accent2,0.10)
t1,t2=T.text,T.text
else
c1,c2=lerpColor(T.card,T.accent,0.13),lerpColor(T.card,T.accent2,0.13)
t1,t2=T.accent,T.accent2
end
local k=hv*(kind=='secondary'and 0.45 or kind=='bind'and 0.35 or 0.22)
c1,c2=lerpColor(c1,t1,k),lerpColor(c2,t2,k)
if kind~='secondary'then c1,c2=lerpColor(c1,WHITE,hv*0.18),lerpColor(c2,WHITE,hv*0.18)end
local inset=pr*D(1.5)
local a=V2(p.x+inset,p.y+inset)
local b=V2(p.x+w-inset,p.y+h-inset)
local rr=rad()
local dl=imgui.GetWindowDrawList()
if hv>0.01 then
GlowRect(dl,a,b,lerpColor(c1,c2,0.5),0.40*hv,rr,3,D(2))
end
GradRect(dl,a,b,c1,c2,rr,1)
if kind=='primary'and h>=D(28)then HH.snowCap(dl,a,b,rr,11+#tostring(id)%7,D(4))end
if kind=='secondary'then
dl:AddRect(a,b,u32(T.accent,0.22+0.38*hv),rr,RC_ALL,1)
elseif kind=='bind'then
dl:AddRect(a,b,u32(T.accent2,0.32+0.28*hv),rr,RC_ALL,1)
end
if clicked and HH.animOn()then
local mp=imgui.GetIO().MousePos
ripples[id]={x=mp.x,y=mp.y,t=0}
end
local rp=ripples[id]
if rp then
rp.t=rp.t+frameDt*2.4*ini.main.speed
if rp.t>=1 then
ripples[id]=nil
else
dl:PushClipRect(a,b,true)
dl:AddCircleFilled(V2(rp.x,rp.y),w*0.8*ease(rp.t),u32(WHITE,0.25*(1-rp.t)),32)
dl:PopClipRect()
end
end
local tc=(kind=='secondary')and lerpColor(T.text,WHITE,hv)or WHITE
local ts=imgui.CalcTextSize(label)
dl:AddText(V2(p.x+(w-ts.x)/2,p.y+(h-ts.y)/2),u32(tc),label)
return clicked
end
local function CloseButton(id,size)
local p=imgui.GetCursorScreenPos()
local clicked=imgui.InvisibleButton('##cl'..id,V2(size,size))
hoverFx('Закрыть (ESC)')
local hv=animate('cl'..id,imgui.IsItemHovered()and 1 or 0,16)
local dl=imgui.GetWindowDrawList()
local a,b=p,V2(p.x+size,p.y+size)
if hv>0.01 then GlowRect(dl,a,b,{0.95,0.25,0.30},0.45*hv,size/3,3,D(2))end
dl:AddRectFilled(a,b,u32(lerpColor(T.card,{0.90,0.25,0.30},hv),0.9),size/3)
local c,m=u32(lerpColor(T.dim,WHITE,hv)),size*0.33
dl:AddLine(V2(p.x+m,p.y+m),V2(p.x+size-m,p.y+size-m),c,2)
dl:AddLine(V2(p.x+size-m,p.y+m),V2(p.x+m,p.y+size-m),c,2)
return clicked
end
local function Slider(label,id,ptr,minv,maxv,fmt,w)
local p=imgui.GetCursorScreenPos()
local dl=imgui.GetWindowDrawList()
local lh=imgui.GetTextLineHeight()
local vt=string.format(fmt,ptr[0])
local vs=imgui.CalcTextSize(vt)
dl:AddText(p,u32(T.dim),label)
dl:AddText(V2(p.x+w-vs.x,p.y),u32(T.text),vt)
local th=D(26)
local top=p.y+lh+D(4)
imgui.SetCursorScreenPos(V2(p.x,top))
imgui.InvisibleButton('##sl'..id,V2(w,th))
hoverFx()
local active=imgui.IsItemActive()
local pad=D(10)
local changed=false
if active then
local tt=clamp((imgui.GetIO().MousePos.x-(p.x+pad))/(w-2*pad),0,1)
local v=minv+(maxv-minv)*tt
if v~=ptr[0]then ptr[0]=v;changed=true end
end
local hv=animate('slh'..id,(imgui.IsItemHovered()or active)and 1 or 0,14)
local tt=clamp((ptr[0]-minv)/(maxv-minv),0,1)
local ty=top+th/2
local x0,x1=p.x+pad,p.x+w-pad
local trh=D(6)
dl:AddRectFilled(V2(x0,ty-trh/2),V2(x1,ty+trh/2),u32(T.off,0.85),trh/2)
local kx=lerp(x0,x1,tt)
if kx-x0>1 then
GradRect(dl,V2(x0,ty-trh/2),V2(kx,ty+trh/2),T.accent,T.accent2,trh/2,1)
end
if not lowFx then
for i=3,1,-1 do
dl:AddCircleFilled(V2(kx,ty),D(8)+i*D(3),u32(T.accent2,0.10*hv*T.glow),20)
end
end
dl:AddCircleFilled(V2(kx,ty),D(8)+hv*D(1.5),u32(WHITE),20)
dl:AddCircleFilled(V2(kx,ty),D(4),u32(lerpColor(T.accent,T.accent2,tt)),14)
return changed
end
local function stagger()
cardIdx=cardIdx+1
if not HH.animOn()then return 1 end
local d=math.min(cardIdx*0.08,0.4)
return ease(clamp((contentFade-d)/0.5,0,1))
end
local function Card(id,w,minH,fn,on)
if w>=D(400)then imgui.SetCursorPosX(D(10)+layoutOffset)end
local ck=stagger()
local pad=cp()
local p=imgui.GetCursorScreenPos()
local localX=imgui.GetCursorPosX()
local h=math.max(minH or 0,cardH[id]or D(70))
local pd=V2(p.x,p.y+(1-ck)*D(10))
local r=rad()
local a,b=pd,V2(pd.x+w,pd.y+h)
pushA(baseAlpha*ck)
local dl=imgui.GetWindowDrawList()
local over=imgui.IsWindowHovered()and imgui.IsMouseHoveringRect(p,V2(p.x+w,p.y+h))
local hv=animate('ch_'..id,over and 1 or 0,12)
ShadowRect(dl,a,b,r,1)
dl:AddRectFilled(a,b,u32(lerpColor(T.card,T.accent,hv*0.07),0.80),r)
if hv>0.02 then GlowRect(dl,a,b,T.accent,0.20*hv,r,2,D(2))end
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.22+0.30*hv),r,RC_ALL,1)
if on~=nil then
local k=animate('con_'..id,on and 1 or 0,12,on and 1 or 0)
if k>0.01 then
dl:AddRectFilled(V2(a.x,a.y+r*0.7),V2(a.x+D(3),b.y-r*0.7),u32(T.accent2,k),D(2))
end
end
HH.snowCap(dl,a,b,r,1+#id%9,D(6))
local hl=lerp(0.10,0.85,clamp(T.shadow,0,1))
local hx0,hx1=a.x+r,b.x-r
if hx1>hx0+4 and not ini.main.minimal then
local mx,y=(hx0+hx1)/2,a.y+1
dl:AddRectFilledMultiColor(V2(hx0,y),V2(mx,y+1),
u32(WHITE,0),u32(WHITE,hl),u32(WHITE,hl),u32(WHITE,0))
dl:AddRectFilledMultiColor(V2(mx,y),V2(hx1,y+1),
u32(WHITE,hl),u32(WHITE,0),u32(WHITE,0),u32(WHITE,hl))
end
imgui.SetCursorScreenPos(V2(pd.x+pad,pd.y+pad))
imgui.BeginGroup();depth.group=depth.group+1
fn(w-2*pad,pd,h)
imgui.EndGroup();depth.group=depth.group-1
local sz=imgui.GetItemRectSize()
cardH[id]=math.max(minH or 0,sz.y+2*pad)
popA(baseAlpha)
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(w,h))
imgui.SetCursorPosX(localX)
end
local function drawIcon(i,dl,cx,cy,col,h)
if i==1 then
dl:AddTriangleFilled(V2(cx-h,cy),V2(cx,cy-h),V2(cx+h,cy),col)
dl:AddRectFilled(V2(cx-h*0.65,cy),V2(cx+h*0.65,cy+h*0.85),col,2)
elseif i==2 then
local g=h*0.12
dl:AddRectFilled(V2(cx-h,cy-h),V2(cx-g,cy-g),col,2)
dl:AddRectFilled(V2(cx+g,cy-h),V2(cx+h,cy-g),col,2)
dl:AddRectFilled(V2(cx-h,cy+g),V2(cx-g,cy+h),col,2)
dl:AddRectFilled(V2(cx+g,cy+g),V2(cx+h,cy+h),col,2)
elseif i==3 then
for k=-1,1 do
local yy=cy+k*h*0.7
dl:AddLine(V2(cx-h,yy),V2(cx+h,yy),col,2)
dl:AddCircleFilled(V2(cx+k*h*0.4,yy),h*0.32,col,12)
end
elseif i==4 then
dl:AddCircle(V2(cx,cy),h,col,24,2)
dl:AddCircleFilled(V2(cx-h*0.35,cy-h*0.2),h*0.2,col,10)
dl:AddCircleFilled(V2(cx+h*0.35,cy-h*0.2),h*0.2,col,10)
dl:AddCircleFilled(V2(cx,cy+h*0.4),h*0.2,col,10)
elseif i==6 then
local px,py
for k=0,14 do
local a=-0.6+k/14*5.0
local x,y=cx+math.cos(a)*h,cy+math.sin(a)*h
if px then dl:AddLine(V2(px,py),V2(x,y),col,2)end
px,py=x,y
end
local x,y=cx+math.cos(-0.6)*h,cy+math.sin(-0.6)*h
dl:AddTriangleFilled(V2(x-h*0.75,y),V2(x+h*0.25,y-h*0.75),V2(x+h*0.25,y+h*0.2),col)
elseif i==8 then
dl:AddRectFilled(V2(cx-h*0.55,cy-h*0.8),V2(cx+h*0.55,cy+h),col,2)
dl:AddTriangleFilled(V2(cx-h*0.45,cy-h*0.8),V2(cx-h*0.45,cy+h*0.05),V2(cx-h*1.15,cy-h*0.15),col)
dl:AddTriangleFilled(V2(cx+h*0.45,cy-h*0.8),V2(cx+h*1.15,cy-h*0.15),V2(cx+h*0.45,cy+h*0.05),col)
dl:AddCircleFilled(V2(cx,cy-h*0.85),h*0.32,u32(T.panel),12)
elseif i==7 then
dl:AddRect(V2(cx-h*0.85,cy-h),V2(cx+h*0.85,cy+h),col,3,RC_ALL,2)
for k=-1,1 do dl:AddLine(V2(cx-h*0.4,cy+k*h*0.45),V2(cx+h*0.45,cy+k*h*0.45),col,2)end
else
dl:AddCircle(V2(cx,cy),h,col,24,2)
dl:AddLine(V2(cx,cy-h*0.05),V2(cx,cy+h*0.5),col,2)
dl:AddCircleFilled(V2(cx,cy-h*0.45),h*0.16,col,8)
end
end
local fastMap={
mapTexture=nil,cursorTexture=nil,markerTexture=nil,
mapFile=nil,loaded=false,warned=nil,render=false,
dragging=false,dragX=0,dragY=0,startX=0,startY=0,
}
local function mapArgb(a,r,g,b)
return bit.bor(b,bit.lshift(g,8),bit.lshift(r,16),bit.lshift(a,24))
end
HH.HirotoEmbeddedMapAssets={
['player2.png']={size=2183,data=[[iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAITklEQVRo3u1Ze2xVRRq/j/betve293HOuY++7qsWbERXhAXZDbvGzZoaCAZSQVZFRVKMu/qPwd0stiCysri6cbMKWpXdv3ysCyIWter6ikWIxphoUGip0OUhDxMrKO05Z2a/35w7p6dNkw190EviJHPvZOZ7zTffb+abOS7Xj2XE4qbqzf872xeM8aMZKyjj/dGK2taKsuSHqGij70KYhIdqcThY3V5SrPFwebWook19GMvTFGQpwo8aSS3x+1Q+Z/bV/V/s/dJARRt9GHPSFqL3XZGKmnc97pD5ztvvGzxf0EYfxpy0BWd8LJad5iuKGtMv+znr7+/nhmGIijb6MAaaQpyECAktkn7E5Qrwv2x8VIfndV0XFQV9GLNoCiuMxK6iKFPKgyWJo0o4xQ8d6jVhtFwBFPRhTNAQbSHtSMKTMSXzG7ergi9dcpthGW9KCNhtjIEGtIW0ChK873jdIdbx+ltiAqZp8t5D/xUVbRSMgQa0hYIDG7z+IsW47JIrbfCi/H5Vq6gynDAGGtAmEnUNhTAJK3yimT8DoBsefESXxg4M6Pzi+hmioi0nBRrQEs+GyQ4jkaglk1eUETB7KSz4Vz0HTcaYMPSNjv/wYk+EoaKNgrEeoomEagDmXvA6Er7J8X5Cq2vyEDCvX7RMuBjeRrlx6e2c4l1UtJ1ji4kWYAbvZK6CBd5QbQedsmxne4chvdzbe5hp0TQPliZOUj2lRtKiT64OaMED3snCgVCYVFJTCZD6JQ2z2NmzZ+04/+vDf6c4D3JNyazTlPQDaKNP4gO04AEvZEzGJCR4NwCQ69dttI3DyTvj8rnM51VYZeXUelS00YcxOcn16x6aNDALwCWTybLysmQv0uXu7h4bvEjcirwRHq6o7pQMaKNPJnig7e7qMcFbXgYwJ8vO58kMT7kFeN0VfOF1Nwqj9DxAb7l5JQG0nMe17K2SAW30YcxJC17ISGiZRXnjz8sq4H7rioZqdtJOwna8vNP26uHDR1lMyfJASfxEKJQKSwa00YexI0QjVwu8kEGyXnHKnnDwalpdzl+s9DdMmcm+//4HJnOdvz26WcS1Gk0/5lgt66Ij+gKCRuZH4IUMyILM8wFmK21WMvfDmLUtD+bTZivrnDXjKlbsjZpJNTfd4VHhVfRhDDQW2C0wQ4ZIs4XMiQWzODFTqVQJgbcnFKzk+/Z12eB9/71OgwwEeD8YwZOePJh3gQa0Muwgo4JkQSZkT+TJLMAbi+UW0CHEF8y/YcjJe/ttdxouAmpMza0YwZP5lDvbDJrlROvkhSzIhOyJBLMnD952AG/b1h22F48d+5rRrsTL/PFvaN9XHOEjMSDCCGOgAS145OpBFu1SAHP7ROFACKwhoJUUq/1T6qazM2fOMJnnP/5YmxXH0XSbfBcaQYbo06KpNtCCR94bIAsyIbtay9VNxCSGgHf1Hx+w77wm7SZXzrraRGxrWm6OZEiE06mElrtJVGrLftCAFjwwXt6ZITMP5rXjDWYBqoaGBh8BrZsq/2LvPhu8nZ27DV+RQg9XVXtAHAjEYyqlB4GSxLfIgVDRppThoVggExdgJlp6oRC8MgwhE7Kp7oeu8QSzeJhNqNlGAG3etU2m9D5K84q7CbxBEwCNRzPLQ8GqIzCaTl++6p7VOiqtgpgIjR0DyDUlewd4mlfcZThlzWtsMqEDuhyPwuN08oZrtyEdePFfL+nSa8ePn+CV8Xp4bSBaUdPjcYV4WUmMJnWXTvkRk5f6Awe+Yiub79bpNOagIdqDxKNXxi8SMuRqQrYAM+kar5NZACmRSKcIYD9clP0J++670zZ4n9i8hXvc5bzEp3EvGTZ/3mJj94cf2YbjDowqy57dH7MF85cYoMV7KXif2PwMl2CGbOiALugcDzBb+7eaXg2A/eHeNbpzyWfNvIpCw413UP7y9p2Dhp8dNHqkvh07XmVzZv9K8EKGUyZ0iDRb6BwbmC3wugi8gcr9dLPin3+218yvNp5IeHVVPW97coutfGBgwDayu+sAu2XZSmPZTc161/5ue3KSxqBU4qm2f/DaqilClhWWXOiALuiE7rGAWcQfAOV1h3njrxeacqlRKFT40aNf8+EvcKdOfcNb7ltvUPLGceq66O5Lr9L8vtXrjJMnT9kPXZKeDjQKrY+4U3bjNQtN6BwrmG3w0o7Bnnv230PCZ7hHkeNv3vS0kcteyhACwdLkaS2SuZ8m0oI2+nLpaWzT408Zkse5Yk7Zzz37Iq6kTAnXbh0tmK07bzJbC0BlU9N437d9TO4+8JTMY1C2b283fzrjF9hOeakvRh7P/FNVM/VSGNrUt4XGGGhmXjHXfGnbK+agE3QhU+5GfX19DDpJ95mqaF31aMAsgBOP5n6HMLh3VYsuFcmlR9m1aw+jc8HA1ujzKJwebzu0SPZnw+TYIIxFU7OJ5jW6I4vt9NrGRcauzt1s8A3VsB0DndBt2XDuYM6nDun1tPTmC89vHRI3XfsPsBXLf6uX+mNkSJj29dpPtai4FjrDb3g6bYdBTEldR2fBJ+At9WvIZIcAHQU6oduy4dwn4LU+F6UX+4tV/su5jf0HD/aaR44cM9e0/ElXoykBUDpZD1MCBw/5HIZ6/k9oyvFiynvuhAzIgkwCvw4d0AWd0A0bxoID+mBX9aa/SOVxNccrE/XCcMptTuM5JBhMqsMnfS4OQoGMmJU79UE2dEAXdEL3WD4M5vfeeIBC5GFKA/ZSLv+lGk5vcgJUXnRGKb9oMEutroNs6IAu6ITusT632Iytra2epqYm7/Akbxy/6osCHdA1nh/Hhx8k3gl6OfCMoGdc78bn6xl80p7bfyyjKf8Dn1qjExZ7GaEAAAAASUVORK5CYII=]]},
['checkpoint2.png']={size=1051,data=[[iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAD4klEQVRo3t1azU9TQRDvtpRWwa+zMfJx04g3bsZwISRE0UsLEbjIHwDnagJHy6H9GxT/FDyASYkmkhRMvKjBCw1wkbavziYzyWSy+94++p6v7eGX17y3O1+7Mzs701Tn0ZNUPyNqggqQBmQAQwIZ/KZ6TQGFwmVCzKHxKkkF0gahtaXHAU8BRcAaoojvJgBZgzLp/6mAEoLfQQHfA+qAv4COBZeAI8AHwCLO5YqouBXglroPKAN+GgRtA1qAJqKF7+Q4PXcbMGbhEakCZPVhwBvAKROEhNVCeog2gyfetxA0vwF4C8gJXpEpMITPKcAeY9xEocjqTSGYBFe0g3Ob7Ps+4LHg2bUCROgl4MwieMuw13/jfj/C35cGZUyKnCMvJyVchV8VjE2/vwOqgGcYbUZZuBzFd/pbBXDsQG/VRQmXPf+CWZpbjFbgC2AZcD2EP+mxr3CupMf5LAT5RFC0eQi4EES5EpvM8VKGE5eDn9A0Poc0PEGb+F2gDNbo5BfndbQ5EEtLDHQEmhOCq5BnCVdkjkW1tuBZQ1mM54Tf1ikxh+2wcKhD3jSOyXaZDih2Mk8jbY8pQbxLtq1k2jqa6F2MBjyGU9SYZcJHlZQRrVkW1fi5cY4yKbmVbFFnW1iAlnMzpPAqxAoRzS3Bk2Qom6KSZKaftwB/hAX08xsyCcpZlMEnlIOfkO9pHoeCt4cy3RSypkzWLwgL0HPJIS7LSHEDkXLMdYj2kkWGgpTB5Lwf2clIzvQDQ57fliDB8oB1wC6ewBqfABv4zU8Jop9DnjxF0TLtSGeW2yfLTsk223+VAOuTQPcwn7HlQp9xjJ8SxKPCfIAMecx8RXEFiNgEy1k8tnTzPiciRYZrGLM7eCeQmSndEw5wrO16ST42z7aPx3KscS6z3D4zIubTpDEfq5HFNpjwthWgb+s+K0o8xoUxaRVmuMxSiEVDpvgLMCK93xC99i2ZqSkD3XOgN4K8Zca7yGWWCqwZ9l2drZCyMNOR5oRZy6YAfTth0clGM4OpuPTHtX5X4LWfAn27haJw4vUknTiOMNqyhNFaHGG0Fw+yapiDjFt3J4ZUYjfuVGIgkrmgdPqw19NplwvNVi9faAbiStkrl3rvqpd6WVapWcoqjRjKKo2oyiphC1v5LgpbeYfC1oOwhS25lRYCSotfr1haXI6ztCij0kqI4u5zwKShuDuJxd0qjg2it9JtcTep8vpZlOX1JBocU1E3OEwtppJDi8nzaTFJRU+xbTUcV4vJ1uR7F0GTr4y0Ym/y2dqstzHJcm2z1rHNWkyizRqm0V1gje5CLzW6B+avBgPzZ49E8Q8Lx217wLHBjAAAAABJRU5ErkJggg==]]},
['cursor.png']={size=1154,data=[[iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAE3RFWHRTb2Z0d2FyZQBSZW5kZXJXYXJlzv4SIwAABCpJREFUeJzlW79LHEEU/pQQ1q1mm/wBlyYpIhGr2OaEYKFGOZAjegaDfbAwf4Ki/0DgWAhIiotwhwQsNK1pjMGQQgL6B1yxisUKVzgp1vPX7Zudndnd2Ts/eHgw7rv33n4735uZPcAshgEUTQbwyOSXA1gE4ADYNRyHETgA+JUVTAXRb+qLEdz9sM8PBh5uGOAhYMSDQQk3ybftQbFgH50FODYaUYYYRmfybTMqiVmhBroAOwbjygQF0MkbkcSsZVBmoltOPQqDuC19lPWsJC4iOvm29SQLwqSPsp6TxCLkk29byUikKUEkfT0viULpsyzrjt0bH047uCxkkJQ+t+rCrbpK13YLHAikz2t63D/3RQzgSFkS02ZACUQCE+MToZ9D0NUsIKWv9rXGeYtfm4ABXSuJpPSVpkt3kuctzsszZaoAqUpimo8ASd3SdGc+U2+nRL66rjMs9Pf3k9J3/+7ffgyoa5CSJKbFgMXLy8vQgbXVNfKi9dV1kc+uYYHDGCOl7+jvEckA3uJR3WFXrBLJVd/YmzFh8rzF+cT4hKgAK0YyioljEAmc/DuJLIDX9EQF8IxkFAOxpC/M/HOfb3zZEBUh143RDmLO/GEF8M99UQH2kww4SRUogNjWDtP9KExNkn2B8RNlCp8h2fbKMCCCBTUjGQpArvoYY9LJ37fnz56LimDsRDkMyyACrW/WlQuw/X07dUnsS8IJAukLvSO8xbUc9z0mQzwF8PTqrzKSmARLIJJf+rik7VzQOjvIycYpKX1e01Om/+1JkfKPBCRRlwGkJEXs8sRCniWRlD6v6SXGgDQlUYcBDvLRlpJzkAx0ChCavGVZKM+U4TAHDtNfvQ5YAxiwBlCZq4AxFisWGejIYKj0WZaFi/MLDbc0nCcOzs7OwoaUJVGVASTtBBOWNgQTq7IkqhaA3J6K2NzUwuT4pGg4sy0z8iWnwReD2rN+lA29HBIpQmxJVGEAWenZd7MK7uJh4f2CaDg2C1QK0BUbk7JQKQA50x7+OdQIRQ4Hvw9Ew1oLI1mQS1/btlOfA2zbFs0BmTwC36gB3/fR2GoouJRDY6sB3/dF/0LGRkG1ESLX/4wxnDbTYaKgEQKAEwTNUCyo9gHCSs9/mFd0q+Uz9t3XgfDNDwDcrbqJrAa9psfdqit67tsHJpmr00pEUNytutoFkEg+sf3BuIhkAQBemasoJ1+Zq8gkb/TV2rBffnRsizPGYu0O1zfr19dF+YfmvmASu8IrkNRf27Yx8moExddFjBZH74zt7O5g98cu9n7uRUndbawC+BQr2pSg8iaoruXqdMhBtkWoIadrkkhlSMBy/5JECXI/jIhrHnJyECIDB8GdSqIQ3pWvXFI+Cu1CkK/NCOwYGSSe1OGoDAoIKDyMIKkCbpI7RbCYOQXwC0Fff5JFUP8Bvo2Mtw/edVIAAAAASUVORK5CYII=]]},
['marker.png']={size=1129,data=[[iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAAE3RFWHRTb2Z0d2FyZQBSZW5kZXJXYXJlzv4SIwAABBFJREFUeJztmrFv4zYUhz/R1kGFl7uik9EpuP4FboEMGeXhgK4eO+puytAtnYqbrp095fwfnNcCHewxQAsk3jJnKjQdLl2CpGVCdRDVKE5sU7QYqo0+QIABP5GPP5HUe48KsizjKSN8O+CbVgDfDvimFcC3A75pBfDtgG9aAXw74JuuiVEQBHX2GZeuAXAOnAHz0lULJlFuYGSkBUjD0NqZvpQvgENglIiHJ95EKYAp8CYNw/Mt+gIaJEBfyh1glgix8zIK2BUBX/11d1adRhm/yYw//s6YKHUGDNMwPLPsD2iIAOXBD3uCvav1y+koyphdqK1EqCLAY2yCh6aDB9i7Chj2BIkQO+RLxilOBehLGSdCxIDR4AsK20SIuC9l7Ma7HNczYATwttOpfGPpnlGN/tzDtQCDhrSxEtcC7NTQxn9agFrQMYQTGi3A826tEeiDNFqAx+DJC2CUDK2iL+WA/DU1AF7gbsP6VER3mjN9LYBpGoYL24atQ+G+lB+A0X737iS6Uvfvt4kDAMaB4uP1Xf+ipTk7vlaQZ5BvirDZaS6gn/phIsQA4Nue4JsKUV7BUZT3W0zBXYs2jqOMXy5yxcu5gzMByN/rHxIhBqax/TI/3tz8+1unvxTp8auesBJiOYEiXx5OBJglQsTbDr4Y+DKJEHzRDdjPqu/NJRHm5CLUng3GQPwyCpwMvvjv43XG71H188q9q4Dn3QCdfBnnD1UEGCVCsCvsg5N1gy/b/Hqx2e4hvr+dOU4EiIF7lRwTjiyeqM0sKGH8Oq4igHVio9emsX0V2xUY+2oqgLNkxCFGPpsKUJSurdAlLmP7KrYrONfXRqr0ZC2AzVvDJh4oYRwaVxFgCjB9Zr8+TZ5sIgSvenYzoOTb1PSeKj29nyi1OL20253fdjpEYr0IRSBk+/RPLzMmSi2A96b3VI0E40SIGeTruimhcLndiVJD9PGaq2QoJg+JAftMr45kqGhndpsQDdMwnDs/GdKnPYdFzX8dkYAfgvrS4YfQ0/4gDcO59g8wE8CqIKLz7mFfytfcLYjcI0GA3fi5Zm1QdM5tQcR4zS+zVUVId7yy876Un6gniPp8m9PidTz5mmArgG8H1vGnwQa4LY0W4DFwLYB1/lBuw9UGCO4FsK7X19zGSlwLMI8EvMtuNlsu8S67Kc4AjBMbG5wKkIbhdIyaA5xUKHEda9sxap6GoVMBtgqEDDkYo064BD4TfL0h5j+OMuaXijEK4GfXzj3OZ3KZHAAn+wi+fBbwnVzxnWAnj/314IdpEFp9NNmoz+RKTg2AnzYlUPpg42CbA0+XR2N18Jrbz2SL6u2idFknNss0VYAyRaLk5D1fmwD/Z9pQ2LcDvmkF8O2Ab1oBfDvgm1YA3w745h+mPtZEAFEDzAAAAABJRU5ErkJggg==]]},
}
function HH.HirotoEmbeddedFileSize(path)
local f=io.open(path,'rb')
if not f then return 0 end
local size=f:seek('end')or 0
f:close()
return size
end
function HH.HirotoWriteBase64File(path,encoded,expectedSize)
if HH.HirotoEmbeddedFileSize(path)>0 then return true end
local tmp=path..'.tmp'
local f=io.open(tmp,'wb')
if not f then return false end
local map={}
local alphabet='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
for i=1,#alphabet do map[alphabet:byte(i)]=i-1 end
local value,bits,chunk=0,0,{}
for i=1,#encoded do
local byte=encoded:byte(i)
if byte~=61 then
local digit=map[byte]
if digit then
value=value*64+digit
bits=bits+6
if bits>=8 then
bits=bits-8
chunk[#chunk+1]=string.char(math.floor(value/2^bits)%256)
if#chunk>=8192 then
f:write(table.concat(chunk))
chunk={}
end
value=value%2^bits
end
end
end
end
if#chunk>0 then f:write(table.concat(chunk))end
f:close()
if HH.HirotoEmbeddedFileSize(tmp)~=expectedSize then os.remove(tmp);return false end
os.remove(path)
if not os.rename(tmp,path)then os.remove(tmp);return false end
return true
end
HH.ASSET_URL='https://raw.githubusercontent.com/hirotoqq/HirotoHelper/main/assets/'
HH.ASSETS={
['map.png']={dir='\\map',size=701708,
sha='e7046351da5b00e673f9ecf784b330f5b9029795828de6e8327fa576ab105d6d'},
['map_color.png']={dir='\\map',size=889230,
sha='4a24d2eeccffd518df580dfb1585d573d388a122e6f25e2eac0cb2aac4fe9121'},
['map_dark.png']={dir='\\map',size=425919,
sha='f6286d7379eeb2e0d54851d902115b38eb0556ffd2aa7b7c1c7cc09b08ef8734'},
['map_light.png']={dir='\\map',size=463387,
sha='b20d6c84c8c1b784ca3e0a48bfaa1b3ef128038cd86e297625d6962eddf2ade2'},
['map_gray.png']={dir='\\map',size=850884,
sha='240c6d0daba0b01330df4897976ca749f174a56f09db4683d21282d3294fb1e4'},
['maps_preview.png']={dir='\\map',size=146400,
sha='b31ec37a9b5fdc21f464d01fb821717690c09c90c6027f813dfe02a4ff450d9d'},
['QuickEnterByDarkP1xel.asi']={dir='\\config\\HirotoHelper',size=36352,
sha='b4ab6180dcac0187f594024d1ec1604ee18a54ab09348f1a219d0b62244ce47b'},
['samp-cursor-patch.asi']={dir='\\config\\HirotoHelper',size=22528,
sha='41114b9d6274fc576f4d19cd5989443e999c4d44a357219e92501901530fe8f4'},
}
do
local band,bnot,bxor,ror,rshift,tobit=bit.band,bit.bnot,bit.bxor,bit.ror,bit.rshift,bit.tobit
local K,H0={},{}
local n,p=0,2
while n<64 do
local prime=true
for d=2,math.floor(math.sqrt(p))do if p%d==0 then prime=false;break end end
if prime then
n=n+1
if n<=8 then H0[n]=tobit(math.floor((p^0.5%1)*2^32))end
K[n]=tobit(math.floor((p^(1/3)%1)*2^32))
end
p=p+1
end
function HH.sha256(s)
local len=#s
s=s..'\128'..('\0'):rep((55-len)%64)..'\0\0\0'
..string.char(math.floor(len/2^29)%256,math.floor(len/2^21)%256,
math.floor(len/2^13)%256,math.floor(len/2^5)%256,len*8%256)
local w={}
local h1,h2,h3,h4,h5,h6,h7,h8=unpack(H0)
for pos=1,#s,64 do
for i=1,16 do
local a,b,c,d=s:byte(pos+i*4-4,pos+i*4-1)
w[i]=tobit(a*16777216+b*65536+c*256+d)
end
for i=17,64 do
local x,y=w[i-15],w[i-2]
w[i]=tobit(w[i-16]+bxor(ror(x,7),ror(x,18),rshift(x,3))
+w[i-7]+bxor(ror(y,17),ror(y,19),rshift(y,10)))
end
local a,b,c,d,e,f,g,h=h1,h2,h3,h4,h5,h6,h7,h8
for i=1,64 do
local t1=h+bxor(ror(e,6),ror(e,11),ror(e,25))+bxor(band(e,f),band(bnot(e),g))+K[i]+w[i]
local t2=bxor(ror(a,2),ror(a,13),ror(a,22))+bxor(band(a,b),band(a,c),band(b,c))
h,g,f,e,d,c,b,a=g,f,e,tobit(d+t1),c,b,a,tobit(t1+t2)
end
h1,h2,h3,h4=tobit(h1+a),tobit(h2+b),tobit(h3+c),tobit(h4+d)
h5,h6,h7,h8=tobit(h5+e),tobit(h6+f),tobit(h7+g),tobit(h8+h)
end
local out={}
for i,v in ipairs({h1,h2,h3,h4,h5,h6,h7,h8})do out[i]=bit.tohex(v)end
return table.concat(out)
end
end
function HH.assetPath(name)return getWorkingDirectory()..HH.ASSETS[name].dir..'\\'..name end
function HH.assetValid(name,path)
local a,data=HH.ASSETS[name],readFile(path)
return data~=nil and#data==a.size and HH.sha256(data)==a.sha
end
function HH.assetStart(name)
local a,path=HH.ASSETS[name],HH.assetPath(name)
local dir=getWorkingDirectory()..a.dir
if not doesDirectoryExist(dir)then createDirectory(dir)end
a.try=(a.try or 0)+1
a.state,a.t0,a.doneAt,a.nextAt='wait',os.clock(),nil,nil
a.tmp=path..'.part'..a.try
local tmp=a.tmp
os.remove(tmp)
print('[HirotoHelper] скачиваю '..name..' (попытка '..a.try..')')
local ok,err=pcall(downloadUrlToFile,HH.ASSET_URL..name,tmp,function(_,status)
if a.tmp==tmp and(status==dlstatus.STATUS_ENDDOWNLOADDATA or status==dlstatus.STATUSEX_ENDDOWNLOAD)then
a.doneAt=a.doneAt or os.clock()
end
end)
if not ok then print('[HirotoHelper] '..tostring(err));a.doneAt=-100 end
end
function HH.assetGet(name)
local a=HH.ASSETS[name]
if not a.state then
if HH.assetValid(name,HH.assetPath(name))then a.state='ok'else HH.assetStart(name)end
end
return a.state,HH.assetPath(name)
end
function HH.assetRetry(name)
local a=HH.ASSETS[name]
if a.state=='fail'then a.state,a.try=nil,0 end
end
function HH.assetTick()
local now=os.clock()
for name,a in pairs(HH.ASSETS)do
if a.state=='wait'then
if a.nextAt then
if now>=a.nextAt then HH.assetStart(name)end
elseif a.doneAt and HH.HirotoEmbeddedFileSize(a.tmp)==a.size and HH.assetValid(name,a.tmp)then
local path=HH.assetPath(name)
os.remove(path)
if os.rename(a.tmp,path)then
a.state='ok'
print('[HirotoHelper] скачан '..name)
else
a.state,a.failAt='fail',now
print('[HirotoHelper] не удалось сохранить '..path)
end
for i=1,3 do os.remove(path..'.part'..i)end
elseif(a.doneAt and now-a.doneAt>3)or now-a.t0>120 then
os.remove(a.tmp)
if a.try<3 then
a.nextAt=now+5*a.try
else
a.state,a.failAt='fail',now
print('[HirotoHelper] не удалось скачать '..name)
end
end
end
end
end
HH.MAPS={
{id='color',name='Стандартная',file='map_color.png',pic=1},
{id='std',name='Полупрозрачная',file='map.png',pic=0},
{id='dark',name='Бордовая',file='map_dark.png',pic=2},
{id='light',name='Серая №1',file='map_light.png',pic=3},
{id='gray',name='Серая №2',file='map_gray.png',pic=4},
}
function HH.mapSel()
for _,m in ipairs(HH.MAPS)do if m.id==ini.fastmap.map then return m end end
return HH.MAPS[1]
end
function HH.HirotoEnsureEmbeddedMapAssets()
local dir=getWorkingDirectory()..'\\map'
if not doesDirectoryExist(dir)then createDirectory(dir)end
for name,asset in pairs(HH.HirotoEmbeddedMapAssets)do
HH.HirotoWriteBase64File(dir..'\\'..name,asset.data,asset.size)
end
end
local function fastMapLoad(name)
local path=getWorkingDirectory()..'\\map\\'..name
if not doesFileExist(path)then return nil end
local ok,texture=pcall(renderLoadTextureFromFile,path)
return ok and texture or nil
end
local function fastMapLoadTextures()
if not fastMap.loaded then
fastMap.loaded=true
HH.HirotoEnsureEmbeddedMapAssets()
fastMap.cursorTexture=fastMapLoad('cursor.png')
fastMap.markerTexture=fastMapLoad('marker.png')
fastMap.player2=fastMapLoad('player2.png')
fastMap.checkpoint2=fastMapLoad('checkpoint2.png')
end
if HH.mapEdit then HH.mapPrevState=HH.assetGet('maps_preview.png')end
local want=HH.mapSel().file
if fastMap.mapFile==want then return end
local st=HH.assetGet(want)
if st=='fail'then
if fastMap.warned~=want then
fastMap.warned=want
HH.toast('Карта не скачалась','Проверьте интернет. Скрипт попробует ещё раз через минуту.','error')
end
if os.clock()-HH.ASSETS[want].failAt>60 then HH.assetRetry(want)end
end
if st~='ok'then return end
local old=fastMap.mapTexture
fastMap.mapFile,fastMap.mapTexture=want,fastMapLoad(want)
if old and renderReleaseTexture then pcall(renderReleaseTexture,old)end
if not fastMap.mapTexture then msg('Не удалось открыть moonloader/map/'..want)end
end
function HH.cpDefault(c)
return c.ringColor==0xFF2D3D and c.dotColor==0xFF2D3D and c.ringSize==20 and c.dotSize==6
and math.abs(c.ringWidth-2.5)<0.05
end
function HH.pngRgba(n,px,h)
h=h or n
local bxor,band,shr,char=bit.bxor,bit.band,bit.rshift,string.char
if not HH.crcT then
HH.crcT={}
for i=0,255 do
local c=i
for _=1,8 do c=band(c,1)==1 and bxor(shr(c,1),0xEDB88320)or shr(c,1)end
HH.crcT[i]=c
end
end
local function be(v)return char(band(shr(v,24),255),band(shr(v,16),255),band(shr(v,8),255),band(v,255))end
local function chunk(id,data)
local c,d=-1,id..data
for i=1,#d do c=bxor(HH.crcT[band(bxor(c,d:byte(i)),255)],shr(c,8))end
return be(#data)..d..be(bit.bnot(c))
end
local rows={}
for y=0,h-1 do rows[#rows+1]='\0'..table.concat(px,'',y*n+1,y*n+n)end
local raw=table.concat(rows)
local a,b=1,0
for i=1,#raw do a=(a+raw:byte(i))%65521;b=(b+a)%65521 end
local z={'\120\1'}
for i=1,#raw,65535 do
local part=raw:sub(i,i+65534)
local len=#part
z[#z+1]=char(i+len>#raw and 1 or 0,len%256,math.floor(len/256),255-len%256,255-math.floor(len/256))..part
end
z[#z+1]=be(bit.bor(bit.lshift(b,16),a))
z=table.concat(z)
return'\137PNG\r\n\26\n'..chunk('IHDR',be(n)..be(h)..'\8\6\0\0\0')..chunk('IDAT',z)..chunk('IEND','')
end
function HH.cpPixels(c,n)
local px,mid={},(n-1)/2
local ro,dr=c.ringSize/2,c.dotSize/2
local ri=math.max(0,ro-c.ringWidth)
local function rgb(v)return bit.band(bit.rshift(v,16),255),bit.band(bit.rshift(v,8),255),bit.band(v,255)end
local r1,g1,b1=rgb(c.ringColor)
local r2,g2,b2=rgb(c.dotColor)
for y=0,n-1 do
for x=0,n-1 do
local d=math.sqrt((x-mid)^2+(y-mid)^2)
local ar=clamp(ro-d+0.5,0,1)*clamp(d-ri+0.5,0,1)
if ri<=0 then ar=clamp(ro-d+0.5,0,1)end
local ad=dr>0 and clamp(dr-d+0.5,0,1)or 0
local al=ad+ar*(1-ad)
local k=al>0 and ad/al or(d<(dr+ri)/2 and dr>0)and 1 or 0
local function mix(p,q)return math.floor(p+(q-p)*k+0.5)end
px[#px+1]=string.char(mix(r1,r2),mix(g1,g2),mix(b1,b2),math.floor(al*255+0.5))
end
end
return px
end
function HH.cpTexture()
local c=ini.fastmap
if HH.cpDefault(c)and fastMap.checkpoint2 then return fastMap.checkpoint2,24 end
local key=table.concat({c.ringColor,c.ringSize,string.format('%.1f',c.ringWidth),c.dotColor,c.dotSize},' ')
if fastMap.cpKey~=key and os.clock()-(fastMap.cpAt or-1)>0.1 then
fastMap.cpKey,fastMap.cpAt=key,os.clock()
local path=getWorkingDirectory()..'\\map\\cp_custom.png'
local f=io.open(path,'wb')
if f then
f:write(HH.pngRgba(64,HH.cpPixels(c,64)));f:close()
local old=fastMap.cpTex
fastMap.cpTex=fastMapLoad('cp_custom.png')
if old and renderReleaseTexture then pcall(renderReleaseTexture,old)end
end
end
if fastMap.cpTex then return fastMap.cpTex,64 end
return fastMap.checkpoint2,24
end
local function fastMapKeyDown(f)
if not f then return false end
local key=f.mouseKey or f.bindCode
if not key then return false end
local best,held=HH.bindBest(key)
if not HH.bindHit(f,best,held)then return false end
if f.mouseKey and HH.HirotoMouseButtons and HH.HirotoMouseButtons[f.mouseKey]then
return true
end
return type(key)=='number'and key>0 and isKeyDown(key)
end
local function fastMapSize()
local w,h=getScreenResolution()
local size=math.floor(h*0.55)+ini.fastmap.sizeOffset
if size<50 then size=50 end
return w/2-size/2+ini.fastmap.offsetX,h/2-size/2+ini.fastmap.offsetY,size
end
local function fastMapCoord(x,y)
local mx,my,size=fastMapSize()
x=math.max(-3000,math.min(3000,x))
y=math.max(-3000,math.min(3000,y))
local k=size/6000
return mx+(x+3000)*k,my+size-(y+3000)*k
end
local function fastMapPlayerColor(id)
local ok,color=pcall(sampGetPlayerColor,id)
if not ok or not color then return 0xFFFFFFFF end
local r=bit.band(bit.rshift(color,16),0xFF)
local g=bit.band(bit.rshift(color,8),0xFF)
local b=bit.band(color,0xFF)
return mapArgb(255,r,g,b)
end
HH.cp={std=nil,race=nil,last='race'}
function HH.cpSet(kind,pos)
if type(pos)~='table'and type(pos)~='cdata'and type(pos)~='userdata'then return end
HH.cp[kind],HH.cp.last={pos.x,pos.y},kind
end
function HH.cpMemory()
for id=0,31 do
local base=0xC7F158+id*56
local ok,used=pcall(readMemory,base+2,1,false)
if ok and used~=0 then
local okX,x=pcall(readMemory,base+0x10,4,false)
local okY,y=pcall(readMemory,base+0x14,4,false)
if okX and okY then
x,y=representIntAsFloat(x),representIntAsFloat(y)
if x~=0.0 or y~=0.0 then return{x,y}end
end
end
end
end
function HH.cpGet()
local c=HH.cp
local p=c[c.last]or c.std or c.race
if p then return p end
local now=os.clock()
if not c.memAt or now-c.memAt>0.5 then c.memAt,c.mem=now,HH.cpMemory()end
return c.mem
end
local function fastMapEditDrag()
local mx,my=getCursorPos()
if isKeyDown(0x01)then
if not fastMap.dragging and not imgui.GetIO().WantCaptureMouse then
local mapX,mapY,size=fastMapSize()
if mx>=mapX and mx<=mapX+size and my>=mapY and my<=mapY+size then
fastMap.dragging=true
fastMap.dragX,fastMap.dragY=mx,my
fastMap.startX,fastMap.startY=ini.fastmap.offsetX,ini.fastmap.offsetY
end
end
if fastMap.dragging then
ini.fastmap.offsetX=fastMap.startX+(mx-fastMap.dragX)
ini.fastmap.offsetY=fastMap.startY+(my-fastMap.dragY)
end
elseif fastMap.dragging then
fastMap.dragging=false
dirty=true
end
end
local function fastMapWheel()
if type(getMousewheelDelta)~='function'then return end
local d=getMousewheelDelta()
if d~=0 then
ini.fastmap.sizeOffset=ini.fastmap.sizeOffset+d*6
dirty=true
end
end
function HH.mapGpsLine(sx,sy,px,py,gx,gy)
local c=ini.fastmap
local x,y=fastMapCoord(gx,gy)
local from,to=c.playerNew and 10 or 0,c.cpNew and math.max(c.ringSize,c.dotSize)/2 or 0
local len2d=math.sqrt((x-sx)^2+(y-sy)^2)
if len2d>from+to then
local ux,uy=(x-sx)/len2d,(y-sy)/len2d
renderDrawLine(sx+ux*from,sy+uy*from,x-ux*to,y-uy*to,c.gpsWidth,c.gpsColor)
end
if not c.gpsDist then return end
local font=HH.getFont('mapdist','Arial',10,13)
if not font then return end
local d=math.sqrt((gx-px)^2+(gy-py)^2)
HH.kmText=HH.kmText or u8:decode(' км')
local text=d>=1000 and string.format('%.1f',d/1000)..HH.kmText or string.format('%.0f ',d)..HH.wpMeters
local okL,len=pcall(renderGetFontDrawTextLength,font,text)
local mx,_,size=fastMapSize()
len=okL and len or 40
local tx=math.max(mx+2,math.min(mx+size-len-2,x-len/2))
local half=c.cpNew and math.max(c.ringSize,c.dotSize)/2 or c.cpSize/2
renderFontDrawText(font,text,tx,y+math.max(13,math.floor(half+3)),0xFFFFFFFF)
end
local function fastMapRender()
if not fastMap.render or sampIsDialogActive()or sampIsScoreboardOpen()then return end
local mx,my,size=fastMapSize()
local alpha=math.floor(ini.fastmap.alpha)
if fastMap.mapTexture then
renderDrawTexture(fastMap.mapTexture,mx,my,size,size,0,mapArgb(alpha,255,255,255))
else
renderDrawBox(mx,my,size,size,mapArgb(math.floor(alpha*0.75),30,30,36))
end
local px,py,pz=getCharCoordinates(PLAYER_PED)
local sx,sy=fastMapCoord(px,py)
local cp=HH.cpGet()
if HH.mapEdit and not cp then cp={px>0 and px-1700 or px+1700,py>0 and py-1200 or py+1200}end
if cp and ini.fastmap.gpsLine then HH.mapGpsLine(sx,sy,px,py,cp[1],cp[2])end
local heading=-360-getCharHeading(PLAYER_PED)
if ini.fastmap.playerNew and fastMap.player2 then
renderDrawTexture(fastMap.player2,sx-12,sy-12,24,24,heading,0xFFFFFFFF)
elseif fastMap.cursorTexture then
renderDrawTexture(fastMap.cursorTexture,sx-7.5,sy-7.5,15,15,heading,0xFFFFFFFF)
else
renderDrawBox(sx-6,sy-6,12,12,0xFFFFFFFF)
end
local allChars=(type(getAllChars)=='function'and getAllChars())or{}
for _,ped in ipairs(allChars)do
local ok,id=sampGetPlayerIdByCharHandle(ped)
if ok and doesCharExist(ped)and ped~=PLAYER_PED and not sampIsPlayerNpc(id)then
local cx,cy,cz=getCharCoordinates(ped)
local x,y=fastMapCoord(cx,cy)
local color=fastMapPlayerColor(id)
if cz>pz+5 then
renderDrawPolygon(x,y,21,21,3,0,0xFF000000)
renderDrawPolygon(x,y,15,15,3,0,color)
elseif cz<pz-5 then
renderDrawPolygon(x,y,21,21,3,180,0xFF000000)
renderDrawPolygon(x,y,15,15,3,180,color)
else
renderDrawBox(x-6,y-6,12,12,0xFF000000)
renderDrawBox(x-5,y-5,10,10,color)
end
end
end
local okB,foundBlip,bx,by=pcall(getTargetBlipCoordinates)
if okB and foundBlip and bx and by then
local x,y=fastMapCoord(bx,by)
if fastMap.markerTexture then
renderDrawTexture(fastMap.markerTexture,x-12.5,y-12.5,25,25,0,mapArgb(155,255,255,255))
else
renderDrawBox(x-5,y-5,10,10,0xCCFF4444)
end
end
if cp then
local x,y=fastMapCoord(cp[1],cp[2])
local tex,size
if ini.fastmap.cpNew then tex,size=HH.cpTexture()end
if tex then
if size==64 then x,y=math.floor(x+0.5),math.floor(y+0.5)end
renderDrawTexture(tex,x-size/2,y-size/2,size,size,0,0xFFFFFFFF)
else
local n=ini.fastmap.cpSize
renderDrawBox(x-n/2,y-n/2,n,n,0xFF000000)
renderDrawBox(x-n/2+1,y-n/2+1,n-2,n-2,0xFF000000+ini.fastmap.cpColor)
end
end
end
function HH.fastMapStop()
fastMap.render,fastMap.dragging=false,false
end
local function fastMapUpdate()
local f=HH.featById.fastmap
if not(f and f.enabled[0])then fastMap.render=false;return end
fastMapLoadTextures()
if HH.mapEdit then
fastMap.render=true
fastMapEditDrag()
if not imgui.GetIO().WantCaptureMouse then fastMapWheel()end
fastMap.prevDown=fastMapKeyDown(f)
else
fastMap.dragging=false
local down=fastMapKeyDown(f)
if not sampIsCursorActive()then
if ini.fastmap.hold then
fastMap.render=down
elseif down and not fastMap.prevDown then
fastMap.render=not fastMap.render
end
end
fastMap.prevDown=down
end
fastMapRender()
end
local wplineHasWp=false
local wplineLeft=false
local wplineX,wplineY,wplineZ=0.0,0.0,0.0
local wplinePrevX,wplinePrevY=nil,nil
local function wplineWorldToScreen(x,y,z)
local a,b,c=convert3DCoordsToScreen(x,y,z)
if type(a)=='boolean'then
if not a or b==nil or c==nil then return nil,nil end
return b,c
end
if a==nil or b==nil then return nil,nil end
return a,b
end
local function wplineInFront(x,y,z)
local cx,cy,cz=getActiveCameraCoordinates()
local lx,ly,lz=getActiveCameraPointAt()
return(lx-cx)*(x-cx)+(ly-cy)*(y-cy)+(lz-cz)*(z-cz)>0.0
end
local function wplineSetPoint(x,y,z)
wplineX,wplineY,wplineZ=x,y,z
wplineHasWp=true
wplineLeft=false
end
local function wplineTogglePoint()
if wplineHasWp then
wplineHasWp=false
wplineLeft=false
msg('Метка трейсера убрана.')
else
local x,y,z=getCharCoordinates(PLAYER_PED)
wplineSetPoint(x,y,z)
msg('Метка трейсера установлена.')
end
end
local function wplineAutoRotate(px,py)
if not ini.wpline.autoRotate then
wplinePrevX,wplinePrevY=px,py
return
end
if wplinePrevX~=nil then
local jump=math.sqrt((px-wplinePrevX)^2+(py-wplinePrevY)^2)
if jump>10.0 and wplineHasWp then
local newDist=math.sqrt((px-wplineX)^2+(py-wplineY)^2)
local oldDist=math.sqrt((wplinePrevX-wplineX)^2+(wplinePrevY-wplineY)^2)
if newDist<oldDist then
local dx,dy=wplineX-px,wplineY-py
local heading=math.deg(math.atan2(-dx,dy))
if heading<0 then heading=heading+360.0 end
pcall(setCharHeading,PLAYER_PED,heading)
local cameraAngle=math.rad(heading-90)
lua_thread.create(function()
for _=1,3 do
pcall(setCameraPositionUnfixed,0.0,cameraAngle)
wait(0)
end
end)
end
end
end
wplinePrevX,wplinePrevY=px,py
end
HH.wpCache={}
function HH.wpLines(seg)
local c=HH.wpCache[seg]
if not c then
local pts={}
for i=0,seg do
local a=2*math.pi*i/seg
pts[#pts+1]={math.cos(a),math.sin(a)}
end
c={pts}
HH.wpCache[seg]=c
end
return c
end
local function wplineDrawMarker(x,y,z)
local cfg=ini.wpline
local rad0=cfg.markerRadius
local lines=HH.wpLines(cfg.markerSegments)
for _,pl in ipairs(lines)do
local px,py
for _,pt in ipairs(pl)do
local sx,sy=wplineWorldToScreen(x+pt[1]*rad0,y+pt[2]*rad0,z)
if sx and sy then
if px then renderDrawLine(px,py,sx,sy,cfg.markerWidth,cfg.markerColor)end
px,py=sx,sy
else
px=nil
end
end
end
end
HH.wpMeters=u8:decode('м')
function HH.wpDrawLine(x0,y0,z0,x1,y1,z1)
local cx,cy,cz=getActiveCameraCoordinates()
local lx,ly,lz=getActiveCameraPointAt()
local fx,fy,fz=lx-cx,ly-cy,lz-cz
local fl=math.sqrt(fx*fx+fy*fy+fz*fz)
if fl<1e-6 then return end
fx,fy,fz=fx/fl,fy/fl,fz/fl
local d0=(x0-cx)*fx+(y0-cy)*fy+(z0-cz)*fz
local d1=(x1-cx)*fx+(y1-cy)*fy+(z1-cz)*fz
local NEAR=0.5
if d0<NEAR and d1<NEAR then return end
if d0<NEAR then
local t=(NEAR-d0)/(d1-d0)
x0,y0,z0=x0+(x1-x0)*t,y0+(y1-y0)*t,z0+(z1-z0)*t
elseif d1<NEAR then
local t=(NEAR-d1)/(d0-d1)
x1,y1,z1=x1+(x0-x1)*t,y1+(y0-y1)*t,z1+(z0-z1)*t
end
local ax,ay=wplineWorldToScreen(x0,y0,z0)
local bx,by=wplineWorldToScreen(x1,y1,z1)
if not(ax and ay and bx and by)then return end
local cfg=ini.wpline
local w=cfg.lineWidth
local col=cfg.lineColor
renderDrawLine(ax,ay,bx,by,w,col)
end
function HH.wpDot(x,y,z)
local cfg=ini.wpline
if not wplineInFront(x,y,z)then return end
local sx,sy=wplineWorldToScreen(x,y,z)
if not(sx and sy)then return end
local size,col=cfg.dotPx,cfg.dotOwn and cfg.dotColor or cfg.lineColor
renderDrawPolygon(sx,sy,size,size,24,0,col)
end
local function wplineUpdate()
local px,py,pz=getCharCoordinates(PLAYER_PED)
wplineAutoRotate(px,py)
if not wplineHasWp then return end
do
local d2=math.sqrt((px-wplineX)^2+(py-wplineY)^2)
if d2>10.0 then
wplineLeft=true
elseif wplineLeft and d2<=0.5 and math.abs(pz-wplineZ)<6.0 and ini.wpline.autoRemove then
wplineHasWp=false
wplineLeft=false
msg('Вы дошли до метки, метка трейсера убрана.')
return
end
end
local interior=0
local okI,valueI=pcall(getInteriorFromChar,PLAYER_PED)
if okI and type(valueI)=='number'then interior=valueI end
if interior~=0 then return end
local cfg=ini.wpline
local okG,gz=pcall(getGroundZFor3dCoord,wplineX,wplineY,wplineZ+5.0)
if not(okG and type(gz)=='number')then gz=wplineZ end
local tx,ty,tz=wplineX,wplineY,gz+cfg.groundOffset
local dx,dy,dz=tx-px,ty-py,tz-pz
local distance=math.sqrt(dx*dx+dy*dy+dz*dz)
if distance>cfg.hideDistance then return end
if cfg.lineOn then
local feet=pz-(isCharInAnyCar(PLAYER_PED)and 0.5 or 0.95)
local z0,z1=feet+cfg.groundOffset+cfg.lineFromH,tz+cfg.lineToH
HH.wpDrawLine(px,py,z0,tx,ty,z1)
if cfg.dotEnd then HH.wpDot(tx,ty,z1)end
if cfg.dotStart then HH.wpDot(px,py,z0)end
end
if not wplineInFront(tx,ty,tz)then return end
local sx,sy=wplineWorldToScreen(tx,ty,tz)
if not(sx and sy)then return end
local sw,sh=getScreenResolution()
if sx<0 or sx>sw or sy<0 or sy>sh then return end
wplineDrawMarker(tx,ty,tz)
local font=cfg.showDistance and HH.getFont('wpdist','Arial',14,13)
if font then
local text=string.format('%.0f ',distance)..HH.wpMeters
local okL,len=pcall(renderGetFontDrawTextLength,font,text)
local okH,hgt=pcall(renderGetFontDrawHeight,font)
len=okL and len or 0
hgt=okH and hgt or 14
pcall(renderFontDrawText,font,text,sx-len/2,sy-hgt/2,0xFFFFFFFF)
end
end
HH.ffi=require'ffi'
HH.memory=require'memory'
do
local ok,mod=pcall(require,'socket')
HH.sock=(ok and type(mod)=='table')and mod or nil
end
HH.TRAIN_DLG=8812
HH.TD_BASE=2028
HH.cap={dlg=nil,start=0,at=0,time=nil,input=''}
HH.train={code=nil,start=0,n=0,busy=false,btn=0,inp=''}
HH.ownTd={}
HH.fonts={}
HH.pcMsgs={}
HH.ejList={}
HH.srvOffset=0
HH.lastBuy,HH.lastEject,HH.errAt=-100,-100,-100
HH.ctx={domkrat='car',limit='car',sport='car',adrenaline='foot',sbiv='foot'}
for i=HH.TD_BASE+1,HH.TD_BASE+17 do HH.ownTd[i]=true end
HH.s={
veh=HH.dec('{90EE90}Поздравляем! Теперь этот транспорт принадлежит вам!'),
biz=HH.dec('этот бизнес ваш!'),
house=HH.dec('этот дом ваш!'),
flood=HH.dec('Не флуди!'),
tried=HH.dec('попытался выкинуть из транспорта игрока'),
ejected=HH.dec('выкинул'),
robot=HH.dec('проверка на робота'),
captcha=HH.dec('капч'),
datePat=HH.dec('Сегодняшняя дата:%s*{%x+}(%d+):(%d+):(%d+)'),
timePat=HH.dec('Текущее время:%s*{%x+}(%d+):(%d+):(%d+)'),
nowWord=HH.dec('Текущее время'),
}
HH.fails={
{HH.dec('Ответ неверный!'),true},
{HH.dec('Неверный код!'),true},
{HH.dec('Этот дом уже куплен!'),false,'house'},
{HH.dec('Этот дом уже кем то куплен!'),false,'house'},
{HH.dec('Этот бизнес уже кем то куплен'),false,'biz'},
}
function HH.rlower(s)
s=tostring(s):lower()
return(s:gsub('[\192-\223\168]',function(ch)
local b=ch:byte()
if b==168 then return string.char(184)end
return string.char(b+32)
end))
end
function HH.on(id)
local f=HH.featById[id]
return f~=nil and f.enabled[0]==true
end
function HH.featErrReset(f)f.errN,f.pauses,f.pauseTo=0,0,nil end
function HH.featError(f,err)
local now=os.clock()
local gap=now-(f.errAt or-1000)
if gap>600 then HH.featErrReset(f)end
if gap>10 then f.errN=0 end
f.errAt,f.errN=now,(f.errN or 0)+1
if f.errN==1 then print('[HirotoHelper] ошибка в функции '..f.id..': '..tostring(err))end
if f.errN<5 then return end
f.errN,f.pauses=0,(f.pauses or 0)+1
local sec=math.min(300,30*2^(f.pauses-1))
f.pauseTo=now+sec
if f.onPause then pcall(f.onPause)end
if HH.posMode and HH.posMode==({pluschat='pc',servertime='ct'})[f.id]then
HH.posMode=nil
pcall(showCursor,false)
end
print(string.format('[HirotoHelper] функция %s приостановлена на %d с',f.id,sec))
if f.pauses==1 then
HH.msg('Сбой в функции «'..f.name..'». Она включится сама через '..sec..' с, подробности в moonloader.log.')
end
end
function HH.featSet(id,value)
local f=HH.featById[id]
if not f then return end
f.enabled[0]=value
HH.featErrReset(f)
ini.features[id]=value
dirty=true
if not value and f.onDisable then pcall(f.onDisable)end
end
function HH.featChanged(f)
HH.featErrReset(f)
if f.enabled[0]then
if f.onEnable then pcall(f.onEnable)end
else
if f.onDisable then pcall(f.onDisable)end
end
end
function HH.safe(fn,...)
local ok,r=pcall(fn,...)
if ok then return r end
if os.clock()-HH.errAt>5 then
HH.errAt=os.clock()
print('[HirotoHelper] '..tostring(r))
end
end
function HH.msec()
if HH.sock and HH.sock.gettime then return math.floor((HH.sock.gettime()%1)*1000)end
local sec,clk=os.time(),os.clock()
if HH.msSec~=sec then HH.msSec,HH.msClock=sec,clk end
return math.min(999,math.floor((clk-HH.msClock)*1000))
end
function HH.srvNow()return os.time()+HH.srvOffset end
function HH.timeText(withMs)
local t=HH.srvNow()
if withMs then
local d=os.date('*t',t)
return string.format('%02d:%02d:%02d:%03d',d.hour,d.min,d.sec,HH.msec())
end
return os.date('%H:%M:%S',t)
end
function HH.getFont(slot,name,size,style)
local e=HH.fonts[slot]
if e and e.name==name and e.rsize==size and e.style==style then return e.f end
local sz=math.max(1,tonumber(size)or 12)
if e and e.f then pcall(renderReleaseFont,e.f)end
local ok,f=pcall(renderCreateFont,tostring(name),sz,tonumber(style)or 0)
HH.fonts[slot]={name=name,rsize=size,style=style,f=ok and f or nil}
return ok and f or nil
end
function HH.clickPlace(mode,tbl,text)
HH.posMode,HH.posAt,HH.posTbl=mode,os.clock(),tbl
setShow(false)
msg(text)
end
function HH.placing(mode,font,text,defColor)
if HH.posMode~=mode then return nil end
showCursor(true)
local cx,cy=getCursorPos()
if os.clock()-HH.posAt>0.3 and isKeyJustPressed(0x01)then
HH.posTbl.x,HH.posTbl.y=cx,cy
HH.posMode=nil
dirty=true
showCursor(false)
msg('Расположение сохранено.')
return nil
end
return cx,cy
end
pcall(HH.ffi.cdef,'void* GetModuleHandleA(const char* name);')
HH.noDoors={}
for _,m in ipairs{581,509,481,462,521,463,510,522,461,448,468,586}do HH.noDoors[m]=true end
function HH.doorList()
return{2,3}
end
function HH.inDoorCar()
return isCharInAnyCar(PLAYER_PED)and not isCharOnAnyBike(PLAYER_PED)and not isCharInAnyHeli(PLAYER_PED)
and not isCharInAnyTrain(PLAYER_PED)and not isCharInAnyBoat(PLAYER_PED)
end
function HH.tickDoors()
if not HH.inDoorCar()then return end
local veh=storeCarCharIsInNoSave(PLAYER_PED)
if HH.noDoors[getCarModel(veh)]then return end
local now=os.clock()
if veh==HH.doorVeh and now-(HH.doorT or 0)<0.25 then return end
HH.doorVeh,HH.doorT=veh,now
for _,d in ipairs(HH.doorList())do pcall(popCarDoor,veh,d)end
end
function HH.doorsRestore()
HH.doorVeh=nil
if not HH.inDoorCar()then return end
local veh=storeCarCharIsInNoSave(PLAYER_PED)
for _,d in ipairs(HH.doorList())do pcall(fixCarDoor,veh,d)end
end
function HH.capTime()
local c=HH.cap
if c.time and os.clock()-c.at<30 then return c.time end
end
function HH.argb(c)
return 0xFF000000+math.floor(c[1]*255+0.5)*65536+math.floor(c[2]*255+0.5)*256
+math.floor(c[3]*255+0.5)
end
function HH.capCol(ok)
local a=T.accent or{0.55,0.36,0.96}
if ok==true then return HH.argb(lerpColor(a,WHITE,0.40))end
if ok==false then return HH.argb(lerpColor(a,{0,0,0},0.35))end
return HH.argb(a)
end
function HH.capMark(dt,input)return string.format('%.3f сек. [%s]',dt,(tostring(input):gsub('[^%w]','?')))end
function HH.capChat(dt,input,ok,was)
local c=ini.captcha
local mark=HH.capMark(dt,input)
local extra=(ok==false and was)and('. Было: '..was)or''
if not c.timerChat then
if extra~=''then msg('Неверный код'..extra,HH.capCol(false))end
return
end
if ok==true then
msg('Капча верная: '..mark,HH.capCol(true))
elseif ok==false then
msg('Капча неверная: '..mark..extra,HH.capCol(false))
else
msg('Время ввода капчи: '..mark,HH.capCol(nil))
end
end
function HH.capResolve(ok)
local p=HH.cap.pend
if not p then return end
HH.cap.pend=nil
HH.capChat(p.dt,p.input,ok)
end
function HH.showTimer(dt,input,ok,was)
local c=ini.captcha
if c.timerScreen then
local col=ok==false and'~r~'or(ok and'~g~'or'~y~')
pcall(printStyledString,string.format('%s%.3f sec!',col,dt),3000,7)
end
if ok==nil then
HH.capResolve(nil)
HH.cap.pend={dt=dt,input=input,at=os.clock()}
else
HH.capChat(dt,input,ok,was)
end
end
function HH.captchaOk(t)
local c=ini.captcha
c.vcode=c.vcode+1
if t and(c.record==0 or t<c.record)then c.record=t-t%0.001 end
dirty=true
end
function HH.onPurchase()
local cc=ini.captcha
local t=HH.capTime()
HH.captchaOk(t)
HH.capResolve(true)
if HH.on('textlovlya')then
local text=cc.purchaseText~=''and cc.purchaseText or HH.dec('Покупка успешно выполнена')
if HH.on('texttime')and t then text=string.format('%s [%.3f]',text,t)end
if HH.on('textcap')and HH.cap.input~=''then text=text..' ['..HH.cap.input..']'end
local delay=cc.purchaseDelay
lua_thread.create(function()
if delay>0 then wait(delay)end
sampSendChat(text)
end)
end
end
function HH.trainClear()
local n=HH.train.n
for i=1,n do pcall(sampTextdrawDelete,HH.TD_BASE+i)end
HH.train.n=0
end
function HH.trainAbort()
local tr=HH.train
tr.code=nil
tr.btn,tr.inp=0,''
tr.busy=false
tr.dialogAt=0
HH.trainClear()
end
function HH.seg(x,y,size,boxX,scale)
local tr=HH.train
tr.n=tr.n+1
local id=HH.TD_BASE+tr.n
sampTextdrawCreate(id,'LD_SPAC:white',x,y)
sampTextdrawSetLetterSizeAndColor(id,0,size*scale,0x80808080)
sampTextdrawSetBoxColorAndSize(id,1,0xFF759DA3,boxX,0.0)
end
function HH.digit(d,X,Y,s)
local r,seg=math.random,HH.seg
if d==0 then
seg(X-5,Y+5,(r()*(4-3)+3),X+8,s)
elseif d==1 then
seg(X-2,Y,5.7,X-17,s);seg(X+3,Y,5.7,X+17,s)
elseif d==2 then
seg(X+8,Y+8,0.85,X-16,s);seg(X-8,Y+28,0.85,X+15,s)
elseif d==3 then
seg(X+10,Y+6,1.1,X-16.5,s);seg(X+10,Y+25,1.3,X-16.5,s)
elseif d==4 then
seg(X+10,Y,1.6,X-7,s);seg(X+10,Y+25,2.75,X-16,s)
elseif d==5 then
seg(X-6,Y+7,0.8,X+15,s);seg(X+10,Y+26,1.2,X-16,s)
elseif d==6 then
seg(X-7.5,Y+7,1,X+15,s);seg(X+10,Y+(r()*(29-27)+27),1.1,X-10,s)
elseif d==7 then
seg(X-14,Y+6,5.1,X+7,s)
elseif d==8 then
local dx=r()*(9-8)+8
seg(X+dx,Y+8,1.275,X-6,s);seg(X+dx,Y+28,1.2,X-6,s)
else
seg(X+7,Y+7,1.25,X-7,s);seg(X+7,Y+26,1.275,X-16,s)
end
end
function HH.trainShow()
HH.trainClear()
local tr,cc=HH.train,ini.captcha
math.randomseed(os.time()+math.floor(os.clock()*1000000))
for _=1,20 do math.random()end
local r=math.random()^0.4
if math.random(0,1)==1 then r=1-r end
local scale=0.93+r*(1.06-0.94)
tr.n=tr.n+1
local id=HH.TD_BASE+tr.n
sampTextdrawCreate(id,'LD_SPAC:white',240,116)
sampTextdrawSetLetterSizeAndColor(id,0,7.3*scale,0x80808080)
sampTextdrawSetBoxColorAndSize(id,1,0xFF1A2432,404,0.0)
tr.n=tr.n+1
id=HH.TD_BASE+tr.n
sampTextdrawCreate(id,'LD_SPAC:white',242,119)
sampTextdrawSetLetterSizeAndColor(id,0,6.5*scale,0x80808080)
sampTextdrawSetBoxColorAndSize(id,1,0xFF759DA3,400,0.0)
local digits,code={},''
for i=1,4 do
local d=math.random(0,9)
digits[i]=d;code=code..d
end
local last=0
if cc.zero and math.random()>=cc.zeroChance then last=math.random(0,9)end
digits[5]=last;code=code..last
local nextPos=math.random()*(31-30)-30.5
for i=0,4 do
nextPos=nextPos+math.random()*(31-30)+29.5
tr.n=tr.n+1
id=HH.TD_BASE+tr.n
sampTextdrawCreate(id,'usebox',259+nextPos,124)
sampTextdrawSetLetterSizeAndColor(id,0,(math.random()*(5.3-5)+5)*scale,0x80808080)
sampTextdrawSetBoxColorAndSize(id,1,0xFF1A2432,30,math.random()*(26.5-25)+25)
sampTextdrawSetAlign(id,2)
HH.digit(digits[i+1],259+nextPos,124,scale)
end
tr.code=code
tr.start=os.clock()
HH.TR.begin()
HH.trainDialog()
end
function HH.trainDialog()
local tr=HH.train
if not tr.code or sampIsDialogActive()then return end
sampShowDialog(HH.TRAIN_DLG,HH.dec('{F89168}Тренировка капчи'),
HH.dec('{FFFFFF}Введите {C6FB4A}5{FFFFFF} символов, которые\nпоявились у Вас {C6FB4A}на{FFFFFF} экране.'),
HH.dec('Принять'),HH.dec('Отмена'),1)
tr.dialogAt=os.clock()
end
function HH.trainFinish(button,input)
local tr=HH.train
if not tr.code then return end
local code=tr.code
local dt=os.clock()-tr.start
input=tostring(input or'')
tr.code=nil
tr.btn,tr.inp=0,''
HH.trainClear()
if button~=1 then return end
HH.TR.finish(input,dt)
if input==code then
HH.captchaOk(dt)
HH.showTimer(dt,input,true)
else
ini.captcha.ncode=ini.captcha.ncode+1
dirty=true
HH.showTimer(dt,input,false,code)
end
end
function HH.tickCaptcha()
local pend=HH.cap.pend
if pend and os.clock()-pend.at>3 then
HH.cap.pend=nil
HH.capChat(pend.dt,pend.input,nil)
end
local tr=HH.train
if not tr.code then return end
local ok,result,button,_,input=pcall(sampHasDialogRespond,HH.TRAIN_DLG)
if not ok or not result then
if tr.code and not sampIsDialogActive()
and os.clock()-(tr.dialogAt or tr.start or 0)>0.4 then
pcall(HH.trainDialog)
end
return
end
if button==255 then button,input=tr.btn,tr.inp end
HH.trainFinish(button,input or'')
end
function HH.beginCaptchaTraining()
local tr=HH.train
if tr.busy or tr.code or sampIsDialogActive()then return end
tr.busy=true
lua_thread.create(function()
local d=ini.captcha.randomDelay and(math.random()*(340-40)+40)or 34
wait(d)
tr.busy=false
if sampIsDialogActive()then return end
local ok,err=pcall(HH.trainShow)
if not ok then
HH.trainAbort()
print('[HirotoHelper] trainShow: '..tostring(err))
end
end)
end
function HH.pcAdd(color,text)
local p=ini.pluschat
local ok=p.showAll
if not ok then
if HH.pcWordsSrc~=p.words then
HH.pcWordsSrc,HH.pcWords=p.words,{}
for w in HH.rlower(p.words):gmatch('[^|]+')do HH.pcWords[#HH.pcWords+1]=w end
end
local lt=HH.rlower(text)
for _,w in ipairs(HH.pcWords)do
if lt:find(w,1,true)then ok=true;break end
end
end
if ok then table.insert(HH.pcMsgs,{bit.rshift(color,8),text,os.time()})end
end
function HH.tickPlusChat()
local p=ini.pluschat
local font=HH.getFont('pc',p.font,p.size,p.style)
if not font then return end
local msgs=HH.pcMsgs
if p.ttl>0 then
local now=os.time()
for i=#msgs,1,-1 do
if now-msgs[i][3]>p.ttl then table.remove(msgs,i)end
end
end
while#msgs>p.lines do table.remove(msgs,1)end
local x,y,list=p.x,p.y,msgs
local cx,cy=HH.placing('pc')
if cx then
x,y=cx,cy
if#list==0 then list={{0xFFFFFF,HH.dec('Здесь будет плюс-чат'),os.time()}}end
end
for k,v in ipairs(list)do
if k>p.lines then break end
local text=p.timestamp and(os.date('[%H:%M:%S] ',v[3])..v[2])or v[2]
renderFontDrawText(font,text,x,y,bit.bor(v[1],0xFF000000))
y=y+renderGetFontDrawHeight(font)+2
end
end
function HH.tickCTime()
local c=ini.ctime
local font=HH.getFont('ct',c.font,c.size,c.style)
if not font then return end
local text=HH.timeText(c.ms)
local cx,cy=HH.placing('ct')
if cx then
renderFontDrawText(font,text,cx,cy,0xFFFFFFFF,false)
else
renderFontDrawText(font,text,c.x,c.y,0xFF000000+c.color,false)
end
end
function HH.tickVehicleHP()
if not isCharInAnyCar(PLAYER_PED)then return end
local v=ini.vehiclehp
local car=storeCarCharIsInNoSave(PLAYER_PED)
if not doesVehicleExist(car)then return end
local x,y,z=getCarCoordinates(car)
local sx,sy=convert3DCoordsToScreen(x,y,z+0.6)
if not(sx and sy)then return end
local font=HH.getFont('vhp',v.font,v.size,v.style)
if not font then return end
local okH,lh=pcall(renderGetFontDrawHeight,font)
lh=(okH and tonumber(lh)or v.size+2)+1
sy=sy+v.size*2
local function line(text)
renderFontDrawText(font,text,sx,sy,0xFF000000+v.color)
sy=sy+lh
end
if v.hp then line(string.format('%.0f',getCarHealth(car)))end
if v.speed then line(string.format('%.0f',getCarSpeed(car)*3.6))end
if v.lock then line(getCarDoorLockStatus(car)~=0 and'LOCK'or'OPEN')end
end
pcall(HH.ffi.cdef,[[
typedef struct {
    long lfHeight, lfWidth, lfEscapement, lfOrientation, lfWeight;
    uint8_t lfItalic, lfUnderline, lfStrikeOut, lfCharSet, lfOutPrecision, lfClipPrecision, lfQuality, lfPitchAndFamily;
    char lfFaceName[32];
} HH_LOGFONTA;
typedef int (__stdcall *HH_FONTENUMPROC)(const HH_LOGFONTA*, const void*, uint32_t, intptr_t);
int __stdcall EnumFontFamiliesExA(void* hdc, HH_LOGFONTA* lf, HH_FONTENUMPROC proc, intptr_t lParam, uint32_t flags);
void* __stdcall GetDC(void* hwnd);
int __stdcall ReleaseDC(void* hwnd, void* hdc);
]])
function HH.sysFonts(refresh)
if HH.fontCache and not refresh then return HH.fontCache end
local ffi,names,seen=HH.ffi,{},{}
local ok=pcall(function()
local gdi,usr=ffi.load('gdi32'),ffi.load('user32')
local dc=usr.GetDC(nil)
if dc==nil then return end
local lf=ffi.new('HH_LOGFONTA')
lf.lfCharSet=1
local cb=ffi.cast('HH_FONTENUMPROC',function(plf)
local name=ffi.string(plf.lfFaceName)
if name~=''and name:sub(1,1)~='@'and not seen[name]then
seen[name]=true
names[#names+1]=name
end
return 1
end)
pcall(gdi.EnumFontFamiliesExA,dc,lf,cb,0,0)
cb:free()
usr.ReleaseDC(nil,dc)
end)
if not ok or#names==0 then
names={'Arial','Calibri','Consolas','Courier New','Segoe UI','Tahoma','Times New Roman','Verdana'}
end
table.sort(names,function(a,b)return HH.rlower(a)<HH.rlower(b)end)
HH.fontCache=names
return names
end
function HH.emulRpc(id,v)
HH.selfSet=true
local bs=raknetNewBitStream()
raknetBitStreamWriteInt8(bs,v)
pcall(raknetEmulRpcReceiveBitStream,id,bs)
raknetDeleteBitStream(bs)
HH.selfSet=false
end
function HH.lockActive()
return ini.cmds.lock and HH.on('settime')and(HH.lockHour~=nil or HH.lockWeather~=nil)
end
function HH.reapplyLock()
if not HH.lockActive()or sampGetGamestate()~=3 then return end
if HH.lockHour then HH.emulRpc(94,HH.lockHour)end
if HH.lockWeather then HH.emulRpc(152,HH.lockWeather)end
end
function HH.lockTick()
local now=os.clock()
if now<(HH.lockAt or 0)then return end
HH.lockAt=now+3
pcall(HH.reapplyLock)
end
function HH.setTime(arg,quiet)
local h=tonumber(tostring(arg or''):match('%d+'))
if h and h>=0 and h<=23 then
HH.emulRpc(94,h)
ini.cmds.hour,HH.lockHour=h,h
ini.cmds.lockH=h
dirty=true
if not quiet then save();msg('Время изменено на: '..h)end
return true
end
msg('Используйте: /'..ini.cmds.stime..' [0 - 23]')
end
function HH.setWeather(arg,quiet)
local w=tonumber(tostring(arg or''):match('%d+'))
if w and w>=0 and w<=45 then
HH.emulRpc(152,w)
ini.cmds.weather,HH.lockWeather=w,w
ini.cmds.lockW=w
dirty=true
if not quiet then save();msg('Погода изменена на: '..w)end
return true
end
msg('Используйте: /'..ini.cmds.sweather..' [0 - 45]')
end
function HH.fogToggle()
local fd=ini.fogdist
fd.active=not fd.active
dirty=true
local value=math.floor(tonumber(fd.active and fd.first or fd.second)or 0)
local cmd='/fogdist '..tostring(value)
if sampProcessChatInput then sampProcessChatInput(cmd)else sampSendChat(cmd)end
end
function HH.doLimit()
if HH.limitBusy then return end
HH.limitBusy=true
lua_thread.create(function()
local l=ini.limit
pcall(function()
sampSendChat('/limit '..l.first)
wait(100)
sampSendChat('/limit '..l.second)
end)
HH.limitBusy=false
end)
end
function HH.ejLoad()
HH.ejList={}
for nick in tostring(ini.eject.ignorelist):gmatch('[^,]+')do table.insert(HH.ejList,nick)end
end
function HH.ejSave()ini.eject.ignorelist=table.concat(HH.ejList,',');dirty=true end
function HH.ejIgnored(nick)
nick=tostring(nick):lower()
for _,v in ipairs(HH.ejList)do
if v:lower()==nick then return true end
end
return false
end
function HH.ejAdd(nick)
nick=tostring(nick):match('^%s*(.-)%s*$')
if nick==''or nick:find(',')or HH.ejIgnored(nick)then return end
table.insert(HH.ejList,nick)
HH.ejSave()
end
function HH.ejRemove(i)table.remove(HH.ejList,i);HH.ejSave()end
function HH.onPassenger(playerId,data)
if not HH.on('carejector')then return end
local e=ini.eject
if os.clock()-HH.lastEject<e.interval/1000 then return end
local ok,myId=sampGetPlayerIdByCharHandle(PLAYER_PED)
if not ok or playerId==myId then return end
if e.onlyMine then
if not isCharInAnyCar(PLAYER_PED)then return end
local okv,vid=sampGetVehicleIdByCarHandle(storeCarCharIsInNoSave(PLAYER_PED))
if not okv or data==nil or tonumber(data.vehicleId)~=vid then return end
else
local okp,ped=sampGetCharHandleBySampPlayerId(playerId)
if not okp or not doesCharExist(ped)then return end
local mx,my,mz=getCharCoordinates(PLAYER_PED)
local qx,qy,qz=getCharCoordinates(ped)
local dx,dy,dz=qx-mx,qy-my,qz-mz
if dx*dx+dy*dy+dz*dz>e.dist*e.dist then return end
end
if e.useignore and HH.ejIgnored(sampGetPlayerNickname(playerId))then return end
HH.lastEject=os.clock()
sampSendChat('/eject '..playerId)
end
function HH.onDialog(id,style,title,b1,b2,text)
title,text=tostring(title or''),tostring(text or'')
if text:find(HH.s.nowWord,1,true)then
local d,mo,y=text:match(HH.s.datePat)
local h,mi,s=text:match(HH.s.timePat)
if d and h then
local t=os.time{year=tonumber(y),month=tonumber(mo),day=tonumber(d),
hour=tonumber(h),min=tonumber(mi),sec=tonumber(s)}
if t then HH.srvOffset=t-os.time()end
end
end
if HH.train.code and id~=HH.TRAIN_DLG then HH.trainAbort()end
if id~=HH.TRAIN_DLG then
local lt=HH.rlower(title)
if lt:find(HH.s.robot,1,true)or lt:find(HH.s.captcha,1,true)then
local st=os.clock()
if HH.cap.tdAt and st-HH.cap.tdAt<1.5 then st=HH.cap.tdAt end
HH.cap.dlg,HH.cap.start,HH.cap.tdAt=id,st,nil
HH.cap.time=nil
end
end
end
function HH.onDialogResp(id,button,list,input)
input=tostring(input or'')
if id==HH.TRAIN_DLG then
HH.train.btn,HH.train.inp=button,input
return
end
if id==HH.cap.dlg and button==1 then
local now=os.clock()
local dt=now-HH.cap.start
HH.cap.time,HH.cap.at,HH.cap.input=dt,now,input
if HH.on('timer')then HH.showTimer(dt,input)end
end
end
function HH.onMsg(color,text)
text=tostring(text or'')
if HH.on('pluschat')then HH.pcAdd(color,text)end
HH.safe(HH.J.onChat,color,text)
local bought=text:find(HH.s.veh,1,true)
or(color==ini.captcha.buyColor and(text:find(HH.s.biz,1,true)or text:find(HH.s.house,1,true)))
if bought then
local now=os.clock()
local first=now-HH.lastBuy>1.5
HH.lastBuy=now
local t=HH.capTime()
if first then
HH.safe(HH.J.onBuy,text:find(HH.s.veh,1,true)and'car'or text:find(HH.s.biz,1,true)and'biz'or'house')
HH.onPurchase()
HH.lastBuyT=t
HH.cap.time,HH.cap.input=nil,''
else
t=t or HH.lastBuyT
end
if HH.on('jt')and t then return{color,text..string.format(' [%.3f]',t)}end
return
end
if color==-10270721 or color==-1347440641 then
for _,f in ipairs(HH.fails)do
if text:find(f[1],1,true)then
HH.safe(HH.J.onFail,f[3],f[2]and'code'or'taken')
if f[2]then ini.captcha.ncode=ini.captcha.ncode+1;dirty=true;HH.capResolve(false)end
if HH.on('jt')and ini.captcha.jtErrors then
local t=HH.capTime()
if t then return{color,text..string.format(' [%.3f]',t)}end
end
return
end
end
end
if HH.on('carejector')then
local e=ini.eject
if e.suppress and(text:find(HH.s.flood,1,true)or text:find(HH.s.tried,1,true))then return false end
if os.clock()-HH.lastEject<3 and text:find(HH.s.ejected,1,true)then
if e.chatsucc and e.succtext~=''then sampSendChat(e.succtext)end
if e.autooff then HH.featSet('carejector',false)end
end
end
end
HH.shortCmds={
fh={'/findihouse','Вы не ввели ID дома!'},
fbiz={'/findibiz','Вы не ввели ID бизнеса!'},
}
function HH.onCommand(str)
local cmd,args=tostring(str):match('^/(%S+)%s*(.*)')
if not cmd then return end
cmd=cmd:lower()
if HH.on('shortcmds')then
local sc=HH.shortCmds[cmd]
if sc then
local id=args:match('(%d+)')
if id then sampSendChat(sc[1]..' '..id)else msg(sc[2])end
return false
end
end
if HH.FPS and HH.FPS.ok and HH.on('fpsup')and HH.FPS.env.visCommand(cmd,args)then return false end
if HH.on('settime')then
if cmd==ini.cmds.stime:lower()then HH.setTime(args);return false end
if cmd==ini.cmds.sweather:lower()then HH.setWeather(args);return false end
end
end
function HH.capTdMark(textdrawId,data)
if type(data)~='table'then return end
if data.boxColor~=-2139062144 or data.backgroundColor~=-16777216 or data.letterColor~=-6054539 then return end
local n=os.clock()
if not HH.cap.tdAt or n-HH.cap.tdAt>1.5 then HH.cap.tdAt=n end
end
function HH.onTextDraw(textdrawId,data)
if not HH.on('kapcheb')or type(data)~='table'then return end
if data.boxColor~=-2139062144 or data.backgroundColor~=-16777216 or data.letterColor~=-6054539 then return end
local cx,cy=ini.captcha.centerX,ini.captcha.centerY
local ax,ay=data.position.x,data.position.y
local nowc=os.clock()
if not HH.kapShifted or nowc-(HH.kapAt or 0)>1.5 then HH.kapShifted={}end
HH.kapAt=nowc
for id=2000,2400 do
if not HH.ownTd[id]and not HH.kapShifted[id]and sampTextdrawIsExists(id)then
local px,py=sampTextdrawGetPos(id)
if px<450 and py<170 then
HH.kapShifted[id]=true
px=px-ax+cx
py=py-ay+cy
local _,_,color1=sampTextdrawGetLetterSizeAndColor(id)
local box,color2,sizeX,sizeY=sampTextdrawGetBoxEnabledColorAndSize(id)
if tonumber(box)==1 and tonumber(color1)==4292993505 and tonumber(color2)==4279903282 then
sizeX=sizeX-ax+cx+1
sampTextdrawSetBoxColorAndSize(id,box,color2,sizeX,sizeY)
end
sampTextdrawSetPos(id,px,py)
end
end
end
data.position.x,data.position.y=cx,cy
return{textdrawId,data}
end
function HH.onSetTime(h)
if HH.selfSet or not HH.lockHour then return end
if HH.on('settime')and ini.cmds.lock then return false end
end
function HH.onSetWeather(w)
if HH.selfSet or not HH.lockWeather then return end
if HH.on('settime')and ini.cmds.lock then return false end
end
function HH.onInitGame(playerId,hostName,settings,vehicleModels,unknown)
HH.cp.std,HH.cp.race=nil,nil
HH.lockAt=0
if HH.mainHome then HH.mainHome()end
HH.upd.checkAt=os.clock()+10
if HH.netKick then pcall(HH.netKick)end
if not HH.lockActive()or type(settings)~='table'then return end
local changed=false
if HH.lockHour and settings.worldTime~=nil then settings.worldTime=HH.lockHour;changed=true end
if HH.lockWeather and settings.weather~=nil then settings.weather=HH.lockWeather;changed=true end
if changed then return{playerId,hostName,settings,vehicleModels,unknown}end
end
function HH.initRuntime()
HH.ejLoad()
local c=ini.cmds
if c.lockH>=0 and c.lockH<=23 then HH.lockHour=math.floor(c.lockH)end
if c.lockW>=0 and c.lockW<=45 then HH.lockWeather=math.floor(c.lockW)end
if(HH.lockHour or HH.lockWeather)and c.lock then
lua_thread.create(function()
local tries=0
while sampGetGamestate()~=3 and tries<120 do wait(500);tries=tries+1 end
wait(1500)
if not(HH.on('settime')and c.lock)then return end
if HH.lockHour then pcall(HH.setTime,HH.lockHour,true)end
if HH.lockWeather then pcall(HH.setWeather,HH.lockWeather,true)end
end)
end
end
function HH.cleanup()
pcall(HH.trainAbort)
for _,e in pairs(HH.fonts)do
if e.f then pcall(renderReleaseFont,e.f)end
end
HH.fonts={}
pcall(HH.rdOff)
end
HH.rd={init=false,started=false,t0=0,escAt=0,dllAt=0}
HH.ms={cash=0,known=false,injected=false,injecting=false,syncAt=0}
HH.msJs={}
HH.MS_GTA_MONEY,HH.MS_INT32_MAX=0xB7CE50,2147483647
HH.s.famTitle=HH.dec('Аренда семейного авто')
HH.s.propTitle=HH.dec('Разрешение на покупку имущества')
HH.s.propText=HH.dec('Вы успешно приобрели разрешение')
HH.s.propHouse=HH.dec('на покупку дом %(([^%)]+)%)')
HH.s.propBiz=HH.dec('на покупку бизнес %(([^%)]+)%)')
HH.s.cashLabel=HH.dec('Наличные деньги %(SA%$%)%s*:%s*')
HH.s.cashShort=HH.dec('Наличные%s*:%s*([%d%.]+)')
function HH.fmtNum(num,sep)
num=math.floor(tonumber(num)or 0)
sep=tostring(sep or'')
local s=string.format('%.0f',num)
if sep==''then return s end
local neg=s:sub(1,1)=='-'
if neg then s=s:sub(2)end
local rs=sep:reverse()
local out=s:reverse():gsub('(%d%d%d)',function(d)return d..rs end):reverse()
if out:sub(1,#sep)==sep then out=out:sub(#sep+1)end
return(neg and'-'or'')..out
end
function HH.parseK(str)
str=tostring(str or''):gsub('%.','')
return tonumber(str)or 0
end
function HH.msTotal(m,kk,k)
local total=0
if m then total=total+(tonumber(m)or 0)*1000000000 end
if kk then total=total+(tonumber(kk)or 0)*1000000 end
if k then total=total+HH.parseK(k)end
return total
end
function HH.msBuild(m,kk,k,sep,prefix)
return tostring(prefix or'')..HH.fmtNum(HH.msTotal(m,kk,k),sep or'')
end
function HH.msConvert(text,sep,prefix)
if type(text)~='string'or text==''then return text end
if not(text:find(':K',1,true)or text:find(':M:',1,true))then return text end
sep,prefix=sep or'.',tostring(prefix or'')
text=text:gsub(':M:%s*(%d+)%s*:KK:%s*(%d+)%s*:K:%s*([%d%.]+)',
function(m,kk,k)return HH.msBuild(m,kk,k,sep,prefix)end)
text=text:gsub(':M:%s*(%d+)%s*:KK:%s*(%d+)',
function(m,kk)return HH.msBuild(m,kk,nil,sep,prefix)end)
text=text:gsub(':M:%s*(%d+)%s*:K:%s*([%d%.]+)',
function(m,k)return HH.msBuild(m,nil,k,sep,prefix)end)
text=text:gsub(':KK:%s*(%d+)%s*:K:%s*([%d%.]+)',
function(kk,k)return HH.msBuild(nil,kk,k,sep,prefix)end)
text=text:gsub(':M:%s*(%d+)',function(m)return HH.msBuild(m,nil,nil,sep,prefix)end)
text=text:gsub(':KK:%s*(%d+)',function(kk)return HH.msBuild(nil,kk,nil,sep,prefix)end)
text=text:gsub(':K:%s*([%d%.]+)',function(k)return HH.msBuild(nil,nil,k,sep,prefix)end)
return text
end
function HH.msDecSep(v)
v=tostring(v==nil and''or v)
if v=='{space}'then return' 'end
if v=='{none}'then return''end
return v
end
function HH.msEncSep(v)
v=tostring(v or'')
if v==' 'then return'{space}'end
if v==''then return'{none}'end
return v
end
function HH.msSep(name)return HH.msDecSep(ini.moneysep['sep_'..name])end
function HH.msPfx(name)return HH.msDecSep(ini.moneysep['pfx_'..name])end
HH.s.cashWord=HH.dec('Наличные')
function HH.msExtractCash(text)
if type(text)~='string'or text==''then return nil end
if not text:find(HH.s.cashWord,1,true)then return nil end
local L=HH.s.cashLabel
local m,kk,k=text:match(L..':M:%s*(%d+)%s*:KK:%s*(%d+)%s*:K:%s*([%d%.]+)')
if m then return HH.msTotal(m,kk,k)end
m,kk=text:match(L..':M:%s*(%d+)%s*:KK:%s*(%d+)')
if m then return HH.msTotal(m,kk,nil)end
m,k=text:match(L..':M:%s*(%d+)%s*:K:%s*([%d%.]+)')
if m then return HH.msTotal(m,nil,k)end
kk,k=text:match(L..':KK:%s*(%d+)%s*:K:%s*([%d%.]+)')
if kk then return HH.msTotal(nil,kk,k)end
kk=text:match(L..':KK:%s*(%d+)')
if kk then return HH.msTotal(nil,kk,nil)end
k=text:match(L..':K:%s*([%d%.]+)')
if k then return HH.msTotal(nil,nil,k)end
m=text:match(L..':M:%s*(%d+)')
if m then return HH.msTotal(m,nil,nil)end
local cash=text:match(L..'([%d%.]+)')
if cash then return HH.parseK(cash)end
cash=text:match(HH.s.cashShort)
if cash then return HH.parseK(cash)end
return nil
end
function HH.msSet(num)
num=tonumber(num)or 0
if num<0 then num=0 end
HH.ms.cash,HH.ms.known=math.floor(num),true
end
function HH.msSyncGta()
if not ini.moneysep.gtasync or not HH.ms.known then return end
local v=math.max(0,math.min(HH.MS_INT32_MAX,HH.ms.cash))
HH.memory.setint32(HH.MS_GTA_MONEY,v,true)
end
function HH.msUpdate(text)
local cash=HH.msExtractCash(text)
if cash then HH.msSet(cash);HH.msSyncGta()end
end
function HH.msFromDisplay(text)
if type(text)~='string'or not text:find('event.player.updateMoney',1,true)then return false end
local body=text:match('`(.*)`')
if not body or body==''then return false end
if HH.msJson==nil then
local ok,mod=pcall(require,'dkjson')
HH.msJson=(ok and type(mod)=='table')and mod or false
end
local money
if HH.msJson then
local ok,dec=pcall(HH.msJson.decode,body)
if ok and type(dec)=='table'then money=tonumber(dec[1])end
end
if not money then money=tonumber(body:match('^%s*%[%s*(%-?[%d%.]+)'))end
if not money then return false end
HH.msSet(money);HH.msSyncGta()
return true
end
function HH.msReadPacket(bs)
raknetBitStreamIgnoreBits(bs,8)
if raknetBitStreamReadInt8(bs)~=17 then return end
raknetBitStreamReadInt32(bs)
local len=raknetBitStreamReadInt16(bs)
if len<0 then len=len+0x10000 end
local enc=raknetBitStreamReadInt8(bs)
if len<=0 then return end
local text
if enc==0 then text=raknetBitStreamReadString(bs,len)
else text=raknetBitStreamDecodeString(bs,len+1)end
HH.msFromDisplay(text)
end
function HH.onRecvPacket(id,bs)
if id~=220 or not HH.on('newmoneyseparator')then return end
local start=raknetBitStreamGetReadOffset(bs)
pcall(HH.msReadPacket,bs)
raknetBitStreamSetReadOffset(bs,start)
end
function HH.msOn(flag)
return HH.on('newmoneyseparator')and ini.moneysep[flag]
end
function HH.msMsg(color,text)
if not HH.msOn('chat')then return end
HH.msUpdate(text)
return{color,HH.msConvert(text,HH.msSep('chat'),HH.msPfx('chat'))}
end
function HH.msTextDraw(id,data)
if not HH.msOn('textdraws')or type(data)~='table'or not data.text then return end
HH.msUpdate(data.text)
data.text=HH.msConvert(data.text,HH.msSep('textdraws'),HH.msPfx('textdraws'))
return{id,data}
end
function HH.msTdString(id,text)
if not HH.msOn('textdraws')then return end
HH.msUpdate(text)
return{id,HH.msConvert(text,HH.msSep('textdraws'),HH.msPfx('textdraws'))}
end
function HH.ms3d(id,color,position,distance,testLOS,attPlayer,attVeh,text)
if not HH.msOn('texts3d')or type(text)~='string'or text==''then return end
HH.msUpdate(text)
text=HH.msConvert(text,HH.msSep('texts3d'),HH.msPfx('texts3d'))
return{id,color,position,distance,testLOS,attPlayer,attVeh,text}
end
function HH.msObjMat(id,data,full)
if not HH.on('newmoneyseparator')or type(data)~='table'or type(data.text)~='string'or data.text==''then return end
HH.msUpdate(data.text)
local sep,pfx=HH.msSep('object_material'),HH.msPfx('textdraws')
if full and data.text:find('\n',1,true)then
data.text=data.text:gsub('\nKK%s+(%d+)',function(kk)return'\n'..HH.msBuild(nil,kk,nil,sep,pfx)end)
data.text=data.text:gsub('\nM%s+(%d+)',function(m)return'\n'..HH.msBuild(m,nil,nil,sep,pfx)end)
data.text=data.text:gsub('\nK%s+([%d%.]+)',function(k)return'\n'..HH.msBuild(nil,nil,k,sep,pfx)end)
end
data.text=HH.msConvert(data.text,sep,pfx)
return{id,data}
end
function HH.evalcef(js)
if type(js)~='string'or js==''or#js>65535 then return false end
local bs=raknetNewBitStream()
local ok=pcall(function()
raknetBitStreamWriteInt8(bs,17)
raknetBitStreamWriteInt32(bs,0)
raknetBitStreamWriteInt16(bs,#js)
raknetBitStreamWriteInt8(bs,0)
raknetBitStreamWriteString(bs,js)
raknetEmulPacketReceiveBitStream(220,bs)
end)
raknetDeleteBitStream(bs)
return ok
end
function HH.msEval(js)
return HH.evalcef(js)
end
function HH.msJsLib(name)
return HH.dec[==[
var CUSTOM_SEPARATOR =]==]..string.format('%q',HH.msSep(name))..HH.dec[==[;
var PREFIX_SYMBOL =]==]..string.format('%q',HH.msPfx(name))..HH.dec[==[;
var nativeInputValueSetter = Object.getOwnPropertyDescriptor(
window.HTMLInputElement.prototype, 'value'
).set;
function parseDigits(value) {
value = String(value || '');
value = value.replace(/[^\d]/g, '');
if (!value) return 0;
return parseInt(value, 10) || 0;
}
function formatCustom(value) {
value = Math.floor(Number(value) || 0);
return String(value).replace(/\B(?=(\d{3})+(?!\d))/g, CUSTOM_SEPARATOR);
}
function formatKFieldValue(value) {
value = Math.floor(Number(value) || 0);
if (value <= 0) return '';
if (value < 1000) {
return '0.' + String(value).padStart(3, '0');
}
return String(value).replace(/\B(?=(\d{3})+(?!\d))/g, '.');
}
function splitMoney(total) {
total = Math.floor(Number(total) || 0);
if (total < 0) total = 0;
var b = Math.floor(total / 1000000000);
total = total % 1000000000;
var m = Math.floor(total / 1000000);
total = total % 1000000;
var k = total;
return { b: b, m: m, k: k };
}
function setInputValue(input, value) {
nativeInputValueSetter.call(input, value);
input.dispatchEvent(new Event('input', { bubbles: true }));
input.dispatchEvent(new Event('change', { bubbles: true }));
}
function hideOriginalMoneyBoxes(inputs) {
for (var i = 0; i < inputs.length; i++) {
var box = getMoneyBox(inputs[i]);
if (box) box.style.display = 'none';
}
}
function showOriginalMoneyBoxes(inputs) {
for (var i = 0; i < inputs.length; i++) {
var box = getMoneyBox(inputs[i]);
if (box) box.style.display = '';
}
}
function collectCurrentValue(inputs) {
var b = 0, m = 0, k = 0;
for (var i = 0; i < inputs.length; i++) {
var input = inputs[i];
var icon = input.parentElement ? input.parentElement.querySelector('img[alt]') : null;
var alt = icon ? String(icon.getAttribute('alt') || '') : '';
var val = parseDigits(input.value);
if (alt === 'billion-icon') b = val;
else if (alt === 'million-icon') m = val;
else if (alt === 'thousand-icon') k = val;
}
return b * 1000000000 + m * 1000000 + k;
}
function syncToOriginalInputs(total, inputs) {
var parts = splitMoney(total);
for (var i = 0; i < inputs.length; i++) {
var input = inputs[i];
var icon = input.parentElement ? input.parentElement.querySelector('img[alt]') : null;
var alt = icon ? String(icon.getAttribute('alt') || '') : '';
if (alt === 'billion-icon') {
setInputValue(input, parts.b > 0 ? String(parts.b) : '');
} else if (alt === 'million-icon') {
setInputValue(input, parts.m > 0 ? String(parts.m) : '');
} else if (alt === 'thousand-icon') {
setInputValue(input, formatKFieldValue(parts.k));
}
}
}
]==]
end
HH.msJs.trade=function()
return HH.dec[==[
(function () {
if (window.__trade_money_merger_installed__) return;
window.__trade_money_merger_installed__ = true;
]==]..HH.msJsLib('cef_trade')..HH.dec[==[
function getSelectedCurrency(wrapper) {
if (!wrapper) return '';
var title = wrapper.querySelector('.trade-select__title');
if (!title) return '';
return String(title.textContent || '').trim().toLowerCase();
}
function isMoneySelected(wrapper) {
return getSelectedCurrency(wrapper) === 'деньги';
}
function findMoneyInputs(wrapper) {
if (!wrapper) return [];
return Array.prototype.slice.call(wrapper.querySelectorAll('.trade-input__field'));
}
function hasMoneyTriplet(inputs) {
var hasB = false, hasM = false, hasK = false;
for (var i = 0; i < inputs.length; i++) {
var icon = inputs[i].parentElement ? inputs[i].parentElement.querySelector('img[alt]') : null;
var alt = icon ? String(icon.getAttribute('alt') || '') : '';
if (alt === 'billion-icon') hasB = true;
if (alt === 'million-icon') hasM = true;
if (alt === 'thousand-icon') hasK = true;
}
return hasB && hasM && hasK;
}
function getMoneyBox(input) {
if (!input || !input.closest) return input ? input.parentElement : null;
return (
input.closest('.trade-input') ||
input.closest('.trade-input__wrapper') ||
input.closest('.trade-input-container') ||
input.parentElement
);
}
function updateMergedCurrency(wrapper, root) {
if (!wrapper || !root) return;
var selectTitle = wrapper.querySelector('.trade-select__title');
var selectIcon = wrapper.querySelector('.trade-select__icon');
var titleEl = root.querySelector('.trade__give-money-value-currency');
var iconEl = root.querySelector('.trade__receive-money-icon');
if (selectTitle && titleEl) {
titleEl.textContent = selectTitle.textContent || 'деньги';
}
if (selectIcon && iconEl) {
iconEl.src = selectIcon.src;
iconEl.alt = selectIcon.alt || 'деньги';
}
}
function makeGiveField(wrapper, inputs) {
var field = document.createElement('div');
field.className = 'trade__give-money-field trade__give-money-field--merged-give';
field.style.width = '100%';
field.style.display = 'flex';
field.style.alignItems = 'center';
field.style.justifyContent = 'space-between';
field.style.gap = '10px';
var valueInput = document.createElement('input');
valueInput.className = 'trade__give-money-value';
valueInput.placeholder = 'Введите сумму';
valueInput.autocomplete = 'off';
valueInput.style.flex = '1 1 auto';
valueInput.style.minWidth = '0';
valueInput.style.background = 'transparent';
valueInput.style.border = 'none';
valueInput.style.outline = 'none';
var euroFieldRef = document.querySelector('.trade__give-money-field .trade__give-money-value');
if (euroFieldRef) {
var ecs = getComputedStyle(euroFieldRef);
valueInput.style.fontFamily = ecs.fontFamily;
valueInput.style.fontSize = ecs.fontSize;
valueInput.style.fontWeight = ecs.fontWeight;
valueInput.style.lineHeight = ecs.lineHeight;
valueInput.style.color = ecs.color;
valueInput.style.padding = ecs.padding;
valueInput.style.margin = ecs.margin;
valueInput.style.textAlign = ecs.textAlign;
}
var right = document.createElement('div');
right.className = 'trade__receive-money-icon-wrapper';
right.style.display = 'flex';
right.style.alignItems = 'center';
right.style.gap = '6px';
right.style.flexShrink = '0';
var title = document.createElement('span');
title.className = 'trade__give-money-value trade__give-money-value-currency';
title.textContent = 'деньги';
var titleRef = wrapper.querySelector('.trade-select__title');
if (titleRef) {
var tcs = getComputedStyle(titleRef);
title.style.fontFamily = tcs.fontFamily;
title.style.fontSize = tcs.fontSize;
title.style.fontWeight = tcs.fontWeight;
title.style.lineHeight = tcs.lineHeight;
title.style.color = tcs.color;
}
var img = document.createElement('img');
img.className = 'trade__receive-money-icon';
var srcRef = wrapper.querySelector('.trade-select__icon');
if (srcRef) {
img.src = srcRef.src;
img.alt = srcRef.alt || 'деньги';
var ics = getComputedStyle(srcRef);
img.style.width = ics.width;
img.style.height = ics.height;
img.style.minWidth = ics.width;
}
right.appendChild(title);
right.appendChild(img);
field.appendChild(valueInput);
field.appendChild(right);
var updating = false;
valueInput.addEventListener('input', function () {
if (updating) return;
updating = true;
var total = parseDigits(valueInput.value);
valueInput.value = total > 0 ? formatCustom(total) : '';
syncToOriginalInputs(total, inputs);
updating = false;
});
valueInput.addEventListener('keydown', function (e) {
var allowed =
e.key === 'Backspace' ||
e.key === 'Delete' ||
e.key === 'Tab' ||
e.key === 'Enter' ||
e.key === 'ArrowLeft' ||
e.key === 'ArrowRight' ||
e.key === 'Home' ||
e.key === 'End';
if (allowed) return;
if (/^\d$/.test(e.key)) return;
e.preventDefault();
});
var current = collectCurrentValue(inputs);
if (current > 0) {
valueInput.value = formatCustom(current);
}
updateMergedCurrency(wrapper, field);
return field;
}
function makeReceiveField(wrapper, inputs) {
var field = document.createElement('div');
field.className = 'trade__give-money-field b trade__give-money-field--merged-receive';
field.style.width = '100%';
field.style.display = 'flex';
field.style.alignItems = 'center';
field.style.justifyContent = 'space-between';
field.style.gap = '10px';
var valueInput = document.createElement('input');
valueInput.className = 'trade__give-money-value';
valueInput.readOnly = true;
valueInput.tabIndex = -1;
valueInput.style.flex = '1 1 auto';
valueInput.style.minWidth = '0';
valueInput.style.background = 'transparent';
valueInput.style.border = 'none';
valueInput.style.outline = 'none';
var euroFieldRef = document.querySelector('.trade__give-money-field .trade__give-money-value');
if (euroFieldRef) {
var ecs = getComputedStyle(euroFieldRef);
valueInput.style.fontFamily = ecs.fontFamily;
valueInput.style.fontSize = ecs.fontSize;
valueInput.style.fontWeight = ecs.fontWeight;
valueInput.style.lineHeight = ecs.lineHeight;
valueInput.style.color = ecs.color;
valueInput.style.padding = ecs.padding;
valueInput.style.margin = ecs.margin;
valueInput.style.textAlign = ecs.textAlign;
}
var right = document.createElement('div');
right.className = 'trade__receive-money-icon-wrapper';
right.style.display = 'flex';
right.style.alignItems = 'center';
right.style.gap = '6px';
right.style.flexShrink = '0';
var title = document.createElement('span');
title.className = 'trade__give-money-value trade__give-money-value-currency';
title.textContent = 'деньги';
var titleRef = wrapper.querySelector('.trade-select__title');
if (titleRef) {
var tcs = getComputedStyle(titleRef);
title.style.fontFamily = tcs.fontFamily;
title.style.fontSize = tcs.fontSize;
title.style.fontWeight = tcs.fontWeight;
title.style.lineHeight = tcs.lineHeight;
title.style.color = tcs.color;
}
var img = document.createElement('img');
img.className = 'trade__receive-money-icon';
var srcRef = wrapper.querySelector('.trade-select__icon');
if (srcRef) {
img.src = srcRef.src;
img.alt = srcRef.alt || 'деньги';
var ics = getComputedStyle(srcRef);
img.style.width = ics.width;
img.style.height = ics.height;
img.style.minWidth = ics.width;
}
right.appendChild(title);
right.appendChild(img);
field.appendChild(valueInput);
field.appendChild(right);
function update() {
var total = collectCurrentValue(inputs);
valueInput.value = PREFIX_SYMBOL + formatCustom(total);
updateMergedCurrency(wrapper, field);
}
update();
return field;
}
function cleanupGiveWrapper(wrapper, inputs) {
var mergedList = wrapper.querySelectorAll('.trade__give-money-field--merged-give');
for (var i = 0; i < mergedList.length; i++) {
mergedList[i].remove();
}
showOriginalMoneyBoxes(inputs);
}
function cleanupReceiveWrapper(wrapper, inputs) {
var mergedList = wrapper.querySelectorAll('.trade__give-money-field--merged-receive');
for (var i = 0; i < mergedList.length; i++) {
mergedList[i].remove();
}
showOriginalMoneyBoxes(inputs);
}
function processGiveWrapper(wrapper) {
if (!wrapper) return;
var inputs = findMoneyInputs(wrapper);
if (!inputs || inputs.length !== 3) {
cleanupGiveWrapper(wrapper, []);
return;
}
if (!hasMoneyTriplet(inputs)) {
cleanupGiveWrapper(wrapper, inputs);
return;
}
if (!isMoneySelected(wrapper)) {
cleanupGiveWrapper(wrapper, inputs);
return;
}
var merged = wrapper.querySelector('.trade__give-money-field--merged-give');
var mergedList = wrapper.querySelectorAll('.trade__give-money-field--merged-give');
if (mergedList.length > 1) {
for (var x = 1; x < mergedList.length; x++) {
mergedList[x].remove();
}
merged = mergedList[0];
}
if (!merged) {
var unified = makeGiveField(wrapper, inputs);
var selectBlock = wrapper.querySelector('.trade-select');
if (selectBlock && selectBlock.parentNode === wrapper) {
wrapper.insertBefore(unified, selectBlock);
} else {
wrapper.appendChild(unified);
}
merged = unified;
}
hideOriginalMoneyBoxes(inputs);
updateMergedCurrency(wrapper, merged);
var valueInput = merged.querySelector('input.trade__give-money-value');
if (valueInput && document.activeElement !== valueInput) {
var current = collectCurrentValue(inputs);
var nextValue = current > 0 ? formatCustom(current) : '';
if (valueInput.value !== nextValue) {
valueInput.value = nextValue;
}
}
}
function processReceiveWrapper(wrapper) {
if (!wrapper) return;
var inputs = findMoneyInputs(wrapper);
if (!inputs || inputs.length !== 3) {
cleanupReceiveWrapper(wrapper, []);
return;
}
if (!hasMoneyTriplet(inputs)) {
cleanupReceiveWrapper(wrapper, inputs);
return;
}
if (!isMoneySelected(wrapper)) {
cleanupReceiveWrapper(wrapper, inputs);
return;
}
var merged = wrapper.querySelector('.trade__give-money-field--merged-receive');
if (!merged) {
var unified = makeReceiveField(wrapper, inputs);
var selectBlock = wrapper.querySelector('.trade-select');
if (selectBlock && selectBlock.parentNode === wrapper) {
wrapper.insertBefore(unified, selectBlock);
} else {
wrapper.appendChild(unified);
}
merged = unified;
}
hideOriginalMoneyBoxes(inputs);
updateMergedCurrency(wrapper, merged);
var valueInput = merged.querySelector('input.trade__give-money-value');
if (valueInput) {
var total = collectCurrentValue(inputs);
var nextValue = PREFIX_SYMBOL + formatCustom(total);
if (valueInput.value !== nextValue) {
valueInput.value = nextValue;
}
}
}
function scan() {
var giveWrappers = document.querySelectorAll('.trade__give-money-field-wrapper');
for (var i = 0; i < giveWrappers.length; i++) {
processGiveWrapper(giveWrappers[i]);
}
var receiveWrappers = document.querySelectorAll('.trade__receive-money-field-wrapper');
for (var j = 0; j < receiveWrappers.length; j++) {
processReceiveWrapper(receiveWrappers[j]);
}
}
var observer = new MutationObserver(function () {
scan();
});
observer.observe(document.documentElement, {
childList: true,
subtree: true,
characterData: true
});
})();
]==]
end
HH.msJs.inputs=function()
return HH.dec[==[
(function () {
if (window.__money_input_merger_installed__) return;
window.__money_input_merger_installed__ = true;
]==]..HH.msJsLib('cef_inputs')..HH.dec[==[
function getMoneyBox(input) {
if (!input || !input.closest) return input ? input.parentElement : null;
return (
input.closest('.money-input') ||
input.closest('.dialog-text__input') ||
input.parentElement
);
}
function createUnifiedInput(dialog, form, inputs) {
var outer = document.createElement('div');
outer.className = 'dialog-text__input b money-input--unified';
var dialogInput = document.createElement('div');
dialogInput.className = 'dialog-input';
var field = document.createElement('input');
field.type = 'text';
field.className = 'dialog-input__field';
field.spellcheck = false;
field.placeholder = 'Введите сумму';
field.autocomplete = 'off';
var suffix = document.createElement('div');
suffix.className = 'dialog-input__keyboard-language';
suffix.textContent = PREFIX_SYMBOL;
dialogInput.appendChild(field);
dialogInput.appendChild(suffix);
outer.appendChild(dialogInput);
var refOuter = dialog.querySelector('.dialog-text__input');
if (refOuter) {
var outerCs = getComputedStyle(refOuter);
outer.style.width = outerCs.width;
outer.style.margin = outerCs.margin;
outer.style.flex = outerCs.flex;
} else {
outer.style.width = '100%';
}
var refDialogInput = dialog.querySelector('.dialog-input');
if (refDialogInput) {
var wrapCs = getComputedStyle(refDialogInput);
dialogInput.style.height = wrapCs.height;
dialogInput.style.minHeight = wrapCs.minHeight;
dialogInput.style.padding = wrapCs.padding;
dialogInput.style.border = wrapCs.border;
dialogInput.style.borderRadius = wrapCs.borderRadius;
dialogInput.style.background = wrapCs.background;
dialogInput.style.boxShadow = wrapCs.boxShadow;
dialogInput.style.display = wrapCs.display;
dialogInput.style.alignItems = wrapCs.alignItems;
} else {
dialogInput.style.display = 'flex';
dialogInput.style.alignItems = 'center';
}
var refField = dialog.querySelector('.dialog-input__field');
if (refField) {
var fieldCs = getComputedStyle(refField);
field.style.height = fieldCs.height;
field.style.padding = fieldCs.padding;
field.style.margin = fieldCs.margin;
field.style.border = fieldCs.border;
field.style.outline = 'none';
field.style.background = fieldCs.background;
field.style.color = fieldCs.color;
field.style.fontFamily = fieldCs.fontFamily;
field.style.fontSize = fieldCs.fontSize;
field.style.fontWeight = fieldCs.fontWeight;
field.style.lineHeight = fieldCs.lineHeight;
field.style.textAlign = fieldCs.textAlign;
field.style.flex = fieldCs.flex || '1 1 auto';
field.style.minWidth = '0';
} else {
field.style.flex = '1 1 auto';
field.style.minWidth = '0';
field.style.background = 'transparent';
field.style.border = 'none';
field.style.outline = 'none';
}
var refSuffix = dialog.querySelector('.dialog-input__keyboard-language');
if (refSuffix) {
var suffixCs = getComputedStyle(refSuffix);
suffix.style.minWidth = suffixCs.minWidth;
suffix.style.width = suffixCs.width;
suffix.style.height = suffixCs.height;
suffix.style.display = suffixCs.display;
suffix.style.alignItems = suffixCs.alignItems;
suffix.style.justifyContent = suffixCs.justifyContent;
suffix.style.padding = suffixCs.padding;
suffix.style.margin = suffixCs.margin;
suffix.style.borderRadius = suffixCs.borderRadius;
suffix.style.background = suffixCs.background;
suffix.style.color = suffixCs.color;
suffix.style.fontFamily = suffixCs.fontFamily;
suffix.style.fontSize = suffixCs.fontSize;
suffix.style.fontWeight = suffixCs.fontWeight;
suffix.style.lineHeight = suffixCs.lineHeight;
}
var updating = false;
field.addEventListener('input', function () {
if (updating) return;
updating = true;
var total = parseDigits(field.value);
var start = field.selectionStart || 0;
var oldLen = field.value.length;
field.value = total > 0 ? formatCustom(total) : '';
syncToOriginalInputs(total, inputs);
var newLen = field.value.length;
var nextPos = start + (newLen - oldLen);
try {
field.setSelectionRange(nextPos, nextPos);
} catch (e) {}
updating = false;
});
field.addEventListener('keydown', function (e) {
var allowed =
e.key === 'Backspace' ||
e.key === 'Delete' ||
e.key === 'Tab' ||
e.key === 'Enter' ||
e.key === 'ArrowLeft' ||
e.key === 'ArrowRight' ||
e.key === 'Home' ||
e.key === 'End';
if (allowed) return;
if (/^\d$/.test(e.key)) return;
e.preventDefault();
});
var current = collectCurrentValue(inputs);
if (current > 0) {
field.value = formatCustom(current);
}
return outer;
}
function cleanupMoneyDialog(dialog, inputs) {
var mergedList = dialog.querySelectorAll('.money-input--unified');
for (var i = 0; i < mergedList.length; i++) {
mergedList[i].remove();
}
if (inputs && inputs.length) {
showOriginalMoneyBoxes(inputs);
}
delete dialog.dataset.moneyMerged;
}
function processMoneyDialog(dialog) {
if (!dialog) return;
var form = dialog.querySelector('.dialog-money__form');
if (!form) {
cleanupMoneyDialog(dialog);
return;
}
var inputs = form.querySelectorAll('.money-input__field');
if (!inputs || inputs.length !== 3) {
cleanupMoneyDialog(dialog, inputs);
return;
}
var merged = dialog.querySelector('.money-input--unified');
if (!merged) {
merged = createUnifiedInput(dialog, form, inputs);
form.appendChild(merged);
}
hideOriginalMoneyBoxes(inputs);
var field = merged.querySelector('.dialog-input__field');
if (field && document.activeElement !== field) {
var current = collectCurrentValue(inputs);
var nextValue = current > 0 ? formatCustom(current) : '';
if (field.value !== nextValue) {
field.value = nextValue;
}
}
dialog.dataset.moneyMerged = '1';
}
function scan() {
var dialogs = document.querySelectorAll('.dialog');
for (var i = 0; i < dialogs.length; i++) {
processMoneyDialog(dialogs[i]);
}
}
var observer = new MutationObserver(function () {
scan();
});
observer.observe(document.documentElement, {
childList: true,
subtree: true
});
})();
]==]
end
HH.msJs.global=function()
return HH.dec[==[
(function () {
if (window.__structured_money_formatter_observer) {
try { window.__structured_money_formatter_observer.disconnect(); } catch (e) {}
window.__structured_money_formatter_observer = null;
}
if (window.__structured_money_formatter_interval) {
try { clearInterval(window.__structured_money_formatter_interval); } catch (e) {}
window.__structured_money_formatter_interval = null;
}
const PREFIX_SYMBOL =]==]..string.format('%q',HH.msPfx('cef_global'))..HH.dec[==[;
const CUSTOM_SEPARATOR =]==]..string.format('%q',HH.msSep('cef_global'))..HH.dec[==[;
const ICON_B = '\uF267';
const ICON_M = '\uF266';
const ICON_K = '\uF265';
function formatCustom(n) {
n = Math.floor(Number(n) || 0);
return String(n).replace(/\B(?=(\d{3})+(?!\d))/g, CUSTOM_SEPARATOR);
}
function parseNumber(str) {
return parseInt(String(str || '').replace(/[^\d]/g, ''), 10) || 0;
}
function replaceMoneyTagsInText(text) {
if (!text) return text;
text = text.replace(
/:M:\s*(\d+)\s*:KK:\s*(\d+)\s*:K:\s*([\d.]+)/g,
function (_, m, kk, k) {
var total = parseNumber(m) * 1000000000 + parseNumber(kk) * 1000000 + parseNumber(k);
return PREFIX_SYMBOL + formatCustom(total);
}
);
text = text.replace(
/:M:\s*(\d+)\s*:KK:\s*(\d+)/g,
function (_, m, kk) {
var total = parseNumber(m) * 1000000000 + parseNumber(kk) * 1000000;
return PREFIX_SYMBOL + formatCustom(total);
}
);
text = text.replace(
/:M:\s*(\d+)\s*:K:\s*([\d.]+)/g,
function (_, m, k) {
var total = parseNumber(m) * 1000000000 + parseNumber(k);
return PREFIX_SYMBOL + formatCustom(total);
}
);
text = text.replace(
/:KK:\s*(\d+)\s*:K:\s*([\d.]+)/g,
function (_, kk, k) {
var total = parseNumber(kk) * 1000000 + parseNumber(k);
return PREFIX_SYMBOL + formatCustom(total);
}
);
text = text.replace(/:M:\s*(\d+)/g, function (_, m) {
return PREFIX_SYMBOL + formatCustom(parseNumber(m) * 1000000000);
});
text = text.replace(/:KK:\s*(\d+)/g, function (_, kk) {
return PREFIX_SYMBOL + formatCustom(parseNumber(kk) * 1000000);
});
text = text.replace(/:K:\s*([\d.]+)/g, function (_, k) {
return PREFIX_SYMBOL + formatCustom(parseNumber(k));
});
return text;
}
function isClientIconSpan(el) {
if (!el || el.nodeType !== 1 || el.tagName !== 'SPAN') return false;
if (!getIconMultiplier(el.textContent)) return false;
const ff = String((el.style && el.style.fontFamily) || window.getComputedStyle(el).fontFamily || '').toLowerCase();
return ff.indexOf('client-icons') !== -1;
}
function getIconMultiplier(iconText) {
iconText = String(iconText || '').trim();
if (iconText === ICON_B) return 1000000000;
if (iconText === ICON_M) return 1000000;
if (iconText === ICON_K) return 1;
return 0;
}
function getTextNumberPrefix(str) {
const m = String(str || '').match(/^(\s*[\d.]+)/);
return m ? m[1] : null;
}
function processTextNode(node) {
if (!node || node.nodeType !== 3) return;
if (!node.nodeValue) return;
if (
node.nodeValue.indexOf(':M:') === -1 &&
node.nodeValue.indexOf(':KK:') === -1 &&
node.nodeValue.indexOf(':K:') === -1
) {
return;
}
node.nodeValue = replaceMoneyTagsInText(node.nodeValue);
}
function processIconMoneyGroup(root) {
if (!root || root.nodeType !== 1) return;
if (root.closest('.player-money__list')) return;
if (root.closest('.trade__give-money-field-wrapper')) return;
if (root.closest('.trade__receive-money-field-wrapper')) return;
if (root.closest('.dialog-money__form')) return;
if (root.closest('.money-input')) return;
const nodes = Array.from(root.childNodes);
let i = 0;
while (i < nodes.length) {
const iconNode = nodes[i];
if (!isClientIconSpan(iconNode)) {
i++;
continue;
}
let j = i;
let total = 0;
let found = 0;
let parts = [];
while (j < nodes.length) {
const maybeIcon = nodes[j];
const maybeText = nodes[j + 1];
if (!isClientIconSpan(maybeIcon)) break;
if (!maybeText || maybeText.nodeType !== 3) break;
const mult = getIconMultiplier(maybeIcon.textContent);
if (!mult) break;
const raw = getTextNumberPrefix(maybeText.nodeValue);
if (!raw) break;
total += parseNumber(raw) * mult;
found++;
parts.push({ icon: maybeIcon, text: maybeText, raw: raw });
j += 2;
}
if (found > 0) {
const result = document.createTextNode(PREFIX_SYMBOL + formatCustom(total));
root.insertBefore(result, parts[0].icon);
for (let k = 0; k < parts.length; k++) {
const p = parts[k];
p.icon.remove();
p.text.nodeValue = p.text.nodeValue.replace(p.raw, '');
if (!p.text.nodeValue.trim()) {
p.text.remove();
}
}
i = 0;
continue;
}
i++;
}
}
function scanRoot(root) {
if (!root) return;
if (root.nodeType === 3) {
processTextNode(root);
return;
}
if (root.nodeType !== 1) return;
const walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT, null, false);
let node;
while ((node = walker.nextNode())) {
processTextNode(node);
}
const parents = new Set();
if (root.tagName === 'SPAN' && getIconMultiplier(root.textContent) && root.parentElement) {
parents.add(root.parentElement);
}
const spans = root.getElementsByTagName('span');
for (let i = 0; i < spans.length; i++) {
const sp = spans[i];
if (sp.parentElement && getIconMultiplier(sp.textContent)) parents.add(sp.parentElement);
}
parents.forEach(processIconMoneyGroup);
}
let timeout = null;
let pending = [];
const observer = new MutationObserver(function (mutations) {
for (let i = 0; i < mutations.length; i++) pending.push(mutations[i]);
if (timeout) return;
timeout = setTimeout(function () {
const list = pending;
pending = [];
timeout = null;
const parents = new Set();
for (let i = 0; i < list.length; i++) {
const m = list[i];
if (m.type === 'childList') {
for (let j = 0; j < m.addedNodes.length; j++) {
scanRoot(m.addedNodes[j]);
}
}
if (m.type === 'characterData' && m.target) {
processTextNode(m.target);
if (m.target.parentElement) parents.add(m.target.parentElement);
}
}
parents.forEach(processIconMoneyGroup);
}, 60);
});
window.__structured_money_formatter_observer = observer;
if (document.body) {
observer.observe(document.body, {
childList: true,
subtree: true,
characterData: true
});
scanRoot(document.body);
}
window.__structured_money_formatter_interval = setInterval(function () {
if (!document.hidden && document.body) {
scanRoot(document.body);
}
}, 10000);
})();
]==]
end
HH.msJs.hud=function()
return HH.dec[==[
(function () {
if (window.__money_separator_interval__) {
try { clearInterval(window.__money_separator_interval__); } catch (e) {}
window.__money_separator_interval__ = null;
}
var oldCustom = document.querySelector('.money-separator-custom-total');
if (oldCustom) {
oldCustom.remove();
}
window.__money_separator_installed__ = true;
function parsePart(text) {
if (!text) return 0;
return parseInt(String(text).replace(/\./g, '').replace(/[^\d]/g, ''), 10) || 0;
}
var CUSTOM_SEPARATOR =]==]..string.format('%q',HH.msSep('cef_hud'))..HH.dec[==[;
var PREFIX_SYMBOL =]==]..string.format('%q',HH.msPfx('cef_hud'))..HH.dec[==[;
function formatCustom(num) {
num = Math.floor(Number(num) || 0);
return String(num).replace(/\B(?=(\d{3})+(?!\d))/g, CUSTOM_SEPARATOR);
}
function findMoneyItem(alt) {
var img = document.querySelector('img[alt="' + alt + '"]');
if (!img) return null;
var item = img.closest('.player-money__item');
if (!item) return null;
var value = item.querySelector('.player-money__item-value');
if (!value) return null;
return {
img: img,
item: item,
value: value
};
}
function getMoneyRoot() {
var thousand = findMoneyItem('thousand-icon');
if (!thousand) return null;
var list = thousand.item.closest('.player-money__list');
if (!list) return null;
var wrap = list.parentElement;
if (!wrap) return null;
return {
thousand: thousand,
list: list,
wrap: wrap
};
}
function ensureCustomNode(root) {
var custom = root.wrap.querySelector('.money-separator-custom-total');
if (custom) return custom;
custom = document.createElement('div');
custom.className = 'money-separator-custom-total';
custom.style.display = 'flex';
custom.style.alignItems = 'center';
custom.style.gap = PREFIX_SYMBOL !== '' ? '10px' : '0px';
custom.style.width = '100%';
var iconWrap = null;
if (PREFIX_SYMBOL !== '') {
iconWrap = document.createElement('div');
iconWrap.className = 'money-separator-custom-total__icon-wrap';
iconWrap.style.width = '1.3vw';
iconWrap.style.height = '1.3vw';
iconWrap.style.minWidth = '22px';
iconWrap.style.minHeight = '22px';
iconWrap.style.borderRadius = '50%';
iconWrap.style.background = '#72F05A';
iconWrap.style.display = 'flex';
iconWrap.style.alignItems = 'center';
iconWrap.style.justifyContent = 'center';
iconWrap.style.boxShadow = '0 1px 4px rgba(0,0,0,0.35)';
var iconText = document.createElement('span');
iconText.className = 'money-separator-custom-total__icon-text';
iconText.textContent = PREFIX_SYMBOL;
iconText.style.color = '#1B3A1A';
iconText.style.fontWeight = '700';
iconText.style.fontSize = '1vw';
iconText.style.lineHeight = '1';
iconText.style.fontFamily = 'Arial, Helvetica, sans-serif';
iconWrap.appendChild(iconText);
}
var value = document.createElement('p');
value.className = 'money-separator-custom-total__value';
if (root.thousand.value) {
var cs = getComputedStyle(root.thousand.value);
value.style.margin = cs.margin;
value.style.whiteSpace = 'nowrap';
value.style.fontFamily = cs.fontFamily;
value.style.fontSize = cs.fontSize;
value.style.fontWeight = cs.fontWeight;
value.style.lineHeight = cs.lineHeight;
value.style.letterSpacing = cs.letterSpacing;
value.style.color = cs.color;
value.style.textShadow = cs.textShadow;
} else {
value.style.margin = '0';
value.style.whiteSpace = 'nowrap';
}
if (iconWrap) {
custom.appendChild(iconWrap);
}
custom.appendChild(value);
root.wrap.appendChild(custom);
return custom;
}
function updateMoneyHud() {
var billion = findMoneyItem('billion-icon');
var million = findMoneyItem('million-icon');
var thousand = findMoneyItem('thousand-icon');
var root = getMoneyRoot();
if (!thousand || !root) return;
var b = billion ? parsePart(billion.value.textContent) : 0;
var m = million ? parsePart(million.value.textContent) : 0;
var k = parsePart(thousand.value.textContent);
var total = b * 1000000000 + m * 1000000 + k;
var formatted = formatCustom(total);
var custom = ensureCustomNode(root);
var customValue = custom.querySelector('.money-separator-custom-total__value');
if (customValue && customValue.textContent !== formatted) {
customValue.textContent = formatted;
}
root.list.style.display = 'none';
custom.style.display = 'flex';
}
updateMoneyHud();
window.__money_separator_interval__ = setInterval(updateMoneyHud, 1000);
})();
]==]
end
function HH.msInjectAll(silent)
local m,failed=ini.moneysep,false
if m.cefhud and not HH.msEval(HH.msJs.hud())then failed=true end
if m.cefglobal and not HH.msEval(HH.msJs.global())then failed=true end
if m.cefinputs and not HH.msEval(HH.msJs.inputs())then failed=true end
if m.ceftrade and not HH.msEval(HH.msJs.trade())then failed=true end
if not silent then
if failed then msg('NewMoneySeparator: не удалось установить часть CEF-хуков.')end
end
end
function HH.msInjectMulti()
if HH.ms.injecting then return end
HH.ms.injecting=true
lua_thread.create(function()
wait(5000)
if sampGetGamestate()==3 and HH.on('newmoneyseparator')then
HH.safe(HH.msInjectAll,false)
for _,pause in ipairs({2500,5000,7500,10000})do
wait(pause)
if sampGetGamestate()~=3 or not HH.on('newmoneyseparator')then break end
HH.safe(HH.msInjectAll,true)
end
end
HH.ms.injecting=false
end)
end
function HH.msReinject()
msg('NewMoneySeparator: повторная установка CEF-хуков...')
if dirty then save()end
HH.msInjectAll(false)
lua_thread.create(function()
for _=1,5 do
wait(1500)
if sampGetGamestate()~=3 then return end
HH.safe(HH.msInjectAll,true)
end
end)
end
function HH.msReset()
for k,v in pairs(HH.msDef)do ini.moneysep[k]=v end
HH.tb={}
dirty=true
msg('NewMoneySeparator: настройки сброшены.')
end
function HH.tickMoney()
local ms,now=HH.ms,os.clock()
if sampGetGamestate()==3 then
if not ms.injected then ms.injected=true;HH.msInjectMulti()end
else
ms.injected=false
end
if now-ms.syncAt>=1 then ms.syncAt=now;HH.msSyncGta()end
end
HH.rdEscJs=[==[
try {
if (window && window.cef && typeof window.cef.HandleGameMenu === 'function') {
window.cef.HandleGameMenu(false);
}
if (typeof window.executeEvent === 'function') {
window.executeEvent('event.mainMenu.setMainMenuDisabled', `[true]`);
}
} catch (e) {}
]==]
HH.rdTabJs=[==[
try {
function forceDisableCEFTab() {
if (window && window.cef) {
for (let key in window.cef) {
let k = key.toLowerCase();
if ((k.includes('score') || k.includes('tab')) && typeof window.cef[key] === 'function') {
window.cef[key](false);
}
}
}
if (typeof window.executeEvent === 'function') {
window.executeEvent('event.scoreboard.setDisabled', `[true]`);
window.executeEvent('event.scoreboard.setScoreboardDisabled', `[true]`);
}
}
forceDisableCEFTab();
if (!window._oldTabHook) {
window._oldTabHook = true;
const origExec = window.executeEvent;
if (origExec) {
window.executeEvent = function(evt, args) {
let e = evt.toLowerCase();
if (e.includes('score') || e.includes('tab')) {
if (e.includes('show') || e.includes('toggle') || e.includes('enable')) {
return;
}
}
return origExec(evt, args);
};
}
setInterval(forceDisableCEFTab, 2000);
}
} catch (e) {}
]==]
function HH.rdEscFix()HH.evalcef('(() => {'..HH.rdEscJs..'})()')end
function HH.rdTabFix()HH.evalcef('(() => {'..HH.rdTabJs..'})()')end
function HH.rdEscKey()
if HH.rd.started and HH.on('newrestoredialogs')then HH.rdEscFix()end
end
function HH.rdCloseTimeWidget()
local bs=raknetNewBitStream()
raknetBitStreamWriteInt8(bs,220)
raknetBitStreamWriteInt8(bs,0)
raknetBitStreamWriteInt8(bs,27)
raknetBitStreamWriteInt8(bs,64)
raknetSendBitStream(bs)
raknetDeleteBitStream(bs)
end
function HH.rdJsonNum(text,key)
return tonumber(text:match('"'..key..'"%s*:%s*(%-?[%d%.]+)'))
end
function HH.rdLoadDll()
local ffi=HH.ffi
pcall(ffi.cdef,[[
        void* LoadLibraryA(const char* lpLibFileName);
        void* GetProcAddress(void* hModule, const char* lpProcName);
    ]])
local okK,k32=pcall(ffi.load,'kernel32')
if not okK then return nil,nil end
local null=ffi.cast('void*',0)
local hDll=k32.LoadLibraryA('vorbisFile.dll')
if hDll==nil or hDll==null then return nil,nil end
local fnToggle=k32.GetProcAddress(hDll,'ToggleCefDialogs')
local fnAre=k32.GetProcAddress(hDll,'AreCefDialogsEnabled')
if fnToggle==nil or fnToggle==null or fnAre==nil or fnAre==null then return nil,nil end
return ffi.cast('void(__cdecl*)(int)',fnToggle),ffi.cast('int(__cdecl*)(void)',fnAre)
end
function HH.tickRestore()
local rd,now=HH.rd,os.clock()
if not rd.init then
rd.init,rd.t0,rd.escAt,rd.dllAt=true,now,now,now
rd.toggle,rd.areOn=HH.rdLoadDll()
if rd.toggle then
local ok,err=pcall(rd.toggle,0)
if not ok then print('[HirotoHelper] NewRestoreDialogs: ToggleCefDialogs: '..tostring(err))end
else
print('[HirotoHelper] NewRestoreDialogs: не удалось загрузить vorbisFile.dll, CEF-диалоги не отключены')
end
end
if not rd.started then
if now-rd.t0<1.5 then return end
rd.started=true
HH.rdEscFix();HH.rdTabFix()
return
end
if now-rd.escAt>=10 then rd.escAt=now;HH.rdEscFix()end
if rd.areOn and now-rd.dllAt>=2 then
rd.dllAt=now
local ok,r=pcall(rd.areOn)
if ok and r~=0 then pcall(rd.toggle,0)end
end
end
function HH.rdOff()
local rd=HH.rd
if rd.init and rd.toggle then pcall(rd.toggle,1)end
rd.init,rd.started,rd.pending=false,false,nil
end
function HH.rdCash(text)
if type(text)~='string'or text==''then return text end
text=text:gsub(':CASH:%s*([%d%.]+)',function(v)return HH.fmtNum(HH.parseK(v),'.')end)
return text
end
function HH.rdDisplay(packet)
if not HH.on('newrestoredialogs')then return end
local text=type(packet)=='table'and packet.text
if type(text)~='string'then return end
local played=tonumber(text:match('"playedHour"%s*:%s*(%d+)'))
if played then
local t=os.date('!*t',os.time()+3*3600)
printStyledString(('~y~%02d %s~n~~w~%02d:%02d~n~ ~g~ Played ~w~%d min.'):format(
t.day,os.date('%B',os.time()),t.hour,t.min,math.floor(played/60)),1500,2)
HH.rdCloseTimeWidget()
return false
end
if text:find('"minMoney"',1,true)and text:find('"maxMoney"',1,true)then
HH.rd.pending={
minMoney=HH.rdJsonNum(text,'minMoney'),
maxMoney=HH.rdJsonNum(text,'maxMoney'),
money=HH.rdJsonNum(text,'money'),
}
return false
end
end
function HH.rdHookAcef()
local ok,acef=pcall(require,'arizona-events')
if ok and type(acef)=='table'then
HH.acef=acef
function acef.onArizonaDisplay(packet)
return HH.safe(HH.rdDisplay,packet)
end
else
print('[HirotoHelper] NewRestoreDialogs: библиотека arizona-events не найдена (виджет времени и лимиты обмена недоступны)')
end
end
HH.rdHookAcef()
function HH.rdReadSend(bs)
raknetBitStreamReadInt8(bs)
if raknetBitStreamReadInt8(bs)==18 then
local len=raknetBitStreamReadInt16(bs)
local s=raknetBitStreamReadString(bs,len)
if s and s:find('onSvelteAppVersion',1,true)then HH.rdTabFix()end
end
end
function HH.onSendPkt(id,bs)
if id~=220 or not HH.on('newrestoredialogs')then return end
local start=raknetBitStreamGetReadOffset(bs)
pcall(HH.rdReadSend,bs)
raknetBitStreamSetReadOffset(bs,start)
end
function HH.propertyInfo(title,text)
if not HH.on('propertyinfo')or type(title)~='string'or type(text)~='string'then return end
local clean='{%x%x%x%x%x%x}'
title=title:gsub(clean,'')
if not title:find(HH.s.propTitle,1,true)then return end
text=text:gsub(clean,'')
if not text:find(HH.s.propText,1,true)then return end
local house=text:match(HH.s.propHouse)
local biz=text:match(HH.s.propBiz)
if house then
HH.toast('Property Info','ID дома: '..u8(house:match('^%s*(.-)%s*$')),'info',6)
end
if biz then
HH.toast('Property Info','ID бизнеса: '..u8(biz:match('^%s*(.-)%s*$')),'info',6)
end
end
function HH.onDialogFeatures(id,style,title,b1,b2,text)
if HH.paraDialog(id,title,text)then return false end
HH.propertyInfo(title,text)
if HH.on('delfamcarname')and type(title)=='string'and title:find(HH.s.famTitle,1,true)then
sampSendDialogResponse(id,1,0,'')
return false
end
local changed=false
if HH.on('oldmoneyseparator')then
local colored=HH.omIsStats(title)or HH.omIsStats(text)
title,b1,b2=HH.omConvert(title,colored),HH.omConvert(b1,colored),HH.omConvert(b2,colored)
text=HH.omConvert(text,colored)
changed=true
end
if HH.msOn('dialogs')then
HH.msUpdate(title);HH.msUpdate(b1);HH.msUpdate(b2);HH.msUpdate(text)
local sep,pfx=HH.msSep('dialogs'),HH.msPfx('dialogs')
title,b1,b2=HH.msConvert(title,sep,pfx),HH.msConvert(b1,sep,pfx),HH.msConvert(b2,sep,pfx)
text=HH.msConvert(text,sep,pfx)
changed=true
end
if HH.on('newrestoredialogs')then
if style==6 then
title,text=HH.msConvert(title,'.',''),HH.msConvert(text,'.','')
style,changed=1,true
elseif style==8 then
title,text=HH.rdCash(title),HH.rdCash(text)
local info=HH.rd.pending
if info then
HH.rd.pending=nil
text=tostring(text or'')
if info.money then
text=text..HH.dec('\n{FFFFFF}Доступно: {FFD700}')..HH.fmtNum(info.money,'.')
end
if info.minMoney and info.maxMoney then
text=text..HH.dec('\n{AAAAAA}Лимит: ')..HH.fmtNum(info.minMoney,'.')
..' - '..HH.fmtNum(info.maxMoney,'.')
end
end
style,changed=1,true
end
end
if changed then return{id,style,title,b1,b2,text}end
end
function HH.onGiveMoney()
if HH.msOn('gtasync')then return false end
end
HH.OM_COLOR='{FF6347}'
HH.s.omZa=HH.dec('за')
HH.s.omStats={
HH.dec('Авторизация на сервере'),HH.dec('Текущее состояние счета'),HH.dec('Наличные деньги (SA$)'),
HH.dec('Наличные деньги (VC$)'),HH.dec('Деньги в банке'),HH.dec('Состояние личного счета'),
}
function HH.omParse(str)
str=tostring(str or''):gsub('[ \t%.,]','')
return tonumber(str)or 0
end
function HH.omIsStats(text)
if type(text)~='string'then return false end
for _,w in ipairs(HH.s.omStats)do
if text:find(w,1,true)then return true end
end
return false
end
function HH.omMoney(value,colored)
local money='$'..HH.fmtNum(HH.omParse(value),',')
return colored and(HH.OM_COLOR..money)or money
end
function HH.omConvert(text,colored)
if type(text)~='string'or text==''then return text end
if not(text:find(':CASH',1,true)or text:find('$',1,true))then return text end
text=text:gsub(':CASHV:[ \t]*([%d%., ]+)',function(v)return HH.omMoney(v,colored)end)
text=text:gsub(':CASH:[ \t]*([%d%., ]+)',function(v)return HH.omMoney(v,colored)end)
text=text:gsub('(VC%$[%d,]+)'..HH.s.omZa,'%1 '..HH.s.omZa)
text=text:gsub('(%$[%d,]+)'..HH.s.omZa,'%1 '..HH.s.omZa)
return text
end
function HH.omMsg(color,text)
if not HH.on('oldmoneyseparator')then return end
return{color,HH.omConvert(text,false)}
end
function HH.omTextDraw(id,data)
if not HH.on('oldmoneyseparator')or type(data)~='table'or not data.text then return end
data.text=HH.omConvert(data.text,false)
return{id,data}
end
function HH.omTdString(id,text)
if not HH.on('oldmoneyseparator')then return end
return{id,HH.omConvert(text,false)}
end
function HH.om3d(id,color,position,distance,testLOS,attPlayer,attVeh,text)
if not HH.on('oldmoneyseparator')or type(text)~='string'then return end
return{id,color,position,distance,testLOS,attPlayer,attVeh,HH.omConvert(text,false)}
end
HH.asi={}
pcall(HH.ffi.cdef,'void* LoadLibraryA(const char* lpLibFileName);')
function HH.asiLoad(file)
local okK,k32=pcall(HH.ffi.load,'kernel32')
if not okK then return false end
if k32.GetModuleHandleA(file)~=nil then return true end
local st,path=HH.assetGet(file)
if st=='wait'then return nil end
if st~='ok'or not HH.assetValid(file,path)then return false end
return k32.LoadLibraryA(path)~=nil
end
function HH.asiTick(name,file)
local st=HH.asi[file]
if st==nil then st={};HH.asi[file]=st end
if st.tried then return end
local res=HH.asiLoad(file)
if res==nil then st.waited=true;return end
st.tried=true
if not res then
print('[HirotoHelper] '..name..': не удалось загрузить плагин')
HH.toast(name,'Не удалось загрузить плагин. Проверьте интернет, затем выключите и снова включите функцию.','warn')
elseif st.waited then
HH.toast(name,'Плагин скачан и подключён.','info')
end
end
function HH.asiReset(file)
local st=HH.asi[file]
if st then st.tried=false end
if HH.ASSETS[file].state=='ok'then HH.ASSETS[file].state=nil end
HH.assetRetry(file)
end
function HH.tickQuickEnter()HH.asiTick('QuickEnterByDarkP1xel','QuickEnterByDarkP1xel.asi')end
function HH.tickCursorPatch()HH.asiTick('Samp-Cursor-Patch','samp-cursor-patch.asi')end
HH.features={}
HH.featById={}
HH.HirotoBindCapture=nil
HH.HirotoMouseButtons={}
HH.GROUPS={
{name='Основное',sub='Транспорт, карта и метки',ids={'popcardoors','quickenter','carejector','fastmap','wpline'}},
{name='Биндер',sub='Команды и действия на одну клавишу',ids={'domkrat','adrenaline','limit','parachute','sport','sbiv','fogdist'}},
{name='Прочее',sub='Капча, чат, время, ID имущества, сокращения команд и экранные виджеты',
ids={'timer','jt','textlovlya','texttime','textcap','kapcheb','captrain','antibattlepass','antiwbook','pluschat','settime','servertime','propertyinfo','shortcmds','keysview','keylogger','cpview','vehiclehp'}},
{name='Скрипты',sub='Отдельные скрипты, встроенные в меню',ids={'newrestoredialogs','sampcursorpatch','delfamcarname','newmoneyseparator','oldmoneyseparator','fpsup'}},
}
HH.WORDS={quickenter='быстрая посадка машина дверь',servertime='часы серверное время экран',delfamcarname='семейное авто аренда окно',fpsup='фпс производительность лаги тюнинг ники тени аксессуары',
vehiclehp='хп здоровье машина скорость',keylogger='кейлоггер клавиши нажатия',keysview='клавиатура клавиши стрим',newrestoredialogs='старые диалоги окна таб esc меню',sampcursorpatch='курсор мышь фикс',
newmoneyseparator='деньги точки сумма разделитель',oldmoneyseparator='деньги запятые сумма разделитель',propertyinfo='дом бизнес айди номер',pluschat='чат сообщения сервера',cpview='чекпоинт цвет круг метка',
wpline='линия круг метка точка',fastmap='карта миникарта fastmap',antibattlepass='боевой пропуск баттлпас b',antiwbook='организация меню m',fogdist='туман дальность прорисовка',limit='скорость ограничение',
shortcmds='команды fh fbiz',settime='stime sweather погода время',captrain='капча тренировка hhcap',carejector='выкинуть пассажир eject',popcardoors='двери спилить'}
local function registerFeature(def)
def.enabled=imgui.new.bool(ini.features[def.id]==true)
def.bind=def.bind==true
def.ctx=def.ctx or HH.ctx[def.id]
HH.features[#HH.features+1]=def
HH.featById[def.id]=def
end
registerFeature{id='popcardoors',name='Спиливание дверей',
desc='Спиливает передние двери у транспорта.',update=function()HH.tickDoors()end,
onDisable=function()HH.doorsRestore()end}
registerFeature{id='quickenter',name='QuickEnterByDarkP1xel',
desc='Данный плагин модифицирует функцию посадки/высадки игрока в/из Т.С. исключая из неё анимацию открытия/закрытия двери.',
update=function()HH.tickQuickEnter()end,
onEnable=function()HH.asiReset('QuickEnterByDarkP1xel.asi')end,
onDisable=function()
HH.toast('QuickEnterByDarkP1xel','Плагин уже загружен в игру. Полностью он отключится после перезапуска игры.','info')
end}
registerFeature{id='carejector',name='Авто-выкидывание из транспорта',
desc='Автоматически выкидывает игроков из транспорта.'}
registerFeature{id='fastmap',name='Фаст-мап',bind=true,
desc='Показывает карту по назначенной клавише или кнопке мыши (удержание или переключение) и линию до чекпоинта. Настройки - в редакторе карты.',
update=fastMapUpdate,
onDisable=HH.fastMapStop,onPause=HH.fastMapStop}
registerFeature{id='wpline',name='Трейсер до метки',bind=true,
desc='Ставит метку-круг на вашу позицию по бинду (повторное нажатие убирает), рисует её в мире и линию от вас до неё.',update=wplineUpdate,
onEnable=function()wplinePrevX,wplinePrevY=nil,nil end}
registerFeature{id='domkrat',name='Домкрат',bind=true,
desc='Отправляет команду /domkrat.',command='/domkrat'}
registerFeature{id='adrenaline',name='Адреналин',bind=true,
desc='Отправляет команду /adrenaline.',command='/adrenaline'}
registerFeature{id='limit',name='Лимит',bind=true,
desc='Ставит первый лимит, затем через 100 мс - второй (значения в настройках).'}
registerFeature{id='parachute',name='Парашют',bind=true,
desc='Открывает меню транспорта и переключает торможение с парашютом.'}
registerFeature{id='sport',name='Спорт-режим',bind=true,
desc='Отправляет команду /style.',command='/style'}
registerFeature{id='sbiv',name='Сбив анимации',bind=true,
desc='Отправляет команду /piss.',command='/piss'}
registerFeature{id='fogdist',name='Fogdist',bind=true,
desc='Меняет дальность прорисовки по горячей клавише.',command='/fogdist'}
local otherFeatures={
{'timer','Таймер ввода капчи','Показывает время ввода капчи.'},
{'jt','Время ввода в строке покупки','Добавляет время к сообщениям о покупке.'},
{'textlovlya','Сообщение после покупки имущества','Отправляет пользовательский текст после покупки.'},
{'texttime','Время в сообщении','Добавляет время в пользовательское сообщение.'},
{'textcap','Капча в сообщении','Добавляет введённую капчу в сообщение.'},
{'kapcheb','Центрирование капчи','Перемещает окно капчи в заданную точку.'},
{'captrain','Тренировка капчи','Запускает тренировочный режим капчи.'},
{'antibattlepass','Анти баттл-пас','Блокирует случайное открытие Battle Pass.'},
{'antiwbook','Анти /wbook','Блокирует случайное открытие меню организации.'},
{'pluschat','Плюс-чат','Показывает на экране выбранные сообщения сервера (слова задаются в настройках).'},
{'settime','Смена погоды и времени','Позволяет использовать команды смены погоды и времени.'},
{'servertime','CTime','Показывает серверное время на экране.'},
{'propertyinfo','Property Info','После покупки разрешения показывает ID дома или бизнеса всплывающим окном.'},
{'shortcmds','Сокращение команд','Короткие команды: /fh ID - поиск дома (/findihouse), /fbiz ID - поиск бизнеса (/findibiz).'},
{'keysview','Экранная клавиатура','Показывает на экране клавиатуру с подсветкой нажатий. Удобно для записи видео.'},
{'keylogger','KeyLogger','Показывает на экране список последних нажатых клавиш и время между нажатиями.'},
{'cpview','Вид чекпоинта','Меняет цвет, прозрачность и текстуру чекпоинта в игре.'},
{'vehiclehp','VehicleHP','Показывает над транспортом, в котором вы сидите, его HP, скорость и состояние дверей.'},
}
for _,item in ipairs(otherFeatures)do
local update=nil
if item[1]=='pluschat'then update=function()HH.tickPlusChat()end end
if item[1]=='servertime'then update=function()HH.tickCTime()end end
if item[1]=='keylogger'then update=function()HH.KV.classic()end end
local off=nil
if item[1]=='cpview'then update,off=function()HH.CP.tick()end,function()HH.CP.off()end end
if item[1]=='vehiclehp'then update=function()HH.tickVehicleHP()end end
registerFeature{id=item[1],name=item[2],desc=item[3],
bind=item[1]=='captrain',update=update,onDisable=off,onPause=off}
end
registerFeature{id='newrestoredialogs',name='NewRestoreDialogs',
desc='Возвращает старые диалоги, ESC-меню и TAB вместо новых CEF-окон, а суммы в диалогах показывает обычными числами.',
update=function()HH.tickRestore()end,
onEnable=function()
HH.toast('NewRestoreDialogs','Функция включена. Для стабильной работы перезайдите на сервер.','warn')
end,
onDisable=function()
HH.rdOff()
HH.toast('NewRestoreDialogs','Функция выключена. Старые ESC/TAB в CEF полностью уберутся после перезахода на сервер.','info')
end}
registerFeature{id='sampcursorpatch',name='Samp-Cursor-Patch',
desc='Нужен для фикса курсора у старых диалогов.',
update=function()HH.tickCursorPatch()end,
onEnable=function()HH.asiReset('samp-cursor-patch.asi')end,
onDisable=function()
HH.toast('Samp-Cursor-Patch','Плагин уже загружен в игру. Полностью он отключится после перезапуска игры.','info')
end}
registerFeature{id='delfamcarname',name='DelFamCarName',
desc='Сам закрывает окно «Аренда семейного авто».'}
registerFeature{id='newmoneyseparator',name='NewMoneySeparator',
desc='Разделяет суммы денег точками в чате, диалогах, текстдравах и CEF-интерфейсе. Символы и модули - в настройках.',
update=function()HH.tickMoney()end,
onEnable=function()
HH.ms.injected=false
HH.toast('NewMoneySeparator','Функция включена. Для стабильной работы перезайдите на сервер: уже созданные текстдравы, 3D-тексты и окна CEF обновятся только после перезахода.','warn',9)
end,
onDisable=function()
HH.ms.injected=false
HH.toast('NewMoneySeparator','Функция выключена. Чтобы CEF-интерфейс вернулся к обычному виду, перезайдите на сервер.','info')
end}
registerFeature{id='oldmoneyseparator',name='OldMoneySeparator',
desc='Показывает деньги по-старому, с запятыми ($1,234,567), в чате, диалогах, текстдравах и 3D-тексте.',
onEnable=function()
HH.toast('OldMoneySeparator','Функция включена. Для стабильной работы перезайдите на сервер: уже созданные текстдравы и 3D-тексты обновятся только после перезахода.','warn',9)
end,
onDisable=function()
HH.toast('OldMoneySeparator','Функция выключена. Уже показанные суммы вернутся к обычному виду после перезахода на сервер.','info')
end}
registerFeature{id='fpsup',name='FPS UP',
desc='Повышает FPS: скрывает тюнинг машин, аксессуары, объекты, ники, тени и эффекты, меняет дальность прорисовки, туман и LOD, убирает рябь вдалеке.',
update=function()if HH.FPS.ok then HH.FPS.tick()end end,
onEnable=function()if HH.FPS.ok then HH.FPS.env.setEnabled(true);HH.FPS.env.markDirty()end end,
onDisable=function()if HH.FPS.ok then HH.FPS.env.setEnabled(false);HH.FPS.env.markDirty()end end}
for _,g in ipairs(HH.GROUPS)do
for _,id in ipairs(g.ids)do HH.featById[id].group=g.name end
end
HH.FPS={tab=1}
do
local env=setmetatable({},{__index=_G})
local chunk=function()
require('lib.moonloader')
local ffi=require('ffi')
local imgui=require('mimgui')
local encoding=require('encoding')
local sampev=require('lib.samp.events')
local memory=require('memory')
encoding.default='CP1251'
u8=encoding.UTF8
LEGACY_CONFIG_FILE=getWorkingDirectory()..'\\config\\hiroto_fps_up.cfg'
function msg(text,color)
HH.msg(text,color)
end
enabled=imgui.new.bool(true)
acsMine=imgui.new.bool(false)
acsOther=imgui.new.bool(false)
objLavki=imgui.new.bool(false)
hideAllNameTags=imgui.new.bool(false)
tun={
on=imgui.new.bool(false),
parts=imgui.new.bool(true),
wheels=imgui.new.bool(true),
paint=imgui.new.bool(true),
objects=imgui.new.bool(true),
lights=imgui.new.bool(true),
func=imgui.new.bool(false),
mine=imgui.new.bool(true),
}
tunKeep={}
hideGuards=imgui.new.bool(false)
antiLoadingOn=imgui.new.bool(false)
frameDelayOn=imgui.new.bool(false)
vegHide=imgui.new.bool(false)
visOn=imgui.new.bool(false)
visDraw=imgui.new.float(400.0)
visFog=imgui.new.float(20.0)
visLod=imgui.new.float(280.0)
visVehLod=imgui.new.float(200.0)
postfxOff=imgui.new.bool(false)
mipFix=imgui.new.bool(false)
noPointLight=imgui.new.bool(false)
visLastTick=0
NOP5={0x90,0x90,0x90,0x90,0x90}
SHADOWS={
{'noShadows','Нет теней',{
{'b',5497177,{195}},
{'b',5489067,{144,144,144,144,144}},
{'b',6186889,{0x0F,0x84}},
{'b',7388587,{144,144,144,144,144,144}},
{'b',7391066,{144,144,144,144,144,144,144,144,144}},
}},
{'noPedShadows','Тени игроков',{{'b',0x707B40,{0xC3}}}},
{'noVehShadows','Тени транспорта',{
{'b',0x6ABCF5,NOP5},{'b',0x6BD667,NOP5},{'b',0x6C0B21,NOP5},
{'b',0x6C58A0,NOP5},{'b',0x6CA73A,NOP5},
}},
{'noPoleShadows','Тени столбов',{{'b',0x70C750,{0xC3}}}},
{'noMaxShadows','Качественные тени',{{'b',0x7113B0,{0xC3}}}},
}
FX_GROUPS={
{'Атмосфера',{
{'noCloudSmall','Малые облака',{{'b',5497121,NOP5}}},
{'noCloudBig','Большие облака',{{'d',5497268,-1869574000},{'b',5497272,{144}}}},
{'noCloudHorizon','Облака на горизонте',{{'b',0x70EAB0,{0xC3}}}},
{'noBirds','Птицы',{{'b',0x712833,{0x90,0x90}}}},
{'noHaze','Дымка',{{'b',0x72C1B7,{0xEB}}}},
{'noWaterReflect','Отражения воды',nil},
{'noWaterFog','Туман над водой',{{'b',0x6E7760,{0xC3}}}},
}},
{'Оружие и частицы',{
{'noFxSystem','Система эффектов',{{'b',0x4A125D,{0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90}}}},
{'noGunFire','Вспышки оружия',{{'b',0x5DF340,{0xC2,0x08,0x00,0x00}}}},
{'noGunSmoke','Дым оружия',{{'b',0x4A0DE0,{0xC2,0x10,0x00,0x00}}}},
{'noBlood','Кровь',{{'b',0x49EB23,{0x90,0x90}}}},
{'noShells','Гильзы',{{'b',0x73A40A,{0x90,0x90}}}},
{'noGroundShotDust','Пыль от выстрелов',{{'d',0x49F57D+1,0},{'d',0x49F49D+1,0}}},
{'noBreakDust','Пыль от разрушений',{{'b',0x59DE40,{0xC2,0x10,0x00,0x00}}}},
{'noWorldFire','Огонь в мире',{{'d',0x539F00,0x0024C2}}},
}},
{'Транспорт',{
{'noTireTracks','Следы шин',{{'b',0x53E175,NOP5}}},
{'noWheelSand','Песок от колёс',{{'d',0x4A06F5+1,0},{'b',0x4A0630,{0x90,0x90}}}},
{'noWheelDust','Пыль от колёс',{{'d',0x6DEF50+1,0},{'b',0x4A09E0,{0x90,0x90}}}},
{'noWheelMud','Грязь от колёс',{{'d',0x4A0003+1,0},{'d',0x4A04A3+1,0},{'b',0x4A040E,{0x90,0x90}}}},
{'noWheelGravel','Гравий от колёс',{{'d',0x4A0253+1,0},{'b',0x4A01BE,{0x90,0x90}}}},
{'noWheelGrass','Трава от колёс',{{'b',0x49FF6E,{0x90,0x90}}}},
{'noWheelSpray','Брызги от колёс',{
{'b',0x49FB50,{0x90,0x90}},{'d',0x6DF1C3+1,0},{'d',0x6DF1BE+1,0},
{'d',0x6DED24+1,0},{'d',0x6DED1A+1,0},
}},
{'noVehicleSparks','Искры автомобиля',{{'b',0x49F040,{0xC2,0x28,0x00,0x00}}}},
{'noVehicleExhaust','Выхлоп',{{'b',0x6AB344,NOP5},{'b',0x6BD3FF,NOP5}}},
{'noAirDust','Пыль транспорта',{{'d',0x6C9FAF+1,0},{'d',0x6C55F4+1,0}}},
{'noVehicleHitDust','Пыль столкновений',{{'d',0x6A6E93+1,0}}},
{'noVehicleSmoke','Дым повреждений',{{'b',0x6D2A80,{0xC3}}}},
}},
{'Персонаж',{
{'noSwimEffects','Эффекты плавания',{
{'d',0x68AA70,0x0004C2},{'d',0x6C399F+1,0},{'d',0x6C3606+1,0},
{'d',0x4A1144,0x0004C2},{'d',0x4A10D4,0x0004C2},{'d',0x4A11B4,0x0004C2},
{'d',0x6DD130,0x0004C2},{'b',0x6ED9A0,{0xC3}},
}},
{'noFootDust','Пыль от ног',{{'d',0x5E3811+1,0},{'d',0x5458E0+1,0}}},
{'noFootprints','Следы ног',{{'d',0x005E559C+1,0xFFFFFFFF}}},
}},
}
fxRefs={}
for _,group in ipairs(FX_GROUPS)do
for _,fx in ipairs(group[2])do fxRefs[fx[1]]=imgui.new.bool(false)end
end
shadowRefs={}
for _,sh in ipairs(SHADOWS)do shadowRefs[sh[1]]=imgui.new.bool(false)end
VEG_RANGES={
{616,645},{675,681},{700,758},{800,812},{859,863},
{3505,3506},{3555,3559},{8193,8200},{17031,17036},{19837,19839},
}
VEGETATION_IDS={}
for _,r in ipairs(VEG_RANGES)do
for id=r[1],r[2]do VEGETATION_IDS[#VEGETATION_IDS+1]=id end
end
vegOrigDists={}
LAVKI_IDS={1342,2369,6275,6726,12580,12581,14044,15545,15353,15766,16876,18066,18659,18663}
CFG_BOOL,CFG_NUMBER,CFG_TEXT,CFG_LIST='bool','number','text','list'
CONFIG_FIELDS={
{'enabled',enabled,CFG_BOOL},
{'acsMine',acsMine,CFG_BOOL},
{'acsOther',acsOther,CFG_BOOL},
{'objLavki',objLavki,CFG_BOOL},
{'hideAllNameTags',hideAllNameTags,CFG_BOOL},
{'hideGuards',hideGuards,CFG_BOOL},
{'antiLoading',antiLoadingOn,CFG_BOOL},
{'frameDelay',frameDelayOn,CFG_BOOL},
{'vegHide',vegHide,CFG_BOOL},
{'visOn',visOn,CFG_BOOL},
{'visDraw',visDraw,CFG_NUMBER},
{'visFog',visFog,CFG_NUMBER},
{'visLod',visLod,CFG_NUMBER},
{'visVehLod',visVehLod,CFG_NUMBER},
{'postfxOff',postfxOff,CFG_BOOL},
{'mipFix',mipFix,CFG_BOOL},
{'noPointLight',noPointLight,CFG_BOOL},
{'tunOn',tun.on,CFG_BOOL},
{'tunParts',tun.parts,CFG_BOOL},
{'tunWheels',tun.wheels,CFG_BOOL},
{'tunPaint',tun.paint,CFG_BOOL},
{'tunObjects',tun.objects,CFG_BOOL},
{'tunLights',tun.lights,CFG_BOOL},
{'tunFunc',tun.func,CFG_BOOL},
{'tunMine',tun.mine,CFG_BOOL},
{'tunKeep',tunKeep,CFG_LIST},
}
for _,sh in ipairs(SHADOWS)do
CONFIG_FIELDS[#CONFIG_FIELDS+1]={sh[1],shadowRefs[sh[1]],CFG_BOOL}
end
for _,group in ipairs(FX_GROUPS)do
for _,fx in ipairs(group[2])do
CONFIG_FIELDS[#CONFIG_FIELDS+1]={fx[1],fxRefs[fx[1]],CFG_BOOL}
end
end
function setBufferText(buf,value)
local text=tostring(value or'')
local size=ffi.sizeof(buf)
ffi.fill(buf,size,0)
if#text==0 then return end
if#text>=size then text=text:sub(1,size-1)end
ffi.copy(buf,text)
end
local function isPlainValue(v)
if v=='true'or v=='false'or v:match('^%-?%d+%.?%d*$')then return true end
local n=#v-1
if n<1 or v:sub(1,1)~='"'or v:sub(-1)~='"'then return false end
local i=2
while i<=n do
local c=v:sub(i,i)
if c=='\\'then i=i+2
elseif c=='"'then return false
else i=i+1 end
end
return i==n+1
end
function readConfigFile(path)
local file=io.open(path,'r')
if not file then return nil end
local config={}
local loader=loadstring or load
for line in file:lines()do
local key,raw=line:match('^([%w_]+)=(.*)$')
if key and raw~=''then
local parser=isPlainValue(raw)and loader('return '..raw)or nil
if parser then
if setfenv then setfenv(parser,{})end
local ok,value=pcall(parser)
if ok then config[key]=value end
end
end
end
file:close()
return config
end
function applyLoadedConfig(config)
for _,f in ipairs(CONFIG_FIELDS)do
local key,ref,kind=f[1],f[2],f[3]
local value=config[key]
if value~=nil then
if kind==CFG_BOOL then
ref[0]=(value==true or tostring(value)=='true')
elseif kind==CFG_NUMBER then
ref[0]=tonumber(value)or ref[0]
elseif kind==CFG_TEXT then
setBufferText(ref,value)
elseif kind==CFG_LIST then
for i=#ref,1,-1 do ref[i]=nil end
for item in(tostring(value)..'|'):gmatch('(.-)|')do
if item~=''then ref[#ref+1]=item end
end
end
end
end
end
configDirty,configDirtyAt=false,0
configLoaded=false
function markDirty()configDirty=true;configDirtyAt=os.clock()end
function saveConfig()
if not configLoaded then return false end
configDirty=false
local sec=HH.ini.fpsup
if type(sec)~='table'then sec={};HH.ini.fpsup=sec end
for _,f in ipairs(CONFIG_FIELDS)do
local key,ref,kind=f[1],f[2],f[3]
local value
if kind==CFG_TEXT then value=ffi.string(ref)
elseif kind==CFG_LIST then value=table.concat(ref,'|')
elseif kind==CFG_BOOL then value=(ref[0]==true)
else value=tonumber(ref[0])or 0 end
sec[key]=value
end
return HH.save()
end
function flushConfig(force)
if configDirty and(force or(os.clock()-configDirtyAt)>=0.5)then saveConfig()end
end
function loadConfig()
local sec=HH.ini.fpsup
local loaded,migrate
if type(sec)=='table'and next(sec)~=nil then
loaded=sec
elseif doesFileExist(LEGACY_CONFIG_FILE)then
loaded=readConfigFile(LEGACY_CONFIG_FILE)
migrate=loaded~=nil
end
if loaded then
local ok,err=pcall(applyLoadedConfig,loaded)
if not ok then print('[hiroto fps up] config error: '..tostring(err))end
end
configLoaded=true
if migrate and saveConfig()then
os.remove(LEGACY_CONFIG_FILE)
print('[HirotoHelper] Настройки FPS UP перенесены в settings.ini, старый файл удалён.')
end
end
patchOriginal={}
function captureBytes(key,addr,len)
if patchOriginal[key]==nil then
local bytes={}
for i=0,len-1 do bytes[i+1]=memory.read(addr+i,1,true)end
patchOriginal[key]={addr=addr,bytes=bytes}
end
end
function patchBytes(key,addr,bytes)
captureBytes(key,addr,#bytes)
for i,v in ipairs(bytes)do memory.write(addr+i-1,v,1,true)end
end
function patchDword(key,addr,value)
captureBytes(key,addr,4)
memory.write(addr,value,4,true)
end
function restorePatch(key)
local p=patchOriginal[key]
if not p then return end
for i,v in ipairs(p.bytes)do memory.write(p.addr+i-1,v,1,true)end
end
function restoreAllPatches()
for key in pairs(patchOriginal)do restorePatch(key)end
end
function eff(ref)return enabled[0]and ref[0]end
function applyPatchList(on,prefix,patches)
for i,p in ipairs(patches)do
local key=prefix..'_'..i
if on then
if p[1]=='b'then patchBytes(key,p[2],p[3])else patchDword(key,p[2],p[3])end
else
restorePatch(key)
end
end
end
function applyShadows()
for _,sh in ipairs(SHADOWS)do
applyPatchList(eff(shadowRefs[sh[1]]),sh[1],sh[3])
end
end
function applyFx()
for _,group in ipairs(FX_GROUPS)do
for _,fx in ipairs(group[2])do
local on=eff(fxRefs[fx[1]])
if fx[1]=='noWaterReflect'then
if on then
captureBytes('fx_water_reflect_val',0xCDFDDA,4)
patchDword('fx_water_reflect_ptr',0x6FBAE6,0xCDFDDA)
memory.setfloat(0xCDFDDA,0.0,true)
else
restorePatch('fx_water_reflect_ptr')
restorePatch('fx_water_reflect_val')
end
else
applyPatchList(on,fx[1],fx[3])
end
end
end
end
function applyFrameDelay()
if eff(frameDelayOn)then patchBytes('frame_delay',0x53E94C,{0x00})else restorePatch('frame_delay')end
end
VIS_LOD_PTRS={
0x555172,0x555198,0x5551BB,0x55522E,0x555238,0x555242,
0x5552F4,0x5552FE,0x555308,0x555362,0x55537A,0x555388,
0x555A95,0x555AB1,0x555AFB,0x555B05,0x555B1C,0x555B2A,
0x555B38,0x555B82,0x555B8C,0x555B9A,0x5545E6,0x554600,
0x55462A,0x5B527A,
}
VIS_PATCHES={
{'b',0x53EA93,{0x8B,0x0D,0xF0,0xC7,0xB7,0x00}},
{'b',0x55FCD9,{0xDE,0xC1,0xD9,0x5E,0x54}},
{'d',0x7FE621,0xC99F68},
{'d',0x732924+2,0xCB0900},
}
for _,addr in ipairs(VIS_LOD_PTRS)do
VIS_PATCHES[#VIS_PATCHES+1]={'d',addr+2,0xCFFA11}
end
POSTFX_PATCHES={
{'d',7358318,2866},
{'d',7358314,-380152237},
{'b',0x53E227,{0xC3}},
}
POINTLIGHT_PATCHES={{'b',0x7000E0,{0xC3}}}
function applyVisibilityValues()
memory.setfloat(0xB7C7F0,visDraw[0],true)
memory.setfloat(0xC992F0,visFog[0],true)
memory.setfloat(0xCFFA11,visLod[0],true)
memory.setfloat(0xCB0900,visVehLod[0],true)
end
function applyVisibility()
local on=eff(visOn)
applyPatchList(on,'vis',VIS_PATCHES)
if on then applyVisibilityValues()end
end
function applyPostfx()
applyPatchList(eff(postfxOff),'postfx',POSTFX_PATCHES)
end
function applyPointLight()
applyPatchList(eff(noPointLight),'pointlight',POINTLIGHT_PATCHES)
end
VIS_CMDS={
dd={visDraw,35,2000,'Дальность прорисовки'},
fd={visFog,-2000,2000,'Дальность тумана'},
ld={visLod,0,2000,'Дальность LOD'},
vld={visVehLod,0,200,'LOD транспорта'},
}
function visCommand(cmd,args)
local c=VIS_CMDS[cmd]
if not c then return false end
local ref,lo,hi,label=c[1],c[2],c[3],c[4]
local param=tostring(args or''):match('^%s*(%S+)')
if not param then
msg(string.format('%s: %.1f',label,ref[0]))
msg(string.format('Использование: /%s [%d-%d]',cmd,lo,hi))
return true
end
local value=tonumber(param)
if not value or value<lo or value>hi then
msg(string.format('Неверное значение. Диапазон: %d-%d',lo,hi))
return true
end
ref[0]=value
if visOn[0]then applyVisibilityValues()else visOn[0]=true;applyVisibility()end
markDirty()
msg(string.format('%s установлена: %.1f',label,ref[0]))
return true
end
function getMDO(modelId)
return callFunction(0x403DA0,1,1,modelId)+24
end
function applyVegetation(restore)
local hide=(not restore)and eff(vegHide)
for _,modelId in ipairs(VEGETATION_IDS)do
local ok,addr=pcall(getMDO,modelId)
if ok and addr and addr>0x10000 then
if hide then
local cur=memory.getfloat(addr,true)
if cur and cur>0.1 and not vegOrigDists[modelId]then vegOrigDists[modelId]=cur end
if vegOrigDists[modelId]then memory.setfloat(addr,0.0,true)end
elseif vegOrigDists[modelId]then
memory.setfloat(addr,vegOrigDists[modelId],true)
end
end
end
end
acsList={}
emulatingAcs=false
myIdCache=nil
function getMyId()
local ok,res,id=pcall(sampGetPlayerIdByCharHandle,PLAYER_PED)
if ok and res and id~=nil then myIdCache=id;return id end
return myIdCache
end
function sendAcsPacket(playerId,index,create,d)
local bs=raknetNewBitStream()
raknetBitStreamWriteInt16(bs,playerId)
raknetBitStreamWriteInt32(bs,index)
raknetBitStreamWriteBool(bs,create)
if create and d then
raknetBitStreamWriteInt32(bs,d.modelId)
raknetBitStreamWriteInt32(bs,d.bone)
raknetBitStreamWriteFloat(bs,d.ox);raknetBitStreamWriteFloat(bs,d.oy);raknetBitStreamWriteFloat(bs,d.oz)
raknetBitStreamWriteFloat(bs,d.rx);raknetBitStreamWriteFloat(bs,d.ry);raknetBitStreamWriteFloat(bs,d.rz)
raknetBitStreamWriteFloat(bs,d.sx);raknetBitStreamWriteFloat(bs,d.sy);raknetBitStreamWriteFloat(bs,d.sz)
raknetBitStreamWriteInt32(bs,d.col1)
raknetBitStreamWriteInt32(bs,d.col2)
end
emulatingAcs=true
pcall(raknetEmulRpcReceiveBitStream,113,bs)
emulatingAcs=false
raknetDeleteBitStream(bs)
end
function objectsAddAll(playerId)
if playerId==nil then
for pid in pairs(acsList)do objectsAddAll(pid)end
return
end
local list=acsList[playerId]
if not list then return end
for index,d in pairs(list)do
if d.attached==false then
sendAcsPacket(playerId,index,true,d)
d.attached=true
end
end
end
function objectsRemoveAll(playerId)
local list=acsList[playerId]
if not list then return end
for index,d in pairs(list)do
if d.attached==true then
sendAcsPacket(playerId,index,false,nil)
d.attached=false
end
end
end
function acsBlockedByMode(playerId,modelId)
if not enabled[0]then return false end
if playerId==getMyId()then return acsMine[0]end
return acsOther[0]
end
function sampev.onSetPlayerAttachedObject(playerId,index,create,object)
if emulatingAcs or HH.AC and HH.AC.busy then return end
local blocked=create and acsBlockedByMode(playerId,object.modelId)or false
if acsList[playerId]==nil then acsList[playerId]={}end
if create then
acsList[playerId][index]={
attached=not blocked,
modelId=object.modelId,bone=object.bone,
ox=object.offset.x,oy=object.offset.y,oz=object.offset.z,
rx=object.rotation.x,ry=object.rotation.y,rz=object.rotation.z,
sx=object.scale.x,sy=object.scale.y,sz=object.scale.z,
col1=object.color1,col2=object.color2,
}
else
acsList[playerId][index]=nil
end
if blocked then return false end
end
objModelSet={}
hiddenObjs={}
objUnloadTries={}
emulatingDestroy=false
function rebuildObjSet()
lastObjTick=0
objModelSet={}
if objLavki[0]then
for _,id in ipairs(LAVKI_IDS)do objModelSet[id]=true end
end
end
function objectRulesActive()
return enabled[0]and next(objModelSet)~=nil
end
function safeObjCoords(h)
local ok,a,b,c,d=pcall(getObjectCoordinates,h)
if not ok then return nil end
if type(a)=='boolean'then
if a then return tonumber(b),tonumber(c),tonumber(d)end
return nil
end
return tonumber(a),tonumber(b),tonumber(c)
end
function isSupportUnderPlayer(x,y,z)
if not x or not y or not z or not doesCharExist(PLAYER_PED)then return false end
local px,py,pz=getCharCoordinates(PLAYER_PED)
local dx,dy=x-px,y-py
return math.sqrt(dx*dx+dy*dy)<=1.25 and z<=(pz+0.80)and z>=(pz-2.20)
end
function emulDestroyObject(objectId)
local ok,bs=pcall(raknetNewBitStream)
if not ok or not bs then return false end
emulatingDestroy=true
local sent=pcall(function()
raknetBitStreamWriteInt16(bs,objectId)
raknetEmulRpcReceiveBitStream(47,bs)
end)
emulatingDestroy=false
pcall(raknetDeleteBitStream,bs)
return sent
end
function hideLoadedObject(h)
if hiddenObjs[h]then return end
local x,y,z=safeObjCoords(h)
if isSupportUnderPlayer(x,y,z)then return end
local okId,objectId=pcall(sampGetObjectSampIdByHandle,h)
objectId=okId and tonumber(objectId)or nil
if objectId and objectId>=0 and objectId<=65535 then
local tries=objUnloadTries[objectId]or 0
if tries<2 then
objUnloadTries[objectId]=tries+1
emulDestroyObject(objectId)
if not doesObjectExist(h)then hiddenObjs[h]=nil;return end
end
end
pcall(setObjectVisible,h,false)
pcall(setObjectCollision,h,false)
hiddenObjs[h]=true
end
function restoreObjects()
for h in pairs(hiddenObjs)do
if doesObjectExist(h)then
pcall(setObjectVisible,h,true)
pcall(setObjectCollision,h,true)
end
end
hiddenObjs={}
objUnloadTries={}
end
function processObjects()
if not objectRulesActive()then
if next(hiddenObjs)then restoreObjects()end
return
end
local ok,all=pcall(getAllObjects)
if not ok or type(all)~='table'then return end
for _,h in ipairs(all)do
if doesObjectExist(h)then
local okM,model=pcall(getObjectModel,h)
if okM and objModelSet[model]then
hideLoadedObject(h)
elseif hiddenObjs[h]then
pcall(setObjectVisible,h,true)
pcall(setObjectCollision,h,true)
hiddenObjs[h]=nil
end
else
hiddenObjs[h]=nil
end
end
end
function isAttachedId(v)v=tonumber(v);return v~=nil and v~=-1 and v~=65535 end
function sampev.onCreateObject(id,data)
if not objectRulesActive()or not data or not data.modelId then return end
if not objModelSet[data.modelId]then return end
if isAttachedId(data.attachToVehicleId)or isAttachedId(data.attachToPlayerId)then return end
local p=data.position
if p and isSupportUnderPlayer(p.x,p.y,p.z)then return end
return false
end
function sampev.onDestroyObject(objectId)
if emulatingDestroy then return end
objUnloadTries[objectId]=nil
end
nameTagSent={}
nameTagSentReset=0
nameTagLastApply=0
function getNameTagLocalId()
local ok,id=sampGetPlayerIdByCharHandle(PLAYER_PED)
if ok then return id end
return-1
end
function setNameTagVisible(id,show)
local want=show and true or false
if nameTagSent[id]==want then return true end
local okC,connected=pcall(sampIsPlayerConnected,id)
if not okC or not connected then return false end
local okS,streamed=pcall(sampGetCharHandleBySampPlayerId,id)
if not okS or not streamed then return false end
local okN,bs=pcall(raknetNewBitStream)
if not okN or not bs then return false end
emulatingNameTag=true
local okSend=pcall(function()
raknetBitStreamWriteInt16(bs,id)
raknetBitStreamWriteBool(bs,want)
raknetEmulRpcReceiveBitStream(80,bs)
end)
emulatingNameTag=false
pcall(raknetDeleteBitStream,bs)
if okSend then nameTagSent[id]=want end
return okSend
end
srvTag={}
emulatingNameTag=false
function serverNameTagVisible(id)
return srvTag[id]~=false
end
addEventHandler('onReceiveRpc',function(rpcId,bs)
if emulatingNameTag or not bs then return end
if rpcId==139 then
srvTag={};nameTagSent={}
return
end
if rpcId~=80 and rpcId~=137 and rpcId~=138 then return end
local okO,start=pcall(raknetBitStreamGetReadOffset,bs)
if not okO or start==nil then return end
pcall(function()
local id=raknetBitStreamReadInt16(bs)
if rpcId==80 then
srvTag[id]=raknetBitStreamReadInt8(bs)~=0
else
srvTag[id]=nil
end
nameTagSent[id]=nil
end)
bsSetOffset(bs,start)
end)
function applyNameTagState(forceRestore)
if not isSampAvailable()then return end
local myId=getNameTagLocalId()
local ids={}
if forceRestore then
local okMax,maxId=pcall(sampGetMaxPlayerId,false)
if not okMax or type(maxId)~='number'then return end
for id=0,maxId do ids[#ids+1]=id end
else
for _,ped in pairs(getAllChars())do
local ok,id=sampGetPlayerIdByCharHandle(ped)
if ok then ids[#ids+1]=id end
end
end
if hideAllNameTags[0]then
for _,id in ipairs(ids)do
if id~=myId then setNameTagVisible(id,false)end
end
elseif forceRestore then
for _,id in ipairs(ids)do
if id~=myId then setNameTagVisible(id,serverNameTagVisible(id))end
end
end
end
function processNameTags()
if not enabled[0]or not hideAllNameTags[0]then return end
local now=os.clock()
if(now-nameTagLastApply)<0.5 then return end
nameTagLastApply=now
if(now-nameTagSentReset)>10.0 then nameTagSent={};nameTagSentReset=now end
applyNameTagState(false)
end
function toggleAllNameTags()
hideAllNameTags[0]=not hideAllNameTags[0]
applyNameTagState(not hideAllNameTags[0])
markDirty()
msg(hideAllNameTags[0]and'Ники и ID всех игроков скрыты'or'Ники и ID всех игроков показаны')
end
function restoreNameTags()
if not isSampAvailable()then return end
local old=hideAllNameTags[0]
hideAllNameTags[0]=false
local okMax,maxId=pcall(sampGetMaxPlayerId,false)
if okMax and type(maxId)=='number'then
local myId=getNameTagLocalId()
for id=0,maxId do
if id~=myId then setNameTagVisible(id,serverNameTagVisible(id))end
end
end
hideAllNameTags[0]=old
end
function bsSetOffset(bs,off)
if bs and off~=nil then pcall(raknetBitStreamSetReadOffset,bs,off)end
end
function packet155Blocked(bs,start)
local ok,res=pcall(function()
raknetBitStreamSetReadOffset(bs,start)
raknetBitStreamIgnoreBits(bs,8)
raknetBitStreamReadInt8(bs)
local playerId=raknetBitStreamReadInt16(bs)
raknetBitStreamReadInt32(bs)
local create=raknetBitStreamReadBool(bs)
if not create then return false end
local modelId=raknetBitStreamReadInt32(bs)
return acsBlockedByMode(playerId,modelId)
end)
return ok and res or false
end
function onReceivePacket(id,bs)
if id~=220 or not bs then return true end
local okO,start=pcall(raknetBitStreamGetReadOffset,bs)
if not okO or start==nil then return true end
local ok,ptype=pcall(function()
raknetBitStreamSetReadOffset(bs,start)
raknetBitStreamIgnoreBits(bs,8)
return raknetBitStreamReadInt8(bs)
end)
local block=false
if ok and enabled[0]then
if ptype==155 and(acsMine[0]or acsOther[0])and not(HH.AC and HH.AC.busy)then
block=packet155Blocked(bs,start)
end
end
bsSetOffset(bs,start)
if block then return false end
return true
end
guardList,guardOrig,guardScanAt={},{},0
function guardSetPos(h,x,y,z)
local pointer=getCharPointer(h)
if not pointer or pointer==0 then return end
local m=getStructElement(pointer,0x14,4,false)
if not m or m==0 then return end
setStructFloatElement(m,0x30,x,false)
setStructFloatElement(m,0x34,y,false)
setStructFloatElement(m,0x38,z,false)
end
function restoreGuards()
for h,o in pairs(guardOrig)do
if doesCharExist(h)then
guardSetPos(h,o.x,o.y,o.z)
setCharCollision(h,true)
end
end
guardOrig,guardList={},{}
end
function processGuards()
if not(enabled[0]and hideGuards[0])then
if next(guardOrig)then restoreGuards()end
return
end
local ped=PLAYER_PED
if not ped or not doesCharExist(ped)then return end
local px,py,pz=getCharCoordinates(ped)
if not px then return end
local now=os.clock()
if(now-guardScanAt)>=0.5 then
guardScanAt=now
for h in pairs(guardOrig)do
if not doesCharExist(h)then guardOrig[h]=nil end
end
local list={}
for _,v in pairs(getAllChars())do
if v~=ped and doesCharExist(v)and not isCharInAnyCar(v)then
local ok=sampGetPlayerIdByCharHandle(v)
if not ok then list[#list+1]=v end
end
end
guardList=list
end
local offsetTp=0
for _,v in ipairs(guardList)do
if doesCharExist(v)then
offsetTp=offsetTp+2
if not guardOrig[v]then
local gx,gy,gz=getCharCoordinates(v)
if gx then
guardOrig[v]={x=gx,y=gy,z=gz}
setCharCollision(v,false)
end
end
if guardOrig[v]then guardSetPos(v,px+offsetTp,py,pz+1000)end
end
end
end
alWorking=false
alLastPos={x=1355.4,y=431.5,z=21.0,rot=0.0,car=false}
alVehicleData={}
alScanTimer=0
alLastRecover=0
alLastTick=0
alLastRefresh={}
function isNaN(v)return type(v)=='number'and v~=v end
function alCloneVehicle(data)
if not data then return nil end
local c={
type=data.type or 0,
position={x=data.position and data.position.x or 0,
y=data.position and data.position.y or 0,
z=data.position and data.position.z or 0},
rotation=data.rotation or 0,
bodyColor1=data.bodyColor1 or 1,bodyColor2=data.bodyColor2 or 1,
health=data.health or 1000,interiorId=data.interiorId or 0,
doorDamageStatus=data.doorDamageStatus or 0,panelDamageStatus=data.panelDamageStatus or 0,
lightDamageStatus=data.lightDamageStatus or 0,tireDamageStatus=data.tireDamageStatus or 0,
addSiren=data.addSiren or 0,modSlots={},paintJob=data.paintJob or 0,
interiorColor1=data.interiorColor1 or 0,interiorColor2=data.interiorColor2 or 0,
}
for i=1,14 do c.modSlots[i]=data.modSlots and data.modSlots[i]or 0 end
return c
end
function alUpdateLastPos()
if alWorking then return end
local ped=PLAYER_PED
if not ped or not doesCharExist(ped)then return end
local x,y,z
local inCar=isCharInAnyCar(ped)
if inCar then
local car=storeCarCharIsInNoSave(ped)
if car and doesVehicleExist(car)then x,y,z=getCarCoordinates(car)end
else
x,y,z=getCharCoordinates(ped)
end
if x==nil or y==nil or z==nil then return end
if isNaN(x)or isNaN(y)or isNaN(z)then
local now=os.clock()
if now-alLastRecover>=2 then
alLastRecover=now
lua_thread.create(alRecover)
printStringNow('Anti-Loading activated',3000)
end
return
end
local rot=getCharHeading(ped)
if isNaN(rot)then rot=0.0 end
alLastPos={x=x,y=y,z=z,rot=rot,car=inCar}
end
function alEmulCarUnload(id)
local bs=raknetNewBitStream()
if not bs then return end
raknetBitStreamWriteInt16(bs,id)
raknetEmulRpcReceiveBitStream(165,bs)
raknetDeleteBitStream(bs)
end
function alEmulCarLoad(id,d)
if not id or not d then return end
if isNaN(d.position.x)or isNaN(d.position.y)or isNaN(d.position.z)then
d.position={x=alLastPos.x,y=alLastPos.y,z=alLastPos.z}
end
local bs=raknetNewBitStream()
if not bs then return end
raknetBitStreamWriteInt16(bs,id)
raknetBitStreamWriteInt32(bs,d.type)
raknetBitStreamWriteFloat(bs,d.position.x)
raknetBitStreamWriteFloat(bs,d.position.y)
raknetBitStreamWriteFloat(bs,d.position.z)
raknetBitStreamWriteFloat(bs,d.rotation)
raknetBitStreamWriteInt8(bs,d.bodyColor1)
raknetBitStreamWriteInt8(bs,d.bodyColor2)
raknetBitStreamWriteFloat(bs,d.health)
raknetBitStreamWriteInt8(bs,d.interiorId)
raknetBitStreamWriteInt32(bs,d.doorDamageStatus)
raknetBitStreamWriteInt32(bs,d.panelDamageStatus)
raknetBitStreamWriteInt8(bs,d.lightDamageStatus)
raknetBitStreamWriteInt8(bs,d.tireDamageStatus)
raknetBitStreamWriteInt8(bs,d.addSiren)
for i=1,14 do raknetBitStreamWriteInt8(bs,d.modSlots[i]or 0)end
raknetBitStreamWriteInt8(bs,d.paintJob)
raknetBitStreamWriteInt8(bs,d.interiorColor1)
raknetBitStreamWriteInt8(bs,d.interiorColor2)
raknetEmulRpcReceiveBitStream(164,bs)
raknetDeleteBitStream(bs)
end
function alEmulSpawn(rpc,x,y,z,rot,withClass)
if isNaN(rot)then rot=0 end
local bs=raknetNewBitStream()
if not bs then return end
raknetBitStreamWriteInt8(bs,1)
if withClass then raknetBitStreamWriteInt8(bs,1)end
raknetBitStreamWriteInt32(bs,getCharModel(PLAYER_PED))
raknetBitStreamWriteInt8(bs,0)
raknetBitStreamWriteFloat(bs,x)
raknetBitStreamWriteFloat(bs,y)
raknetBitStreamWriteFloat(bs,z)
raknetBitStreamWriteFloat(bs,rot)
for _=1,6 do raknetBitStreamWriteInt32(bs,0)end
raknetEmulRpcReceiveBitStream(rpc,bs)
raknetDeleteBitStream(bs)
end
function alEmulSpawnReceive(success)
local bs=raknetNewBitStream()
if not bs then return end
raknetBitStreamWriteInt8(bs,success and 1 or 0)
raknetEmulRpcReceiveBitStream(129,bs)
raknetDeleteBitStream(bs)
end
function alRecover()
if alWorking then return end
local ped=PLAYER_PED
if not ped or not doesCharExist(ped)then return end
alWorking=true
local status=pcall(function()
local vehId,vehData=nil,nil
if alLastPos.car and isCharInAnyCar(ped)then
local vh=storeCarCharIsInNoSave(ped)
if vh and doesVehicleExist(vh)then
local ok,vid=sampGetVehicleIdByCarHandle(vh)
if ok and vid then vehId=vid;vehData=alVehicleData[vid]end
end
end
clearCharTasksImmediately(ped)
restoreCameraJumpcut()
if alLastPos.car then
if vehId then alEmulCarUnload(vehId)end
requestModel(402)
loadAllModelsNow()
local magic=createCar(402,alLastPos.x,alLastPos.y,alLastPos.z)
if magic and doesVehicleExist(magic)then
taskWarpCharIntoCarAsDriver(ped,magic)
restoreCameraJumpcut()
wait(0)
clearCharTasksImmediately(ped)
restoreCameraJumpcut()
deleteCar(magic)
end
if vehId and vehData then alEmulCarLoad(vehId,vehData)end
end
alEmulSpawn(68,alLastPos.x,alLastPos.y,alLastPos.z,alLastPos.rot,false)
alEmulSpawn(128,alLastPos.x,alLastPos.y,alLastPos.z,alLastPos.rot,true)
alEmulSpawnReceive(true)
sampSpawnPlayer()
restoreCameraJumpcut()
wait(1000)
restoreCameraJumpcut()
setRadarZoom(0)
end)
alWorking=false
if not status then printStringNow('Anti-Loading error',3000)end
end
function alRefreshVehicle(vehicleId)
if alWorking or not vehicleId or not alVehicleData[vehicleId]then return end
local now=os.clock()
if alLastRefresh[vehicleId]and now-alLastRefresh[vehicleId]<1.5 then return end
alLastRefresh[vehicleId]=now
local data=alCloneVehicle(alVehicleData[vehicleId])
if not data then return end
lua_thread.create(function(id,d)
alEmulCarUnload(id)
wait(100)
alEmulCarLoad(id,d)
end,vehicleId,data)
end
function alCheckVehicles()
if alWorking then return end
alScanTimer=alScanTimer+1
if alScanTimer<2 then return end
alScanTimer=0
local vehicles=getAllVehicles()
if not vehicles then return end
for _,h in pairs(vehicles)do
if h and doesVehicleExist(h)then
local x,y,z=getCarCoordinates(h)
if isNaN(x)or isNaN(y)or isNaN(z)then
local ok,vid=sampGetVehicleIdByCarHandle(h)
if ok and vid then alRefreshVehicle(vid)end
end
end
end
end
function sampev.onVehicleStreamIn(vehicleId,data)
if vehicleId and data then alVehicleData[vehicleId]=alCloneVehicle(data)end
return true
end
function sampev.onVehicleStreamOut(vehicleId)
if vehicleId then alVehicleData[vehicleId]=nil;alLastRefresh[vehicleId]=nil end
return true
end
function sampev.onVehicleSync(playerId,vehicleId,data)
local saved=vehicleId and alVehicleData[vehicleId]
if saved and data and data.position
and not isNaN(data.position.x)and not isNaN(data.position.y)and not isNaN(data.position.z)then
saved.position.x,saved.position.y,saved.position.z=data.position.x,data.position.y,data.position.z
end
return true
end
function onSendPacket(id,bs,priority,reliability,channel)
if alWorking then return false end
return true
end
function onSendRpc(id,bs,priority,reliability,orderingChannel,shiftTs)
if alWorking then return false end
return true
end
function sampev.onPlayerStreamOut(playerId)
nameTagSent[playerId]=nil
acsList[playerId]=nil
end
function applyAll()
applyShadows()
applyFx()
applyFrameDelay()
applyVegetation()
applyVisibility()
applyPostfx()
applyPointLight()
rebuildObjSet()
end
function restoreAll()
restoreAllPatches()
applyVegetation(true)
restoreObjects()
restoreGuards()
objectsAddAll(nil)
acsAppliedMine,acsAppliedOther=false,false
restoreNameTags()
end
function setEnabled(state)
enabled[0]=state and true or false
if enabled[0]then
applyAll()
applyNameTagState(false)
else
restoreAll()
end
end
lastTick=0
lastObjTick=0
acsAppliedMine,acsAppliedOther=false,false
function syncAcs()
local wantMine=(enabled[0]and acsMine[0])and true or false
local wantOther=(enabled[0]and acsOther[0])and true or false
if wantMine==acsAppliedMine and wantOther==acsAppliedOther then return end
local myId=getMyId()
if myId==nil and wantMine~=acsAppliedMine then return end
for pid in pairs(acsList)do
local want
if pid==myId then want=wantMine else want=wantOther end
if want then objectsRemoveAll(pid)else objectsAddAll(pid)end
end
acsAppliedMine,acsAppliedOther=wantMine,wantOther
end
function processPlayers()
local ped=PLAYER_PED
if not ped or not doesCharExist(ped)then return end
if not enabled[0]then return end
syncAcs()
end
end
setfenv(chunk,env)
local ok,err=pcall(chunk)
if ok then
HH.FPS.env,HH.FPS.ok=env,true
else
print('[HirotoHelper] FPS UP не загрузился: '..tostring(err))
end
end
HH.TUN={cars={},links={},hidden={},queue={},models={},parts=0,objects=0,soon=false,nextScan=0}
function HH.TUN.setup()
local TN=HH.TUN
local A_UPGRADES,A_FLAGS,A_MODEL,A_TYPE,A_ATTACHED=0x43A,0x1C,0x22,0x36,0xFC
local R_OBJ_ADD,R_OBJ_DEL,R_MOD_DEL,R_SCM,R_INIT,R_VEH_ADD,R_VEH_DEL=44,47,57,96,139,164,165
local EV_PAINT,EV_MOD=1,2
local AZ_LIGHTS,AZ_STROBE=193,209
local NONE,TRIES=65535,5
local WHEELS={[1025]=true,[1096]=true,[1097]=true,[1098]=true}
for m=1073,1085 do WHEELS[m]=true end
local FUNC={[1008]=true,[1009]=true,[1010]=true,[1086]=true,[1087]=true}
local function kindOf(model)return WHEELS[model]and'wheels'or FUNC[model]and'func'or'parts'end
local function peek8(a)return readMemory(a,1,false)end
local function peek32(a)return readMemory(a,4,false)end
local function peek16(a)
local v=readMemory(a,2,false)%65536
return v>=32768 and v-65536 or v
end
TN.ok=true
for _,n in ipairs({'removeVehicleMod','addVehicleMod','requestVehicleMod','hasVehicleModLoaded',
'markVehicleModAsNoLongerNeeded','getCurrentVehiclePaintjob','giveVehiclePaintjob'})do
if type(_G[n])~='function'then TN.ok=false end
end
function TN.active()
return TN.ok and HH.FPS.ok and HH.FPS.env.enabled[0]and HH.FPS.env.tun.on[0]or false
end
local function want(kind,id)
local t=HH.FPS.env.tun
return TN.active()and t[kind][0]and(t.mine[0]or id~=TN.ownId)
end
local function rec(id)
local c=TN.cars[id]
if not c then c={mods={},fail={}};TN.cars[id]=c end
return c
end
function TN.keepSet()
local set={}
for _,m in ipairs(HH.FPS.env.tunKeep)do set[tonumber(m)or 0]=true end
return set
end
function TN.keepToggle(model)
local list=HH.FPS.env.tunKeep
for i=#list,1,-1 do
if tonumber(list[i])==model then table.remove(list,i);model=nil end
end
if model then list[#list+1]=tostring(model)end
TN.soon=true
HH.FPS.env.markDirty()
end
local function rd(bs,read,off)raknetBitStreamSetReadOffset(bs,off*8);return read(bs)end
local function rd8(bs,off)return rd(bs,raknetBitStreamReadInt8,off)%256 end
local function rd16(bs,off)return rd(bs,raknetBitStreamReadInt16,off)%65536 end
local function rd32(bs,off)return rd(bs,raknetBitStreamReadInt32,off)end
local function zero(bs,off,bits)
raknetBitStreamSetWriteOffset(bs,off*8)
raknetBitStreamWriteInt8(bs,0)
raknetBitStreamSetWriteOffset(bs,bits)
end
local rpc={}
rpc[R_VEH_ADD]=function(bs,bits)
if bits<55*8 then return end
local id=rd16(bs,0)
local old=TN.cars[id]
local lights,strobe=old and old.lights,old and old.strobe
if not TN.active()then
TN.cars[id]=(lights or strobe)and{mods={},fail={},lights=lights,strobe=strobe}or nil
if lights or strobe then TN.soon=true end
return
end
local c={mods={},fail={},lights=lights,strobe=strobe}
TN.cars[id]=c
for i=40,53 do
local b=rd8(bs,i)
if b>0 and want(kindOf(1000+b),id)then c.mods[1000+b]=true;zero(bs,i,bits)end
end
local paint=rd8(bs,54)
if paint>0 and want('paint',id)then c.paint=paint-1;zero(bs,54,bits)end
TN.soon=true
end
rpc[R_VEH_DEL]=function(bs)
local id=rd16(bs,0)
local c=TN.cars[id]
if c then c.mods,c.paint,c.fail={},nil,{}end
for i=#TN.queue,1,-1 do if TN.queue[i].id==id then table.remove(TN.queue,i)end end
end
rpc[R_SCM]=function(bs,bits)
if bits<14*8 or not TN.active()then return end
local event,id,arg=rd32(bs,2),rd32(bs,6),rd32(bs,10)
if event==EV_MOD and want(kindOf(arg),id)then
rec(id).mods[arg]=true
return false
elseif event==EV_PAINT and want('paint',id)then
rec(id).paint=arg>=0 and arg<3 and arg or nil
return false
end
TN.soon=true
end
rpc[R_MOD_DEL]=function(bs)
local c,model=TN.cars[rd16(bs,0)],rd16(bs,2)
if c and c.mods[model]then c.mods[model]=nil;return false end
end
rpc[R_OBJ_ADD]=function(bs,bits)
if bits<39*8 then return end
local id,veh,obj=rd16(bs,0),rd16(bs,35),rd16(bs,37)
TN.links[id]=veh~=NONE and{veh=veh}or obj~=NONE and{obj=obj}or nil
if TN.links[id]and TN.active()then TN.soon=true end
end
rpc[R_OBJ_DEL]=function(bs)TN.links[rd16(bs,0)]=nil end
rpc[R_INIT]=function()TN.cars,TN.links,TN.queue={},{},{}end
if TN.ok then
addEventHandler('onReceiveRpc',function(id,bs)
local fn=rpc[id]
if not fn or not bs then return end
local res=HH.safe(fn,bs,raknetBitStreamGetNumberOfBitsUsed(bs))
raknetBitStreamResetReadPointer(bs)
if res==false then return false end
end)
addEventHandler('onReceivePacket',function(id,bs)
if id~=220 or not bs or TN.emul or not TN.active()then return end
local res=HH.safe(function()
local n=math.floor(raknetBitStreamGetNumberOfBitsUsed(bs)/8)
if n<4 then return end
local kind=rd8(bs,1)
if kind~=AZ_LIGHTS and kind~=AZ_STROBE then return end
local veh=rd16(bs,2)
if not want('lights',veh)then return end
local bytes={}
for i=1,n-1 do bytes[i]=rd8(bs,i)end
rec(veh)[kind==AZ_LIGHTS and'lights'or'strobe']=bytes
return false
end)
raknetBitStreamResetReadPointer(bs)
if res==false then return false end
end)
end
local function resend(bytes)
if not bytes then return end
local bs=raknetNewBitStream()
for _,b in ipairs(bytes)do raknetBitStreamWriteInt8(bs,b)end
TN.emul=true
pcall(raknetEmulPacketReceiveBitStream,220,bs)
TN.emul=false
raknetDeleteBitStream(bs)
end
local function scanCar(car,id)
local ptr=getCarPointer(car)
if not ptr or ptr==0 then return end
local c=TN.cars[id]
if not c then
if not TN.active()then return end
c=rec(id)
end
for i=0,14 do
local model=peek16(ptr+A_UPGRADES+i*2)
if model>0 and want(kindOf(model),id)and(c.fail[model]or 0)<TRIES then
removeVehicleMod(car,model)
c.mods[model]=true
c.fail[model]=(c.fail[model]or 0)+1
end
end
if want('paint',id)then
local p=getCurrentVehiclePaintjob(car)
if p and p>=0 and(c.fail.paint or 0)<TRIES then
giveVehiclePaintjob(car,-1)
c.paint=p
c.fail.paint=(c.fail.paint or 0)+1
end
end
for model in pairs(c.mods)do
if want(kindOf(model),id)then
TN.parts=TN.parts+1
else
c.mods[model],c.fail[model]=nil,nil
TN.queue[#TN.queue+1]={id=id,model=model}
end
end
if c.paint then
if want('paint',id)then
TN.parts=TN.parts+1
else
giveVehiclePaintjob(car,c.paint)
c.paint,c.fail.paint=nil,nil
end
end
if(c.lights or c.strobe)and not want('lights',id)then
resend(c.lights);resend(c.strobe)
c.lights,c.strobe=nil,nil
end
end
local function restoreTick()
local now=os.clock()
for i=#TN.queue,1,-1 do
local q=TN.queue[i]
local ok,car=sampGetCarHandleBySampVehicleId(q.id)
if not ok or not doesVehicleExist(car)then
table.remove(TN.queue,i)
elseif not q.at then
q.at=now
requestVehicleMod(q.model)
elseif hasVehicleModLoaded(q.model)then
if want(kindOf(q.model),q.id)then rec(q.id).mods[q.model]=true else addVehicleMod(car,q.model)end
markVehicleModAsNoLongerNeeded(q.model)
table.remove(TN.queue,i)
elseif now-q.at>10 then
table.remove(TN.queue,i)
end
end
end
local function carOfObject(obj,ptr)
local p=peek32(ptr+A_ATTACHED)
for _=1,4 do
if not p or p==0 then break end
local t=peek8(p+A_TYPE)%8
if t==2 then
local ok,id=sampGetVehicleIdByCarHandle(getVehiclePointerHandle(p))
return ok and id or-1
elseif t~=4 then
break
end
p=peek32(p+A_ATTACHED)
end
local sid=sampGetObjectSampIdByHandle(obj)
local link=sid and sid>=0 and TN.links[sid]
for _=1,4 do
if not link then return nil end
if link.veh then return link.veh end
link=TN.links[link.obj]
end
end
local function scanObjects()
local alive,models,keep={},{},TN.keepSet()
for _,obj in ipairs(getAllObjects())do
local ptr=getObjectPointer(obj)
if ptr and ptr~=0 then
local id=carOfObject(obj,ptr)
if id then
local model=peek16(ptr+A_MODEL)
local visible=math.floor(peek32(ptr+A_FLAGS)/128)%2==1
if visible or TN.hidden[obj]then models[model]=(models[model]or 0)+1 end
if want('objects',id)and not keep[model]then
if visible then setObjectVisible(obj,false);TN.hidden[obj]=model end
if TN.hidden[obj]then alive[obj]=true;TN.objects=TN.objects+1 end
end
end
if TN.hidden[obj]and not alive[obj]then setObjectVisible(obj,true)end
end
end
for obj in pairs(TN.hidden)do if not alive[obj]then TN.hidden[obj]=nil end end
TN.models=models
end
local function scan()
TN.ownId=nil
if doesCharExist(PLAYER_PED)and isCharInAnyCar(PLAYER_PED)then
local ok,id=sampGetVehicleIdByCarHandle(storeCarCharIsInNoSave(PLAYER_PED))
if ok then TN.ownId=id end
end
TN.parts,TN.objects=0,0
for _,car in ipairs(getAllVehicles())do
local ok,id=sampGetVehicleIdByCarHandle(car)
if ok and id then HH.safe(scanCar,car,id)end
end
HH.safe(scanObjects)
end
function TN.tick()
if not TN.ok or not HH.FPS.ok then return end
local on,now=TN.active(),os.clock()
if on~=TN.was then
if on or TN.was then TN.soon=true end
TN.was=on
end
if TN.soon or(on and now>=TN.nextScan)then
TN.soon,TN.nextScan=false,now+0.25
scan()
end
if#TN.queue>0 then restoreTick()end
end
function TN.toggle()
local E=HH.FPS.env
E.tun.on[0]=not E.tun.on[0]
E.markDirty()
if not E.enabled[0]then
HH.msg('Функция «FPS UP» выключена. Включи её, чтобы скрывать тюнинг.')
else
HH.msg(E.tun.on[0]and'Тюнинг на машинах скрыт'or'Тюнинг на машинах показан')
end
end
function TN.shutdown()
if not TN.ok then return end
for obj in pairs(TN.hidden)do if doesObjectExist(obj)then setObjectVisible(obj,true)end end
local list={}
local function add(car,model)list[#list+1]={car,model};requestVehicleMod(model)end
for _,q in ipairs(TN.queue)do
local ok,car=sampGetCarHandleBySampVehicleId(q.id)
if ok and doesVehicleExist(car)then add(car,q.model)end
end
for id,c in pairs(TN.cars)do
local ok,car=sampGetCarHandleBySampVehicleId(id)
if ok and doesVehicleExist(car)then
if c.paint then giveVehiclePaintjob(car,c.paint)end
for m in pairs(c.mods)do add(car,m)end
resend(c.lights);resend(c.strobe)
end
end
if#list==0 then return end
loadAllModelsNow()
for _,it in ipairs(list)do
if hasVehicleModLoaded(it[2])then addVehicleMod(it[1],it[2])end
end
for _,it in ipairs(list)do markVehicleModAsNoLongerNeeded(it[2])end
end
end
HH.TUN.setup()
HH.MIP={}
function HH.MIP.setup()
local MP,ffi=HH.MIP,HH.ffi
local floor,max,min=math.floor,math.max,math.min
local band,bor,shr=bit.band,bit.bor,bit.rshift
local DXT1,DXT3,DXT5,A8,X8=0x31545844,0x33545844,0x35545844,21,22
MP.FMT={[DXT1]=8,[DXT3]=16,[DXT5]=16,[A8]=4,[X8]=4}
local pr,pg,pb,pa=ffi.new('int[4]'),ffi.new('int[4]'),ffi.new('int[4]'),ffi.new('int[8]')
local function palette(c0,c1,three)
pr[0],pg[0],pb[0]=floor(shr(c0,11)*255/31),floor(band(shr(c0,5),63)*255/63),floor(band(c0,31)*255/31)
pr[1],pg[1],pb[1]=floor(shr(c1,11)*255/31),floor(band(shr(c1,5),63)*255/63),floor(band(c1,31)*255/31)
if three then
pr[2],pg[2],pb[2]=shr(pr[0]+pr[1],1),shr(pg[0]+pg[1],1),shr(pb[0]+pb[1],1)
pr[3],pg[3],pb[3]=0,0,0
else
pr[2],pg[2],pb[2]=floor((2*pr[0]+pr[1])/3),floor((2*pg[0]+pg[1])/3),floor((2*pb[0]+pb[1])/3)
pr[3],pg[3],pb[3]=floor((pr[0]+2*pr[1])/3),floor((pg[0]+2*pg[1])/3),floor((pb[0]+2*pb[1])/3)
end
end
local function alphas(a0,a1)
pa[0],pa[1]=a0,a1
if a0>a1 then
for i=1,6 do pa[i+1]=floor(((7-i)*a0+i*a1)/7)end
else
for i=1,4 do pa[i+1]=floor(((5-i)*a0+i*a1)/5)end
pa[6],pa[7]=0,255
end
end
local function decodeRow(src,at,fmt,out,w,h,by,opaque)
local seen,size=false,MP.FMT[fmt]
for bx=0,max(1,w/4)-1 do
local p=at+bx*size
local c=fmt==DXT1 and p or p+8
local c0,c1=src[c]+src[c+1]*256,src[c+2]+src[c+3]*256
local three=fmt==DXT1 and c0<=c1
palette(c0,c1,three)
if fmt==DXT5 then alphas(src[p],src[p+1])end
for y=0,min(4,h)-1 do
local idx=src[c+4+y]
local o=((by*4+y)*w+bx*4)*4
local ab=0
if fmt==DXT3 then ab=src[p+y*2]+src[p+y*2+1]*256
elseif fmt==DXT5 then
local q=p+2+shr(y,1)*3
ab=shr(src[q]+src[q+1]*256+src[q+2]*65536,band(y,1)*12)
end
for x=0,min(4,w)-1 do
local k=band(shr(idx,x*2),3)
local a=255
if fmt==DXT1 then if three and k==3 and not opaque then a=0 end
elseif fmt==DXT3 then a=band(shr(ab,x*4),15)*17
else a=pa[band(shr(ab,x*3),7)]end
if a<255 then seen=true end
out[o+x*4],out[o+x*4+1],out[o+x*4+2],out[o+x*4+3]=pb[k],pg[k],pr[k],a
end
end
end
return seen
end
local px=ffi.new('int[16]')
local function encodeRow(img,w,h,by,fmt,dst,at,alpha)
local size=MP.FMT[fmt]
for bx=0,max(1,w/4)-1 do
local p=at+bx*size
local c=fmt==DXT1 and p or p+8
local r0,g0,b0,r1,g1,b1=255,255,255,0,0,0
local solid,sr,sg,sb=0,0,0,0
for i=0,15 do
local x,y=min(bx*4+band(i,3),w-1),min(by*4+shr(i,2),h-1)
local o=(y*w+x)*4
px[i]=o
if not alpha or img[o+3]>7 then
local b,g,r=img[o],img[o+1],img[o+2]
solid,sr,sg,sb=solid+1,sr+r,sg+g,sb+b
r0,g0,b0=min(r0,r),min(g0,g),min(b0,b)
r1,g1,b1=max(r1,r),max(g1,g),max(b1,b)
end
end
if solid==0 then r0,g0,b0,r1,g1,b1,solid=0,0,0,0,0,0,1 end
local mr,mg,mb,cr,cb=sr/solid,sg/solid,sb/solid,0,0
for i=0,15 do
local o=px[i]
local dg=img[o+1]-mg
cr,cb=cr+(img[o+2]-mr)*dg,cb+(img[o]-mb)*dg
end
if cr<0 then r0,r1=r1,r0 end
if cb<0 then b0,b1=b1,b0 end
local function pack(r,g,b)return floor(r*31/255+0.5)*2048+floor(g*63/255+0.5)*32+floor(b*31/255+0.5)end
local hi,lo=pack(r1,g1,b1),pack(r0,g0,b0)
if hi<lo then hi,lo=lo,hi end
palette(hi,lo,false)
local dr,dg,db=pr[1]-pr[0],pg[1]-pg[0],pb[1]-pb[0]
local len=dr*dr+dg*dg+db*db
local k=len>0 and 1/len or 0
dst[c],dst[c+1],dst[c+2],dst[c+3]=band(hi,255),shr(hi,8),band(lo,255),shr(lo,8)
for y=0,3 do
local bits=0
for x=0,3 do
local o=px[y*4+x]
local t=((img[o+2]-pr[0])*dr+(img[o+1]-pg[0])*dg+(img[o]-pb[0])*db)*k
local i
if t<1/6 then i=0 elseif t<0.5 then i=2 elseif t<5/6 then i=3 else i=1 end
bits=bits+i*4^x
end
dst[c+4+y]=hi==lo and 0 or bits
end
if fmt==DXT3 then
for i=0,7 do
dst[p+i]=floor(img[px[i*2]+3]/17+0.5)+floor(img[px[i*2+1]+3]/17+0.5)*16
end
elseif fmt==DXT5 then
local a0,a1=0,255
for i=0,15 do local a=img[px[i]+3];a0,a1=max(a0,a),min(a1,a)end
dst[p],dst[p+1]=a0,a1
for half=0,1 do
local bits=0
if a0>a1 then
for i=0,7 do
local s=floor((a0-img[px[half*8+i]+3])*7/(a0-a1)+0.5)
bits=bits+(s==0 and 0 or s==7 and 1 or s+1)*8^i
end
end
local q=p+2+half*3
dst[q],dst[q+1],dst[q+2]=bits%256,floor(bits/256)%256,floor(bits/65536)
end
end
end
end
local bufs={}
local function scratch(name,n)
local b=bufs[name]
if not b or b.n<n then b={n=n,p=ffi.new('uint8_t[?]',n)};bufs[name]=b end
return b.p
end
local function pitch(fmt,w,h)
if fmt==A8 or fmt==X8 then return w*4,h end
return max(1,w/4)*MP.FMT[fmt],max(1,h/4)
end
MP.pitch=pitch
local function build(src,w,h,fmt,opaque)
local raw=fmt==A8 or fmt==X8
local total,lw,lh=0,w,h
while lw>1 or lh>1 do
lw,lh=max(1,lw/2),max(1,lh/2)
local row,n=pitch(fmt,lw,lh)
total=total+row*n
end
local out=ffi.new('uint8_t[?]',total)
local img,alpha=src,fmt==A8
if not raw then
img=scratch('img',w*h*4)
local row,n=pitch(fmt,w,h)
for y=0,n-1 do
if decodeRow(src,y*row,fmt,img,w,h,y,opaque)then alpha=true end
if alpha and fmt==DXT1 then return nil end
coroutine.yield()
end
end
local at,cur=0,img
local half=scratch('half',max(1,w/2)*max(1,h/2)*4)
while w>1 or h>1 do
local w2,h2=max(1,w/2),max(1,h/2)
local mx,sx,sy,my=w>1 and 8 or 4,w>1 and 4 or 0,h>1 and w*4 or 0,h>1 and w*8 or w*4
for y=0,h2-1 do
local o=y*w2*4
for x=0,w2-1 do
local a=y*my+x*mx
local b,c,d=a+sx,a+sy,a+sx+sy
if alpha then
local aa,ab,ac,ad=cur[a+3],cur[b+3],cur[c+3],cur[d+3]
local s=aa+ab+ac+ad
local qa,qb,qc,qd=aa+1,ab+1,ac+1,ad+1
local k=1/(s+4)
for i=0,2 do half[o+i]=(cur[a+i]*qa+cur[b+i]*qb+cur[c+i]*qc+cur[d+i]*qd)*k+0.5 end
half[o+3]=s*0.1625+max(aa,ab,ac,ad)*0.35+0.5
else
for i=0,2 do half[o+i]=(cur[a+i]+cur[b+i]+cur[c+i]+cur[d+i]+2)/4 end
half[o+3]=255
end
o=o+4
end
if y%8==7 then coroutine.yield()end
end
cur,w,h=half,w2,h2
local row,n=pitch(fmt,w,h)
if raw then ffi.copy(out+at,half,row*n)
else
for y=0,n-1 do
encodeRow(half,w,h,y,fmt,out,at+y*row,alpha)
if y%2==1 then coroutine.yield()end
end
end
at=at+row*n
end
return out,total
end
MP.build=build
local memory=HH.memory
pcall(ffi.cdef,'int __stdcall ReadProcessMemory(void*, const void*, void*, unsigned long, unsigned long*);')
pcall(ffi.cdef,'int __stdcall GlobalMemoryStatusEx(void*);')
local POOL,EXT_OFFSET=0xC8800C,0xB4E9E0
local MARK=0xA500
local LINEAR,MIP=2,6
local me=ffi.cast('void*',-1)
local function ptr(v)return v>=0x10000 and v<0xFFFF0000 end
local function peek(addr,buf,n)
return ptr(addr)and ffi.C.ReadProcessMemory(me,ffi.cast('const void*',addr),buf,n,nil)~=0
end
local one=ffi.new('uint32_t[1]')
local function u32at(addr)return peek(addr,one,4)and tonumber(one[0])or 0 end
MP.u32=u32at
local SIG={
[2]='unsigned long(__stdcall*)(uint32_t)',
[3]='long(__stdcall*)(uint32_t, uint32_t*)',
[23]='long(__stdcall*)(uint32_t, unsigned int, unsigned int, unsigned int, unsigned long, uint32_t, uint32_t, uint32_t*, void*)',
[13]='unsigned long(__stdcall*)(uint32_t)',
[17]='long(__stdcall*)(uint32_t, unsigned int, uint32_t*)',
[19]='long(__stdcall*)(uint32_t, unsigned int, int32_t*, const void*, unsigned long)',
[20]='long(__stdcall*)(uint32_t, unsigned int)',
}
pcall(ffi.cdef,'unsigned long __stdcall VirtualQuery(const void*, void*, unsigned long);')
local region=ffi.new('uint32_t[7]')
local function isCode(addr)
local ok,n=pcall(function()return ffi.C.VirtualQuery(ffi.cast('const void*',addr),region,28)end)
return not ok or n~=0 and region[4]==0x1000 and band(region[5],0xF0)~=0
end
local known={}
local function method(obj,i)
local addr=u32at(u32at(obj)+i*4)
if not ptr(addr)or not known[addr]and not isCode(addr)then error('объект Direct3D не читается')end
local m=known[addr]
if not m then m=ffi.cast(SIG[i],addr);known[addr]=m end
return m
end
local function create(like,w,h,fmt)
local out=ffi.new('uint32_t[1]')
if method(like,3)(like,out)<0 or out[0]==0 then return nil end
local dev=tonumber(out[0])
out[0]=0
local hr=method(dev,23)(dev,w,h,0,0,fmt,1,out,nil)
method(dev,2)(dev)
return hr>=0 and out[0]~=0 and tonumber(out[0])or nil
end
local desc,rect=ffi.new('uint32_t[8]'),ffi.new('int32_t[2]')
local function same(d3d,w,h,fmt)
return method(d3d,17)(d3d,0,desc)>=0 and desc[0]==fmt and desc[3]==1 and desc[6]==w and desc[7]==h
end
local function level(d3d,l,w,h,fmt,buf,at,write)
local row,n=pitch(fmt,w,h)
if method(d3d,19)(d3d,l,rect,nil,write and 0 or 0x10)<0 then return false end
local step,bits=rect[0],rect[1]%4294967296
local ok=step>=row and bits~=0
if ok then
local p=ffi.cast('uint8_t*',bits)
for y=0,n-1 do
if write then ffi.copy(p+y*step,buf+at+y*row,row)else ffi.copy(buf+at+y*row,p+y*step,row)end
end
end
method(d3d,20)(d3d,l)
return ok
end
local function hash(buf,n)
local p=ffi.cast('const int32_t*',buf)
local a,b=5381,0
for i=0,n/4-1 do
a=bit.tobit(bit.bxor(bit.rol(a,5),p[i])+0x1E3779B9)
b=bit.tobit(bit.bxor(bit.rol(b,11),a))
end
return a..' '..b
end
local stat,statAt,low=ffi.new('uint32_t[16]'),-10,false
local function roomy()
local now=os.clock()
if now-statAt>1 then
statAt,stat[0]=now,64
local ok,r=pcall(function()return ffi.C.GlobalMemoryStatusEx(stat)end)
low=ok and r~=0 and stat[13]==0 and stat[12]<350*1048576
end
return not low
end
local tb,rb,eb,db=ffi.new('uint32_t[22]'),ffi.new('uint32_t[9]'),ffi.new('uint32_t[7]'),ffi.new('uint32_t[4]')
local pool,objs,flags=ffi.new('uint32_t[3]'),ffi.new('uint32_t[3]'),ffi.new('uint8_t[1]')
local bad,slot,link,dict,guard,skip={},0,0,0,0,0
local cache,cached={},0
local off,job=false,nil
function MP.levels(d3d)
local ok,n=pcall(function()return method(d3d,13)(d3d)end)
return ok and n or 1
end
local function pow2(v)return v>=32 and v<=2048 and band(v,v-1)==0 end
local function reject(c)bad[c.d3d]=c.raster end
local function check(tex)
local raster,filter=tonumber(tb[0]),band(tb[20],255)
if tb[1]~=dict or not ptr(raster)or not peek(raster,rb,36)then return nil end
local w,h,kind,format=tonumber(rb[3]),tonumber(rb[4]),band(rb[8],7),shr(rb[8],24)
local mark=shr(tb[19],16)-MARK
if band(format,0x80)==0 or mark<0 or mark>2 then mark=nil end
if off then
if mark and mark<2 and filter==MIP then memory.setuint8(tex+0x50,LINEAR)end
return nil
end
if band(format,0x60)~=0 then return nil end
if kind~=4 and kind~=0 then return nil end
local ext=raster+u32at(EXT_OFFSET)
if ext==raster or not peek(ext,eb,28)or not ptr(eb[0])then return nil end
if band(shr(eb[2],8),255)~=0 then return nil end
local d3d,fmt=tonumber(eb[0]),tonumber(eb[6])
local c={tex=tex,raster=raster,ext=ext,d3d=d3d,w=w,h=h,fmt=fmt,dict=dict,slot=slot-1,
opaque=fmt==DXT1 and band(eb[2],255)==0}
local good=pow2(w)and pow2(h)and MP.FMT[fmt]and not(MP.FMT[fmt]==4 and w*h>1048576)
if mark then
if mark<2 and filter==LINEAR then memory.setuint8(tex+0x50,MIP)end
return nil
end
if filter<LINEAR or filter>MIP then return nil end
if bad[d3d]==raster then return nil end
c.good,c.filter=good,filter
if not good and MP.levels(d3d)==1 then reject(c);return nil end
return c
end
local function find(deadline)
while true do
while link~=0 do
if link==dict+8 or guard>2000 then link,skip=0,0;break end
local tex=link-8
if not peek(tex,tb,88)then link,skip=0,0;break end
link,guard=tonumber(tb[2]),guard+1
local c=guard>skip and check(tex)
if c then return c end
if guard>skip and HH.hpc()>deadline then return nil end
end
if slot==0 and not(peek(u32at(POOL),pool,12)and pool[2]>0 and pool[2]<200000)then return nil,true end
if slot>=pool[2]then slot=0;return nil,true end
local i=slot
slot=slot+1
if peek(pool[1]+i,flags,1)and flags[0]<128 and peek(pool[0]+i*12,objs,12)and ptr(objs[0])
and peek(objs[0],db,16)and band(db[0],255)==6 then
dict,link,guard=tonumber(objs[0]),tonumber(db[2]),0
else skip=0 end
if HH.hpc()>deadline then return nil end
end
end
local function begin(c)
local levels=method(c.d3d,13)(c.d3d)
local function mark(i)
memory.setuint8(c.raster+0x23,bor(shr(u32at(c.raster+0x20),24),0x80))
memory.setuint8(c.tex+0x4E,i)
memory.setuint8(c.tex+0x4F,shr(MARK,8))
end
c.mark=mark
if levels>1 then
local used=c.filter==MIP
if not used then memory.setuint8(c.tex+0x50,MIP)end
return mark(used and 2 or 1)
end
if not same(c.d3d,c.w,c.h,c.fmt)then
return reject(c)
end
local row,n=pitch(c.fmt,c.w,c.h)
c.size=row*n
c.src=scratch('src',c.size)
if not level(c.d3d,0,c.w,c.h,c.fmt,c.src,0)then return reject(c)end
c.hash=hash(c.src,c.size)
c.key=c.w..'x'..c.h..' '..c.fmt..(c.opaque and' o 'or' ')..c.hash
c.out=cache[c.key]
if c.out==nil then c.co=coroutine.create(build)end
return true
end
local function alive(c)
if not(peek(pool[0]+c.slot*12,objs,12)and objs[0]==c.dict and peek(c.tex,tb,88)and tb[0]==c.raster and tb[1]==c.dict and peek(c.ext,eb,28)and eb[0]==c.d3d)then return false end
if not c.slow then return true end
local now=scratch('now',c.size)
return same(c.d3d,c.w,c.h,c.fmt)and level(c.d3d,0,c.w,c.h,c.fmt,now,0)and hash(now,c.size)==c.hash
end
local function finish(c)
if not alive(c)then return end
local d3d,n=create(c.d3d,c.w,c.h,c.fmt),1
if not d3d then low=true;statAt=os.clock()+10;return end
local w,h,at=c.w,c.h,0
local ok=level(d3d,0,w,h,c.fmt,c.src,0,true)
while ok and(w>1 or h>1)do
w,h=max(1,w/2),max(1,h/2)
ok=level(d3d,n,w,h,c.fmt,c.out,at,true)
local row,lines=pitch(c.fmt,w,h)
at,n=at+row*lines,n+1
end
if not ok or method(d3d,13)(d3d)~=n then
method(d3d,2)(d3d)
return reject(c)
end
memory.setuint32(c.ext,d3d)
memory.setuint8(c.tex+0x50,MIP)
c.mark(0)
method(c.d3d,2)(c.d3d)
end
local function step(c,deadline)
while c.out==nil do
local ok,out,size=coroutine.resume(c.co,c.src,c.w,c.h,c.fmt,c.opaque)
if not ok then error(out,0)end
if coroutine.status(c.co)=='dead'then
c.out=out or false
if cached>24*1048576 then cache,cached={},0 end
cache[c.key],cached=c.out,cached+(size or 0)
elseif HH.hpc()>deadline then c.slow=true;return false end
end
MP.step='замена'
if c.out then finish(c)else reject(c)end
MP.step=nil
return true
end
local nextPass,passes=0,0
local function work()
local on=MP.on
if on~=(MP.was or false)then
MP.was,off,job,slot,link,skip,nextPass=on,not on,nil,0,0,0,0
end
if not on and not off then return end
local deadline=HH.hpc()+0.001
if os.clock()<nextPass then return end
if link~=0 then slot,link,skip=slot-1,0,guard end
repeat
if job then
if not step(job,deadline)then return end
job=nil
elseif on and not roomy()then return
else
local c,over=find(deadline)
if c then
MP.step='чтение'
local ok,go=pcall(begin,c)
if not ok then reject(c)elseif go then job=c end
MP.step=nil
elseif over then
off,nextPass,passes=false,os.clock()+0.5,passes+1
if not job then bufs={}end
if passes%600==0 then bad={}end
return
end
end
until HH.hpc()>deadline
end
for _,f in ipairs({isCode,method,create,same,level,MP.levels,begin,alive,finish})do jit.off(f)end
MP.work=work
end
HH.MIPDEV={}
function HH.MIPDEV.setup()
local MD,MP,ffi=HH.MIPDEV,HH.MIP,HH.ffi
for _,d in ipairs({'void* __stdcall VirtualAlloc(void*, size_t, unsigned long, unsigned long);',
'int __stdcall VirtualProtect(void*, size_t, unsigned long, unsigned long*);'})do pcall(ffi.cdef,d)end
local GET,SET,DEVICE,CAPS=0x7F3550,0x7F3530,0xC97C28,0xC9BF6C
local SSS=69
local T_SET=ffi.typeof('long(__stdcall*)(uint32_t, unsigned long, int, unsigned long)')
local T_GET=ffi.typeof('long(__stdcall*)(uint32_t, unsigned long, int, uint32_t*)')
local peek32=MP.u32
local get,set
function MD.option(on)
if not on and not MD.set then return end
MD.set=on
if not get then get,set=ffi.cast('int(__cdecl*)(void)',GET),ffi.cast('int(__cdecl*)(int)',SET)end
local now=get()
if MD.was==nil then MD.was=now end
local want=on and 1 or MD.was
if(now~=0)~=(want~=0)then set(want)end
end
local CODE='508b44241083f807741683f806743783f808745583f80a746a58ff2514111111ff0500111111837c24140075ecff0504111111833d1011'..
'11110074ddc744241402000000ebd3833d101111110074ca833d2c1111110074c1837c24140275bac744241403000000ebb0ff05081111'..
'11833d101111110074a1a12811111189442414eb96ff050c111111833d10111111007487a12c11111185c00f847affffff89442414e971'..
'ffffff'
local page
local orig
local D
local function prepare()
if page then return end
local p=tonumber(ffi.cast('uintptr_t',ffi.C.VirtualAlloc(nil,4096,0x3000,0x40)))
if p==0 then error('VirtualAlloc')end
local bytes={}
for h in CODE:gmatch('..')do bytes[#bytes+1]=tonumber(h,16)end
local i=1
while i<=#bytes do
if bytes[i+1]==0x11 and bytes[i+2]==0x11 and bytes[i+3]==0x11 and bytes[i]<=0x2C then
local v=p+bytes[i]
for k=0,3 do bytes[i+k]=math.floor(v/256^k)%256 end
i=i+4
else i=i+1 end
end
local out=ffi.cast('uint8_t*',p)
for k=1,#bytes do out[0x100+k-1]=bytes[k]end
D=ffi.cast('uint32_t*',p)
page=p
end
local function device()
local dev=peek32(DEVICE)
return dev>=0x10000 and peek32(dev)>=0x10000 and dev or nil
end
local function slot(dev,i)return peek32(dev)+i*4 end
local old=ffi.new('unsigned long[1]')
local function write(addr,v)
local p=ffi.cast('void*',addr)
if ffi.C.VirtualProtect(p,4,0x40,old)==0 then error('VirtualProtect')end
ffi.cast('uint32_t*',addr)[0]=v
ffi.C.VirtualProtect(p,4,old[0],old)
end
local vtable
local function hook(dev)
local stub,now,vt=page+0x100,peek32(slot(dev,SSS)),peek32(dev)
if vt~=vtable then orig,vtable=nil,vt end
if now==stub or orig and now~=orig then return false end
local first=orig==nil
orig,D[5]=now,now
write(slot(dev,SSS),stub)
return first
end
local function unhook(dev)
if orig and peek32(slot(dev,SSS))==page+0x100 then write(slot(dev,SSS),orig)end
end
local function state(dev,s,t,v)
ffi.cast(T_SET,peek32(slot(dev,SSS)))(dev,s,t,v)
end
local got=ffi.new('uint32_t[1]')
local function read(dev,s,t)
got[0]=0
ffi.cast(T_GET,peek32(slot(dev,68)))(dev,s,t,got)
return got[0]
end
local ONE,applied,at=ffi.new('float[1]'),nil,0
function MD.force(on,sharp,aniso)
local dev=device()
if not dev then return end
if on then
prepare()
D[4]=1
local best=peek32(CAPS)
best=best>=1 and best<=16 and best or 16
ONE[0]=-(sharp or 0)
D[10],D[11]=ffi.cast('uint32_t*',ONE)[0],aniso and best>1 and best or 0
local key=tonumber(D[10])..' '..tonumber(D[11])
if hook(dev)or applied~=key or os.clock()>at then
applied,at=key,os.clock()+1
for s=0,3 do
if aniso then state(dev,s,10,best)end
local now=read(dev,s,6)
if now==2 and aniso then state(dev,s,6,2)elseif now==3 and not aniso then state(dev,s,6,2)end
if read(dev,s,7)==0 then state(dev,s,7,2)end
state(dev,s,8,0)
end
end
elseif page and D[4]==1 then
D[4],applied=0,nil
for s=0,3 do
if read(dev,s,6)==3 then state(dev,s,6,2)end
state(dev,s,7,0);state(dev,s,8,0);state(dev,s,10,1)
end
unhook(dev)
end
end
local T_LOST=ffi.typeof('long(__stdcall*)(uint32_t)')
function MD.ready()
local dev=device()
return dev and ffi.cast(T_LOST,peek32(slot(dev,3)))(dev)==0
end
for _,f in ipairs({MD.option,MD.force,MD.ready,prepare,write,hook,unhook,state,read})do jit.off(f)end
local SHARP,ANISO=0.5,true
local rivalAt,rival=0,false
local function other()
if os.clock()<rivalAt then return rival end
rivalAt,rival=os.clock()+2,false
local ok,list=pcall(function()return script.list()end)
for _,s in ipairs(ok and list or{})do
local okn,name,dead=pcall(function()return s.name,s.dead end)
if okn and not dead and name=='MipFix'then rival=true end
end
return rival
end
function MP.tick()
if MP.dead then return end
MP.on=HH.FPS.ok and HH.FPS.env.enabled[0]and HH.FPS.env.mipFix[0]and not other()or false
if not MP.on and not MP.used then return end
MP.used=true
if not MD.ready()then return end
local ok,err=pcall(MP.work)
if ok then ok,err=pcall(MD.option,MP.on)end
if ok then ok,err=pcall(MD.force,MP.on,SHARP,ANISO)end
if not ok then
MP.dead=true
pcall(MD.option,false)
pcall(MD.force,false)
print('[HirotoHelper] рябь на текстурах: '..tostring(err))
end
end
function MP.shutdown(quitGame)
if quitGame or not MP.used then return end
pcall(MD.option,false)
pcall(MD.force,false)
end
jit.off(MP.tick)
end
HH.MIP.setup()
HH.MIPDEV.setup()
function HH.FPS.init()
if not HH.FPS.ok then return end
local E=HH.FPS.env
E.loadConfig()
local f=HH.feat('fpsup')
E.enabled[0]=f and f.enabled[0]or false
if E.enabled[0]then
E.applyAll()
E.applyNameTagState(false)
end
sampRegisterChatCommand('hnickall',function()E.toggleAllNameTags()end)
sampRegisterChatCommand('tunoff',function()HH.TUN.toggle()end)
end
function HH.FPS.tick()
local E=HH.FPS.env
local now=os.clock()
if(now-E.lastTick)>=0.1 then E.lastTick=now;E.processPlayers()end
if(now-E.lastObjTick)>=1.0 then E.lastObjTick=now;E.processObjects()end
E.processNameTags()
E.processGuards()
if E.antiLoadingOn[0]and E.enabled[0]and(now-E.alLastTick)>=0.25 then
E.alLastTick=now
E.alUpdateLastPos()
E.alCheckVehicles()
end
if E.visOn[0]and E.enabled[0]and(now-E.visLastTick)>=1.0 then
E.visLastTick=now
E.applyVisibilityValues()
end
end
function HH.FPS.shutdown(quitGame)
if not HH.FPS.ok then return end
pcall(HH.FPS.env.saveConfig)
if not quitGame then pcall(HH.FPS.env.restoreAll);pcall(HH.TUN.shutdown)end
end
function onReceivePacket(id,bs)
HH.safe(HH.onRecvPacket,id,bs)
if HH.FPS.ok then return HH.FPS.env.onReceivePacket(id,bs)end
return true
end
function onSendPacket(id,bs,priority,reliability,channel)
HH.safe(HH.onSendPkt,id,bs)
if HH.FPS.ok then return HH.FPS.env.onSendPacket(id,bs,priority,reliability,channel)end
return true
end
function onSendRpc(id,bs,priority,reliability,orderingChannel,shiftTs)
if HH.FPS.ok then return HH.FPS.env.onSendRpc(id,bs,priority,reliability,orderingChannel,shiftTs)end
return true
end
local function featureEnabled(id)
local f=HH.featById[id]
return f~=nil and f.enabled[0]==true
end
HH.HirotoParachuteBusy=false
HH.paraWait=false
HH.paraGot=false
HH.paraDlgId=nil
function HH.HirotoUseParachute()
if HH.HirotoParachuteBusy or sampIsCursorActive()or sampIsChatInputActive()
or sampIsDialogActive()or isPauseMenuActive()then return end
HH.HirotoParachuteBusy=true
HH.paraWait=true
HH.paraGot=false
HH.paraDlgId=nil
lua_thread.create(function()
setVirtualKeyDown(0x32,true)
wait(120)
setVirtualKeyDown(0x32,false)
local timer=0
while not HH.paraGot and timer<1500 do
wait(10)
timer=timer+10
end
if HH.paraGot then
wait(200)
local id=HH.paraDlgId
HH.paraGot=false
if id then pcall(sampSendDialogResponse,id,1,0,'')end
local t2=0
while t2<700 do
wait(50)
t2=t2+50
if HH.paraGot then
HH.paraGot=false
wait(100)
if HH.paraDlgId then pcall(sampSendDialogResponse,HH.paraDlgId,0,0,'')end
elseif sampIsDialogActive()then
local okId,cur=pcall(sampGetCurrentDialogId)
if not okId or cur==id then
pcall(sampCloseCurrentDialogWithButton,0)
end
end
end
end
HH.paraWait=false
HH.paraGot=false
wait(300)
HH.HirotoParachuteBusy=false
end)
end
function HH.paraDialog(id,title,text)
if not HH.paraWait or type(text)~='string'then return false end
if text:find(u8:decode('Моментальное торможение с парашютом'),1,true)then
HH.paraDlgId=id
HH.paraGot=true
return true
end
return false
end
HH.MODS={{0x11,1,'Ctrl'},{0x12,2,'Alt'},{0x10,4,'Shift'}}
HH.modAt={}
function HH.modDown(vk)
local at=HH.modAt[vk]
if isKeyDown(vk)then return true end
if not at then return false end
if os.clock()-at>0.3 then HH.modAt[vk]=nil;return false end
return true
end
function HH.modsNow(skip)
local n=0
for _,m in ipairs(HH.MODS)do if m[1]~=skip and HH.modDown(m[1])then n=n+m[2]end end
return n
end
function HH.modsText(mods,sep)
local s=''
for _,m in ipairs(HH.MODS)do if bit.band(mods or 0,m[2])~=0 then s=s..m[3]..(sep or' + ')end end
return s
end
function HH.bindText(f,sep)
if not f or not f.bindCode then return nil end
return HH.modsText(f.bindMods,sep)..HH.HirotoBindingName(f.bindCode)
end
function HH.ctxOk(f)
if not f.ctx then return true end
local inCar=isCharInAnyCar(PLAYER_PED)
return not((f.ctx=='car'and not inCar)or(f.ctx=='foot'and inCar))
end
function HH.modsFit(f,held)
local need,n=f.bindMods or 0,0
if bit.band(held,need)~=need then return nil end
for _,m in ipairs(HH.MODS)do if bit.band(need,m[2])~=0 then n=n+1 end end
return n
end
function HH.bindBest(code)
local held,best=HH.modsNow(code),0
local function look(f)
if f.bindCode~=code then return end
local n=HH.modsFit(f,held)
if n and n>best then best=n end
end
for _,f in ipairs(HH.features)do if f.bind and f.enabled[0]and HH.ctxOk(f)then look(f)end end
look(HH.menuKey)
return best,held
end
function HH.bindHit(f,best,held)return HH.modsFit(f,held)==best end
local function featureHotkeyCallback(f)
return function()
if not f.enabled[0]or sampIsCursorActive()or sampIsChatInputActive()or sampIsDialogActive()then return end
if not HH.ctxOk(f)then return end
if f.id=='wpline'then
wplineTogglePoint()
elseif f.id=='captrain'then
HH.beginCaptchaTraining()
elseif f.id=='parachute'then
HH.HirotoUseParachute()
elseif f.id=='limit'then
HH.doLimit()
elseif f.id=='fogdist'then
HH.fogToggle()
elseif f.command then
if sampProcessChatInput then sampProcessChatInput(f.command)else sampSendChat(f.command)end
end
end
end
function HH.HirotoBindingName(code)
local names={
[0x01]='ЛКМ',[0x02]='ПКМ',[0x04]='СКМ',
[0x05]='Бок. 1',[0x06]='Бок. 2',
[0x08]='Backspace',[0x09]='Tab',[0x0D]='Enter',
[0x10]='Shift',[0x11]='Ctrl',[0x12]='Alt',
[0x1B]='Esc',[0x20]='Space',[0x21]='PageUp',
[0x22]='PageDown',[0x24]='Home',[0x23]='End',
[0x25]='Left',[0x26]='Up',[0x27]='Right',[0x28]='Down',
[0x2D]='Insert',[0x2E]='Delete',
[0xBA]=';',[0xBB]='=',[0xBC]=',',[0xBD]='-',
[0xBE]='.',[0xBF]='/',[0xC0]='`',
[0xDB]='[',[0xDC]='\\',[0xDD]=']',[0xDE]="'",
[0x70]='F1',[0x71]='F2',[0x72]='F3',[0x73]='F4',
[0x74]='F5',[0x75]='F6',[0x76]='F7',[0x77]='F8',
[0x78]='F9',[0x79]='F10',[0x7A]='F11',[0x7B]='F12',
}
if not code then return'Не назначено'end
code=tonumber(code)
if names[code]then return names[code]end
if code>=0x30 and code<=0x39 then return string.char(code)end
if code>=0x41 and code<=0x5A then return string.char(code)end
return string.format('0x%02X',code)
end
function HH.HirotoClearBinding(f)
if not f then return end
f.bindCode,f.mouseKey,f.mouseDown,f.bindMods=nil,nil,false,0
ini.bindings[f.id]='{}'
ini.bindings[f.id..'_mods']=nil
ini.bindings[f.id..'_mouse']='{}'
ini.bindings[f.id..'_cleared']=true
dirty=true
end
function HH.HirotoSetUnifiedBinding(code,mods)
local f=HH.HirotoBindCapture
mods=mods or 0
if not f then return end
if code==0x1B then
HH.HirotoBindCapture=nil
return
end
if code==0x08 and mods==0 then
HH.HirotoClearBinding(f)
HH.HirotoBindCapture=nil
msg('Бинд «'..f.name..'» удалён.')
return
end
f.bindCode,f.bindMods=tonumber(code),mods
ini.bindings[f.id..'_mods']=mods>0 and mods or nil
f.mouseDown=false
if code==0x05 or code==0x06 then
f.mouseKey=code
ini.bindings[f.id]='{}'
ini.bindings[f.id..'_mouse']=encodeJson({code})
else
f.mouseKey=nil
ini.bindings[f.id]=encodeJson({code})
ini.bindings[f.id..'_mouse']='{}'
end
ini.bindings[f.id..'_cleared']=nil
dirty=true
HH.HirotoBindCapture=nil
HH.menuKeyClash(f)
end
HH.menuKey={id='menu',name='Открытие меню',bindCode=0x71}
function HH.menuKeyLoad()
local f,b=HH.menuKey,ini.bindings
local function code(raw)
if raw==nil or raw==''then return nil end
local ok,v=pcall(decodeJson,tostring(raw or''))
return ok and type(v)=='table'and tonumber(v[1])or nil
end
f.mouseKey=code(b.menu_mouse)
f.bindCode=f.mouseKey or code(b.menu)
f.bindMods=f.bindCode and tonumber(b.menu_mods)or 0
if not f.bindCode and b.menu_cleared~=true then f.bindCode=0x71 end
end
function HH.isTypingKey(code)
return code==0x20 or(code>=0x30 and code<=0x5A)or(code>=0x60 and code<=0x6F)or code>=0xBA
end
function HH.menuToggle(code)
if sampIsChatInputActive()then return end
if HH.isTypingKey(code)and bit.band(HH.menuKey.bindMods or 0,3)==0 and(sampIsDialogActive()or(show and HH.wantText))then return end
setShow(not show)
end
function HH.menuKeyClash(f)
local code=f and f.bindCode
if not code then return end
if f~=HH.menuKey then
if code==HH.menuKey.bindCode and(f.bindMods or 0)==(HH.menuKey.bindMods or 0)then msg('Внимание: на этой же клавише открывается меню хелпера.')end
return
end
for _,o in ipairs(HH.features)do
if o.bind and o.bindCode==code and(o.bindMods or 0)==(f.bindMods or 0)then msg('Внимание: эта клавиша уже занята функцией «'..o.name..'».');return end
end
end
function HH.menuKeyName()return HH.bindText(HH.menuKey)end
local function initFeatureHotkeys()
for _,f in ipairs(HH.features)do
if f.bind then
local storedRaw=ini.bindings[f.id]
local cleared=ini.bindings[f.id..'_cleared']
cleared=(cleared==true or cleared=='true'or cleared==1 or cleared=='1')
local raw=storedRaw
if not raw and f.id=='parachute'then raw=encodeJson({0x4D})end
if not raw and f.id=='captrain'then raw=encodeJson({0x4E})end
raw=raw or'{}'
local ok,key=pcall(decodeJson,raw)
if f.id=='captrain'and not cleared and(not ok or type(key)~='table'or not tonumber(key[1]))then
raw=encodeJson({0x4E})
ok,key=pcall(decodeJson,raw)
ini.bindings[f.id]=raw
dirty=true
end
if ok then
f.bindCode=type(key)=='table'and tonumber(key[1])or tonumber(key)
end
local mouseRaw=ini.bindings[f.id..'_mouse']
if not mouseRaw and f.id=='limit'and not storedRaw then mouseRaw=encodeJson({0x05})end
if mouseRaw then
local mok,mouseKey=pcall(decodeJson,mouseRaw)
if mok then
f.mouseKey=type(mouseKey)=='table'and tonumber(mouseKey[1])or tonumber(mouseKey)
if f.mouseKey then
f.bindCode=f.mouseKey
end
end
elseif f.bindCode==0x05 or f.bindCode==0x06 then
f.mouseKey=f.bindCode
end
f.mouseDown=false
f.bindMods=f.bindCode and tonumber(ini.bindings[f.id..'_mods'])or 0
end
end
end
function HH.bindToggle(f,w,h,prefix)
local active=HH.HirotoBindCapture==f
local label
if active then
local held=HH.modsNow()
label=held>0 and HH.modsText(held)..'...'or'Нажми клавишу'
elseif not f.bindCode then label='Назначить бинд'
elseif(f.bindMods or 0)==0 then label=(f.mouseKey and'Мышь: 'or'Клавиша: ')..HH.HirotoBindingName(f.bindCode)
else label=HH.bindText(f)end
if imgui.CalcTextSize(label).x>w-D(10)then label=label:gsub(' %+ ','+')end
if Button(label,w,h,active and'primary'or'bind',prefix..f.id)then
active=not active
HH.modWait=nil
HH.HirotoBindCapture=active and f or nil
end
if active then HH.bindIdle=0 end
hoverFx(active and'Можно сочетанием: зажми Ctrl, Alt или Shift и нажми клавишу. Backspace - убрать бинд, Esc - отмена'or nil)
return active
end
local function showFeatureBinding(f,p,w,h)
if not f.bind then return end
local old=imgui.GetCursorScreenPos()
local bw,bh=D(156),D(30)
local x=p.x+w-cp()-tgW()-D(10)-bw
local y=p.y+(h-bh)/2
imgui.SetCursorScreenPos(V2(x,y))
HH.bindToggle(f,bw,bh,'bind_')
imgui.SetCursorScreenPos(old)
end
function HH.HirotoPollMouseBindings()
if HH.HirotoBindCapture then
HH.bindIdle=(HH.bindIdle or 0)+1
if HH.bindIdle>30 then HH.HirotoBindCapture=nil end
for _,f in ipairs(HH.features)do f.firePending=false end
return
end
for _,f in ipairs(HH.features)do
if f.firePending then
f.firePending=false
featureHotkeyCallback(f)()
end
end
end
local tabs={
{name='Главная',icon=1,sub='Сводка и быстрый доступ'},
{name='Функции',icon=2,sub='Всё, что можно включить и повесить на клавишу'},
{name='Внешность',icon=8,sub='Скины и аксессуары, их видишь только ты. Открыть сразу: /skins и /acs'},
{name='Реконнект',icon=6,sub='Переподключение и вход на любой сервер'},
{name='Журнал',icon=7,sub='Что поймал, когда и где'},
{name='Настройки',icon=3,sub='Внешний вид меню, темы и работа хелпера'},
{name='О скрипте',icon=5,sub='Обновления, новости и связь с автором'},
}
HH.TAB={home=1,feat=2,look=3,rec=4,jour=5,set=6,about=7}
function HH.go(name,page)
if page then
if name=='set'then HH.setPage=page elseif name=='rec'then HH.rcPage=page elseif name=='jour'then HH.J.page=page
elseif name=='look'then HH.LOOK.page=page elseif name=='feat'then featureGroup=page end
end
goTab(HH.TAB[name])
end
function HH.chips(list,iw)
local dl=imgui.GetWindowDrawList()
local start=imgui.GetCursorScreenPos()
local ph,pd,gp=D(26),D(11),D(7)
local x,y=0,0
for _,name in ipairs(list)do
local ts=imgui.CalcTextSize(name)
local pw=ts.x+pd*2
if x>0 and x+pw>iw then x=0;y=y+ph+gp end
local a=V2(start.x+x,start.y+y)
local b=V2(a.x+pw,a.y+ph)
dl:AddRectFilled(a,b,u32(lerpColor(T.bg,T.accent,0.16),0.9),ph/2)
dl:AddRect(a,b,u32(T.accent,0.38),ph/2,RC_ALL,1)
dl:AddText(V2(a.x+pd,a.y+(ph-ts.y)/2),u32(T.text),name)
x=x+pw+gp
end
imgui.Dummy(V2(iw,y+ph))
end
function HH.sub(text)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local th=imgui.GetTextLineHeight()
dl:AddRectFilled(V2(p.x,p.y+D(2)),V2(p.x+D(3),p.y+th-D(2)),u32(T.accent2),D(2))
imgui.Indent(D(10))
pushText(T.accent2);imgui.Text(text);popText()
imgui.Unindent(D(10))
end
function HH.keyRow(key,desc,iw)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local kw,kh=D(128),D(26)
local ts=imgui.CalcTextSize(key)
local a,b=p,V2(p.x+kw,p.y+kh)
dl:AddRectFilled(a,b,u32(lerpColor(T.bg,T.accent,0.16),0.9),D(7))
dl:AddRect(a,b,u32(T.accent2,0.45),D(7),RC_ALL,1)
dl:AddText(V2(p.x+(kw-ts.x)/2,p.y+(kh-ts.y)/2),u32(T.text),key)
imgui.SetCursorScreenPos(V2(p.x+kw+D(14),p.y+(kh-imgui.GetTextLineHeight())/2))
Dim(desc,iw-kw-D(14))
local h=math.max(kh,imgui.GetItemRectMax().y-p.y)
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(iw,h))
end
function HH.step(n,title,desc,iw)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local d=D(30)
GlowRect(dl,V2(p.x,p.y),V2(p.x+d,p.y+d),T.accent,0.35,d/2,2,D(2))
dl:AddCircleFilled(V2(p.x+d/2,p.y+d/2),d/2,u32(T.accent),24)
local num=tostring(n)
local ts=imgui.CalcTextSize(num)
dl:AddText(V2(p.x+(d-ts.x)/2,p.y+(d-ts.y)/2),u32(WHITE),num)
imgui.Indent(d+D(14))
imgui.Text(title)
Gap(-D(6))
Dim(desc,iw-d-D(14))
imgui.Unindent(d+D(14))
local h=math.max(d,imgui.GetItemRectMax().y-p.y)
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(iw,h))
end
function HH.infoRow(k,v,iw)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local ts=imgui.CalcTextSize(v)
dl:AddText(p,u32(T.dim),k)
dl:AddText(V2(p.x+iw-ts.x,p.y),u32(T.text),v)
imgui.Dummy(V2(iw,imgui.GetTextLineHeight()))
end
function HH.heroTitle(iw)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local tw=GradText(dl,p,'Hiroto Helper',fonts.title,animT,true)
local vt='v'..VERSION
local vs=imgui.CalcTextSize(vt)
local bh=D(24)
local a=V2(p.x+tw+D(14),p.y+D(9))
local b=V2(a.x+vs.x+D(20),a.y+bh)
GradRect(dl,a,b,lerpColor(T.card,T.accent,0.55),lerpColor(T.card,T.accent2,0.55),bh/2,0.95)
dl:AddText(V2(a.x+D(10),a.y+(bh-vs.y)/2),u32(WHITE),vt)
imgui.Dummy(V2(iw,D(40)))
end
local function countFeatures()
local on,total,binds=0,0,0
for _,f in ipairs(HH.features)do
total=total+1
if f.enabled[0]then on=on+1 end
if f.bind and f.bindCode then binds=binds+1 end
end
return on,total,binds
end
local function tabHome(w)
Card('hero',w,0,function(iw)
HH.heroTitle(iw)
Dim('Помощник для Arizona RP: бинды, капча, карта, скины и аксессуары, журнал ловли и виджеты на экране.',iw)
end)
local on,total,binds=countFeatures()
local C,worn=HH.SK.cfg,#HH.AC.cfg.worn
local today,n=os.date('%d.%m.%Y'),0
for _,r in ipairs(HH.J.list)do if r.ok==1 and os.date('%d.%m.%Y',r.t)==today then n=n+1 end end
local th=themes[ini.main.theme]or themes[1]
local tiles={
{'Функции',string.format('%d из %d',on,total),binds>0 and'клавиш назначено: '..binds or'включить и настроить',function()HH.go('feat')end},
{'Внешность',C.skin>=0 and'Скин '..C.skin or'Свой скин',worn>0 and'вещей надето: '..worn or'скины и аксессуары',function()HH.go('look')end},
{'Поймано сегодня',tostring(n),'открыть журнал',function()HH.go('jour',1)end},
{'Тема',th.name,'сменить оформление',function()HH.go('set',2)end},
}
local gap=D(12)
local cw=(w-gap*(#tiles-1))/#tiles
for i,t in ipairs(tiles)do
if i==1 then imgui.SetCursorPosX(D(10))else imgui.SameLine(0,gap)end
local p=imgui.GetCursorScreenPos()
Card('home_t'..i,cw,D(104),function(iw)
Dim(t[1],iw)
Gap(-D(6))
pushFont(fonts.h);imgui.Text(t[2]);popFont(fonts.h)
Gap(-D(6))
pushText(T.accent2);imgui.Text(t[3]);popText()
end)
local c=imgui.GetIO().MouseClickedPos[0]
if imgui.IsMouseReleased(0)and imgui.IsWindowHovered()and imgui.IsMouseHoveringRect(p,V2(p.x+cw,p.y+D(104)))
and c.x>=p.x and c.x<=p.x+cw and c.y>=p.y and c.y<=p.y+D(104)then t[4]()end
end
Card('home_on',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Сейчас работает');popFont(fonts.h)
local names={}
for _,f in ipairs(HH.features)do if f.enabled[0]then names[#names+1]=f.name end end
if#names==0 then Dim('Пока ничего не включено. Открой «Функции» и включи нужное тумблером.',iw)
else HH.chips(names,iw)end
imgui.Dummy(V2(1,D(2)))
if Button('Открыть функции',iw,D(38),'primary','home_feat')then HH.go('feat')end
end)
Card('quick',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Подсказки');popFont(fonts.h)
HH.keyRow('/'..CMD..(HH.menuKeyName()and('  или  '..HH.menuKeyName())or''),'Открыть и закрыть меню. Клавишу можно сменить в «Настройках».',iw)
HH.keyRow('Поиск сверху','Находит функции и разделы по любому слову: «капча», «деньги», «скин».',iw)
HH.keyRow('Бинд','Клавиша, кнопка мыши или сочетание вроде Ctrl + 1. Backspace убирает, Esc отменяет.',iw)
end)
end
HH.fsBuf=imgui.new.char[64]()
function HH.fsMatch(f,words)
if not f._hay then
local src=f.name..' '..f.desc..' '..(f.group or'')..' '..(HH.WORDS[f.id]or'')
local ok,s=pcall(function()return u8:decode(src)end)
f._hay=HH.rlower(ok and s or src)
end
for _,wd in ipairs(words)do
if not f._hay:find(wd,1,true)then return false end
end
return true
end
function HH.featCard(f,w,tag)
local hasGear=HH.modals[f.id]
local rw=tgW()+D(24)
if f.bind then rw=rw+D(166)end
if hasGear then rw=rw+D(40)end
HH.padK=D(12)
Card('f_'..f.id,w,D(66),function(iw,p,h)
pushFont(fonts.h);imgui.Text(f.name);popFont(fonts.h)
Gap(-D(6))
Dim((tag and('['..tag..'] ')or'')..f.desc,iw-rw+D(10))
local tip=(f.enabled[0]and'Выключить «'or'Включить «')..f.name..'»'
if ToggleTR(p,w,'f_'..f.id,f.enabled,p.y+(h-tgH())/2,tip)then
ini.features[f.id]=f.enabled[0];dirty=true
HH.featChanged(f)
end
if f.bind then showFeatureBinding(f,p,w,h)end
if hasGear then HH.gearButton(f,p,w,h)end
end,f.enabled[0])
HH.padK=nil
end
local function tabFeatures(w)
local groups=HH.GROUPS
imgui.SetCursorPosX(D(10))
local gap=D(10)
local bw=(w-gap*(#groups-1))/#groups
for i,g in ipairs(groups)do
if Button(g.name,bw,D(38),i==featureGroup and'primary'or'secondary',
'feature_group_'..i)then
if featureGroup~=i then
featureGroupDir=i>featureGroup and 1 or-1
featureGroup=i
featureGroupAnim=0
contentFade=0
scrollReset=true
end
end
if i<#groups then imgui.SameLine(0,gap)end
end
Gap(D(12))
layoutOffset=(1-featureGroupAnim)*D(28)*featureGroupDir
imgui.SetCursorPosX(D(10)+layoutOffset)
local group,on=groups[featureGroup],0
for _,id in ipairs(group.ids)do if HH.featById[id].enabled[0]then on=on+1 end end
local ck=stagger()
pushA(baseAlpha*ck)
pushFont(fonts.h);imgui.Text(group.name);local hh=imgui.GetTextLineHeight();popFont(fonts.h)
imgui.SameLine(0,D(12))
imgui.SetCursorPosY(imgui.GetCursorPosY()+(hh-imgui.GetTextLineHeight())/2+D(1))
Dim(string.format('%s. Включено %d из %d',group.sub,on,#group.ids))
popA(baseAlpha)
for _,id in ipairs(group.ids)do HH.featCard(HH.featById[id],w)end
layoutOffset=0
end
HH.PLACES={
{'Скины','скин скинченджер внешность одежда персонаж /skins',function()HH.go('look',1)end,'Внешность'},
{'Аксессуары','аксессуары вещи шляпа маска рюкзак крылья нимб плащ чемодан /acs',function()HH.go('look',2)end,'Внешность'},
{'Коллекции аксессуаров','коллекция сет набор легендарный лич друид ведьма медведь фрирен панк масоны всадник мечник',function()HH.go('look',3)end,'Внешность'},
{'Мои сеты','набор сет сохранить вещи аксессуары',function()HH.go('look',4)end,'Внешность'},
{'Серверы','сервер войти ник реконнект переподключиться зайти',function()HH.go('rec',1)end,'Реконнект'},
{'Подключение','пауза попытки команда recc реконнект',function()HH.go('rec',2)end,'Реконнект'},
{'Журнал поимок','журнал поймал дом бизнес заметка капча статистика',function()HH.go('jour',1)end,'Журнал'},
{'Вид меню','анимации космос частицы прозрачность скругление минимализм окно снег',function()HH.go('set',1)end,'Настройки'},
{'Темы','тема цвет акцент оформление зимняя',function()HH.go('set',2)end,'Настройки'},
{'Клавиша меню','клавиша открытия f2 бинд меню',function()HH.go('set',3)end,'Настройки'},
{'Кристалл над игроками','кристалл метка над головой пользователи хелпера онлайн',function()HH.go('set',3)end,'Настройки'},
{'Конфликты скриптов','конфликт совместимость скрипты мешают',function()HH.go('set',3)end,'Настройки'},
{'Обновление','обновить версия обновление новости что нового автор ютуб телеграм',function()HH.go('about')end,'О скрипте'},
}
function HH.fsWords()
if HH.fsBuf[0]==0 then return end
local raw=HH.ffi.string(HH.fsBuf)
if HH.fsRaw~=raw then
local okq,q=pcall(function()return HH.rlower(u8:decode(raw))end)
HH.fsRaw,HH.fsList=raw,{}
for wd in(okq and q or raw:lower()):gmatch('%S+')do table.insert(HH.fsList,wd)end
end
return#HH.fsList>0 and HH.fsList or nil
end
function HH.searchBody(w,words)
local res,places={},{}
for _,f in ipairs(HH.features)do if HH.fsMatch(f,words)then res[#res+1]=f end end
for _,q in ipairs(HH.PLACES)do
q.hay=q.hay or HH.rlower(u8:decode(q[1]..' '..q[2]..' '..q[4]))
local ok=true
for _,wd in ipairs(words)do ok=ok and q.hay:find(wd,1,true)end
if ok then places[#places+1]=q;q.hit=HH.rlower(u8:decode(q[1])):find(words[1],1,true)end
end
imgui.SetCursorPosX(D(10))
pushFont(fonts.h);imgui.Text('Найдено: '..#res+#places);popFont(fonts.h)
if#res+#places==0 then
imgui.SetCursorPosX(D(10))
Dim('Попробуй другое слово, например «капча», «деньги» или «скин».',w)
end
local function place(i,q)
HH.padK=D(12)
Card('fp_'..i,w,D(58),function(iw,p,h)
pushFont(fonts.h);imgui.Text(q[1]);popFont(fonts.h)
Gap(-D(6))
Dim('Раздел «'..q[4]..'»',iw-D(140))
imgui.SetCursorScreenPos(V2(p.x+w-D(132),p.y+(h-D(34))/2))
if Button('Открыть',D(120),D(34),'secondary','fp_go'..i)then q[3]();HH.fsBuf[0]=0 end
end)
HH.padK=nil
end
for i,q in ipairs(places)do if q.hit then place(i,q)end end
for _,f in ipairs(res)do HH.featCard(f,w,f.group)end
for i,q in ipairs(places)do if not q.hit then place(i,q)end end
end
local function resetSettings()
local old,d=ini.main,defMain()
for _,k in ipairs({'theme','custom','winter','ar','ag','ab','welcomed','seenN'})do d[k]=old[k]end
ini.main=d
ui.anim[0],ui.speed[0]=d.anim,d.speed
ui.opacity[0],ui.rounding[0]=d.opacity,d.rounding
ui.particles[0],ui.pcount[0],ui.dim[0]=d.particles,d.pcount,d.dim
ui.minimal[0]=d.minimal
applyMetrics();HH.applyMinimal();dirty=true
end
function HH.applyMinimal()
lowFx=ini.main.minimal==true
fpsAvg,slowT=1/60,0
HH.conPairs=nil
if ini.main.minimal then setThemeInstant()end
end
local function tabSettings(w)
Card('set_min',w,0,function(iw,p)
pushFont(fonts.h);imgui.Text('Режим минимализма');popFont(fonts.h)
Dim('Без частиц и фона, без анимаций, упрощённая отрисовка. Меньше нагрузки на слабых ПК',iw-tgW()-D(12))
if ToggleTR(p,w,'minimal',ui.minimal,nil,'Отключает эффекты меню одним тумблером')then
ini.main.minimal=ui.minimal[0];HH.applyMinimal();dirty=true
end
end,ini.main.minimal)
Card('set_anim',w,0,function(iw,p)
pushFont(fonts.h);imgui.Text('Анимации');popFont(fonts.h)
Dim('Плавное появление, наведение, переходы между вкладками',iw-tgW()-D(12))
if ToggleTR(p,w,'anim',ui.anim,nil,'Выключи, если нужно меньше нагрузки')then
ini.main.anim=ui.anim[0];dirty=true
end
imgui.Dummy(V2(1,D(4)))
if Slider('Скорость анимаций','spd',ui.speed,0.3,3.0,'%.1fx',iw)then
ini.main.speed=ui.speed[0];dirty=true
end
end)
Card('set_space',w,0,function(iw,p)
pushFont(fonts.h);imgui.Text(ini.main.winter and'Снегопад'or'Космос');popFont(fonts.h)
Dim(ini.main.winter and'Падающие снежинки на фоне'or'Звёзды, созвездия и падающие звёзды на фоне',iw-tgW()-D(12))
if ToggleTR(p,w,'particles',ui.particles)then ini.main.particles=ui.particles[0];dirty=true end
imgui.Dummy(V2(1,D(4)))
if Slider('Количество частиц','pc',ui.pcount,20,120,'%.0f',iw)then
ini.main.pcount=ui.pcount[0];dirty=true
end
imgui.Dummy(V2(1,D(2)))
if Slider('Затемнение фона','dim',ui.dim,0.0,0.9,'%.2f',iw)then
ini.main.dim=ui.dim[0];dirty=true
end
end)
Card('set_win',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Окно');popFont(fonts.h)
imgui.Dummy(V2(1,D(2)))
if Slider('Прозрачность окна','opa',ui.opacity,0.5,1.0,'%.2f',iw)then
ini.main.opacity=ui.opacity[0];dirty=true
end
imgui.Dummy(V2(1,D(2)))
if Slider('Скругление углов','rnd',ui.rounding,0,24,'%.0f px',iw)then
ini.main.rounding=ui.rounding[0];applyMetrics();dirty=true
end
end)
imgui.SetCursorPosX(D(10))
local ck=stagger()
pushA(baseAlpha*ck)
local bw=D(260)
local armed=resetArm>0
if Button(armed and'Нажми ещё раз'or'Сбросить вид меню',bw,D(38),'danger','reset')then
if armed then resetArm=0;resetSettings()else resetArm=3 end
end
hoverFx('Сброс не затрагивает тему и акцент')
popA(baseAlpha)
end
local function tabThemes(w)
Card('season',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Оформление');popFont(fonts.h)
Gap(-D(6))
Dim('Цвета ниже работают в обоих оформлениях',iw)
local bw=math.floor((iw-D(12))/2)
local x=imgui.GetCursorPosX()
Gap(D(2))
if HH.seasonTile(1,'Основная','звёзды и космос',bw,D(118),not ini.main.winter,false)and ini.main.winter then
ini.main.winter=false;dirty=true
end
imgui.SameLine(0,D(12))
if HH.seasonTile(2,'Зимняя','снег, сугробы и сосульки',bw,D(118),ini.main.winter,true)and not ini.main.winter then
ini.main.winter=true;dirty=true
end
imgui.SetCursorPosX(x)
if ini.main.minimal then Dim('Включён режим минимализма: оформление видно только по цветам.',iw)end
end)
Card('acc',w,0,function(iw,p)
pushFont(fonts.h);imgui.Text('Свой акцентный цвет');popFont(fonts.h)
Dim('Перекрашивает кнопки, переключатели, ползунки и заголовок',iw-tgW()-D(12))
if ToggleTR(p,w,'custom',ui.custom)then
ini.main.custom=ui.custom[0];setThemeSmooth();dirty=true
end
imgui.Dummy(V2(1,D(2)))
if imgui.ColorEdit3('##acc',ui.accent,imgui.ColorEditFlags.NoInputs)then
ini.main.ar,ini.main.ag,ini.main.ab=ui.accent[0],ui.accent[1],ui.accent[2]
ini.main.custom=true;ui.custom[0]=true
setThemeInstant();dirty=true
end
imgui.SameLine(0,D(10))
Dim('Нажми на квадрат, чтобы выбрать цвет',iw-D(50))
imgui.Dummy(V2(1,D(2)))
if Button('Сбросить акцент',D(160),D(32),'secondary','acc_reset')then
local d=defMain()
ini.main.custom=false
ini.main.ar,ini.main.ag,ini.main.ab=d.ar,d.ag,d.ab
ui.custom[0]=false
ui.accent[0],ui.accent[1],ui.accent[2]=d.ar,d.ag,d.ab
setThemeSmooth();dirty=true
end
end)
local gap=D(10)
local cols=3
local cw,ch=(w-gap*(cols-1))/cols,D(96)
local dl=imgui.GetWindowDrawList()
local r=rad()
for _,grp in ipairs(themes.groups)do
local n=0
for _,th in ipairs(themes)do if th.grp==grp then n=n+1 end end
imgui.SetCursorPosX(D(10))
local hk=stagger()
pushA(baseAlpha*hk)
pushFont(fonts.h);imgui.Text(grp);popFont(fonts.h)
imgui.SameLine(0,D(12))
Dim(tostring(n)..' шт.')
popA(baseAlpha)
local col=0
for i,th in ipairs(themes)do
if th.grp==grp then
if col%cols==0 then
imgui.SetCursorPosX(D(10))
else
imgui.SameLine(0,gap)
end
col=col+1
local ck=stagger()
local p=imgui.GetCursorScreenPos()
local clicked=imgui.InvisibleButton('##th'..i,V2(cw,ch))
hoverFx('Применить тему «'..th.name..'»')
local hv=animate('thh'..i,imgui.IsItemHovered()and 1 or 0,14)
local act=animate('tha'..i,(ini.main.theme==i)and 1 or 0,12)
pushA(baseAlpha*ck)
local y=p.y-hv*D(2)+(1-ck)*D(10)
local a,b=V2(p.x,y),V2(p.x+cw,y+ch)
if act>0.01 or hv>0.01 then
local g=0.5*math.max(act,hv*0.6)
for l=1,3 do
local e=l*D(2)
dl:AddRect(V2(a.x-e,a.y-e),V2(b.x+e,b.y+e),
u32(th.accent,g*(1-(l-1)/3)*math.max(th.glow,0.5)),r+e,RC_ALL,D(2))
end
end
dl:AddRectFilled(a,b,u32(th.bg),r)
dl:AddRectFilledMultiColor(V2(a.x+r*0.5,a.y+D(1)),V2(b.x-r*0.5,a.y+D(26)),
u32(th.accent,0.20),u32(th.accent2,0.20),u32(th.accent2,0),u32(th.accent,0))
dl:AddRect(a,b,u32(th.accent,0.35+0.5*act),r,RC_ALL,1+act)
local lx=p.x+D(16)
pushFont(fonts.h);dl:AddText(V2(lx,y+D(10)),u32(th.text),th.name);popFont(fonts.h)
dl:AddText(V2(lx,y+D(38)),u32(th.dim),th.sub)
if ini.main.theme==i then
local cx,cy=p.x+cw-D(20),y+D(20)
dl:AddCircleFilled(V2(cx,cy),D(9),u32(th.accent2),20)
dl:AddLine(V2(cx-D(4),cy),V2(cx-D(1),cy+D(3)),u32(th.bg),2)
dl:AddLine(V2(cx-D(1),cy+D(3)),V2(cx+D(4),cy-D(3)),u32(th.bg),2)
end
local sy,sx=y+ch-D(30),lx+D(9)
for _,c in ipairs({th.panel,th.card,th.accent,th.accent2})do
dl:AddCircleFilled(V2(sx,sy),D(9),u32(c),20)
dl:AddCircle(V2(sx,sy),D(9),u32(th.dim,0.5),20,1)
sx=sx+D(26)
end
dl:AddRectFilledMultiColor(V2(lx,y+ch-D(12)),V2(p.x+cw-D(16),y+ch-D(9)),
u32(th.accent,1),u32(th.accent2,1),u32(th.accent2,1),u32(th.accent,1))
popA(baseAlpha)
if clicked then
ini.main.theme=i;setThemeSmooth();dirty=true
end
end
end
Gap(D(4))
end
end
function HH.segTabs(names,cur,w,prefix,h)
local gp,n=D(8),#names
local bw=(w-gp*(n-1))/n
local res=cur
for i,name in ipairs(names)do
if Button(name,bw,h or D(32),cur==i and'primary'or'secondary',prefix..i)then res=i end
if i<n then imgui.SameLine(0,gp)end
end
return res
end
HH.setPage=1
function HH.tabSettings(w)
imgui.SetCursorPosX(D(10))
local page=HH.segTabs({'Вид меню','Темы','Работа хелпера'},HH.setPage,w,'set_page_',D(38))
if page~=HH.setPage then
HH.setPage=page
contentFade=0;scrollReset=true
end
Gap(D(6))
if HH.setPage==2 then tabThemes(w)elseif HH.setPage==3 then HH.tabWork(w)else tabSettings(w)end
end
HH.servers={}
do
local list={
'Phoenix 185.169.134.3','Tucson 185.169.134.4','Scottdale 185.169.134.43','Chandler 185.169.134.44',
'Brainburg 185.169.134.45','Saint-Rose 185.169.134.5','Mesa 185.169.134.59','Red-Rock 185.169.134.61',
'Yuma 185.169.134.107','Surprise 185.169.134.109','Prescott 185.169.134.166','Glendale 185.169.134.171',
'Kingman 185.169.134.172','Winslow 185.169.134.173','Payson 185.169.134.174','Gilbert 80.66.82.191',
'Show-Low 80.66.82.190','Casa-Grande 80.66.82.188','Page 80.66.82.168','Sun-City 80.66.82.159',
'Queen-Creek 80.66.82.200','Sedona 80.66.82.144','Holiday 80.66.82.132','Wednesday 80.66.82.128',
'Yava 80.66.82.113','Faraway 80.66.82.82','Bumble_Bee 80.66.82.87','Christmas 80.66.82.54',
'Mirage 80.66.82.39','Love 80.66.82.33','Drake 80.66.82.22','Space 80.66.82.199','Home -',
}
for i,v in ipairs(list)do
local name,ip=v:match('^(%S+) (%S+)$')
local key=name:lower():gsub('[^%w]','')
HH.servers[i]={id=string.format('%02d',i),name=name:gsub('_',' '),key=key,ip=ip,
host=key..'.arizona-rp.com',port=7777}
end
end
function HH.rcNorm(s)return(tostring(s or''):lower():gsub('[^%w]',''))end
function HH.rcCurrent()
local okA,ip,port=pcall(sampGetCurrentServerAddress)
ip=okA and ip and tostring(ip):lower()or''
local okN,title=pcall(sampGetCurrentServerName)
local parts={}
if okN and title then
for part in tostring(title):gmatch('[^|]+')do parts[HH.rcNorm(part)]=true end
end
local host=HH.rcNorm(ip:match('^([%w%-]+)%.arizona'))
local byHost,byIp
for _,s in ipairs(HH.servers)do
if parts[s.key]then return s,ip,port end
if s.key==host then byHost=s end
if s.ip==ip then byIp=s end
end
return byHost or byIp,ip,port
end
function HH.rcFind(q)
local n=tonumber(q)
if n then return HH.servers[n]end
q=HH.rcNorm(q)
if q==''then return nil end
for _,s in ipairs(HH.servers)do if s.key==q then return s end end
for _,s in ipairs(HH.servers)do if s.key:sub(1,#q)==q then return s end end
end
function HH.rcNickErr(nick)
if#nick<3 or#nick>24 then return'Ник должен быть от 3 до 24 символов'end
if not nick:match('^[%w_%.=@%(%)%$%[%]]+$')then return'В нике можно только английские буквы, цифры и _ . = @ ( ) $ [ ]'end
end
function HH.rcNick(s)
local v=ini.recnicks[s.key]
v=v~=nil and tostring(v)or''
if v~=''and not HH.rcNickErr(v)then return v end
end
function HH.rcKnock(host)
local curl=HH.netCurl()
if curl then
pcall(HH.ffi.cdef,'unsigned int WinExec(const char* lpCmdLine, unsigned int uCmdShow);')
pcall(function()HH.ffi.C.WinExec(HH.q(curl)..' -s -o NUL -m 2 --connect-timeout 2 http://'..host,0)end)
end
local tmp=HH.DIR..'knock.tmp'
pcall(downloadUrlToFile,'http://'..host,tmp,function(_,status)
if status==dlstatus.STATUSEX_ENDDOWNLOAD then os.remove(tmp)end
end)
end
HH.rc={id=0,phase=nil,try=0}
function HH.rcToast(text,kind,dur)
for i=#HH.toasts,1,-1 do if HH.toasts[i].title=='Реконнект'then table.remove(HH.toasts,i)end end
HH.toast('Реконнект',text,kind,dur or 6)
end
function HH.rcBusy()return HH.rc.phase~=nil and HH.rc.phase~='fail'end
function HH.rcCancel()
local R=HH.rc
if not HH.rcBusy()then return end
R.id=R.id+1
R.phase=nil
pcall(sampSetGamestate,0)
HH.rcToast('Подключение отменено. Чтобы вернуться, нажмите «Переподключиться» в меню.','warn')
end
function HH.rcStart(t)
local R=HH.rc
R.id=R.id+1
R.target,R.try,R.phase=t,0,'leave'
R.tries=math.floor(ini.reconnect.tries)
setShow(false)
local id=R.id
local function alive()return R.id==id end
local function sleep(ms)
local till=os.clock()+ms/1000
while alive()and os.clock()<till do wait(50)end
return alive()
end
local function attempt()
R.phase='leave'
if sampGetGamestate()~=0 then
sampSetGamestate(0)
pcall(sampDisconnectWithReason,0)
if not sleep(1200)then return end
end
R.phase='wait'
for _=1,2 do
HH.rcKnock(t.host)
if not sleep(700)then return end
end
if not sleep(ini.reconnect.pause*1000)then return end
if t.nick then sampSetLocalPlayerName(t.nick)end
sampConnectToServer(t.host,t.port)
R.phase='connect'
if not sleep(500)then return end
local t0=os.clock()
while alive()do
local gs,dt=sampGetGamestate(),os.clock()-t0
if gs==3 then return true end
if(gs==5 and dt>3)or(gs~=2 and dt>20)or dt>60 then return false end
wait(100)
end
end
lua_thread.create(function()
for n=1,R.tries do
R.try=n
HH.rcToast((n==1 and'Подключаюсь к 'or'Не получилось, пробую ещё раз: ')..t.name
..(n>1 and string.format(' (%d из %d)',n,R.tries)or''),'info',8)
local ok,res=pcall(attempt)
if not alive()then return end
if not ok then
print('[HirotoHelper] реконнект: '..tostring(res))
elseif res then
R.phase=nil
HH.rcToast('Вы на сервере '..t.name..(t.nick and('. Ник: '..t.nick)or''),'info')
return
end
end
R.phase='fail'
HH.rcToast('Не удалось зайти на '..t.name..'. Сервер не отвечает или не пускает.','warn',10)
msg('Не удалось зайти на '..t.name..' (попыток: '..R.tries..'). Откройте /'..CMD..', вкладка «Реконнект».')
end)
end
function HH.rcJoin(s)
HH.rcStart({name=s.name,host=s.host,port=s.port,nick=HH.rcNick(s)})
end
function HH.rcAgain()
local s,ip,port=HH.rcCurrent()
if s then
HH.rcStart({name=s.name,host=s.host,port=tonumber(port)or s.port})
elseif ip~=''then
HH.rcStart({name=ip,host=ip,port=tonumber(port)or 7777})
else
msg('Текущий сервер неизвестен. Выберите сервер из списка.')
end
end
function HH.rcCommand(arg)
arg=tostring(arg or''):match('^%s*(.-)%s*$')
if arg==''then HH.rcAgain();return end
local s=HH.rcFind(arg)
if s then HH.rcJoin(s)else msg('Сервер не найден. Пример: /'..ini.reconnect.cmd..' 9 или /'..ini.reconnect.cmd..' yuma')end
end
function HH.rcCmdTick()
local c=ini.reconnect
local name=c.cmd:lower()
local busy={[CMD]=true,hhcap=true,hnickall=true,tunoff=true}
local want=c.cmdon and name~=''and not busy[name]and name or nil
if want==HH.rcCmdReg then HH.rcCmdAt=nil;return end
HH.rcCmdAt=HH.rcCmdAt or os.clock()
if HH.rcCmdLast~=want then HH.rcCmdLast,HH.rcCmdAt=want,os.clock()end
if os.clock()-HH.rcCmdAt<1 then return end
HH.rcCmdAt=nil
if HH.rcCmdReg then pcall(sampUnregisterChatCommand,HH.rcCmdReg)end
if want then sampRegisterChatCommand(want,function(arg)HH.rcCommand(arg)end)end
HH.rcCmdReg=want
end
HH.rcQuery=imgui.new.char[32]()
HH.rcBuf=imgui.new.char[32]()
function HH.rcEditOpen(s)
if HH.rcEdit==s.key then HH.rcEdit=nil;return end
HH.rcEdit,HH.rcErr=s.key,nil
HH.rcSetBuf(ini.recnicks[s.key]or'')
end
function HH.rcSetBuf(text)
text=tostring(text):sub(1,30)
HH.ffi.fill(HH.rcBuf,32,0)
HH.ffi.copy(HH.rcBuf,text,#text)
end
function HH.rcSaveNick(s)
local nick=HH.ffi.string(HH.rcBuf):gsub('%s+','')
if nick==''then
ini.recnicks[s.key]=nil
else
HH.rcErr=HH.rcNickErr(nick)
if HH.rcErr then return end
ini.recnicks[s.key]=nick
end
HH.rcEdit=nil
save()
end
function HH.rcEditor(s,iw)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local pad,h=D(12),HH.rcEditH or D(96)
dl:AddRectFilled(p,V2(p.x+iw,p.y+h),u32(lerpColor(T.bg,T.accent,0.10),0.85),rad())
imgui.SetCursorScreenPos(V2(p.x+pad,p.y+pad))
imgui.BeginGroup();depth.group=depth.group+1
Dim('Ник для сервера '..s.name)
local w=iw-pad*2
local bw,gp=D(108),D(8)
local fl=imgui.InputTextFlags and imgui.InputTextFlags.EnterReturnsTrue or 0
local enter=HH.input('##rcnick',HH.rcBuf,31,w-(bw+gp)*3,fl)
imgui.SameLine(0,gp)
if Button('Сохранить',bw,D(30),'primary','rcsave')or enter then HH.rcSaveNick(s)end
imgui.SameLine(0,gp)
if Button('Мой ник',bw,D(30),'secondary','rcmine')then HH.rcSetBuf(HH.playerName()or'');HH.rcErr=nil end
hoverFx('Вписать ник, с которым вы сейчас в игре')
imgui.SameLine(0,gp)
if Button('Убрать',bw,D(30),'danger','rcdel')then HH.rcSetBuf('');HH.rcSaveNick(s)end
if HH.rcErr then
pushText(RED);imgui.PushTextWrapPos(imgui.GetCursorPos().x+w);imgui.Text(HH.rcErr)
imgui.PopTextWrapPos();popText()
end
imgui.EndGroup();depth.group=depth.group-1
HH.rcEditH=imgui.GetItemRectSize().y+pad*2
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(iw,h))
end
function HH.rcRow(s,iw,cur)
local p=imgui.GetCursorScreenPos()
local h=D(48)
local wy,wh=imgui.GetWindowPos().y,imgui.GetWindowSize().y
if p.y>wy+wh or p.y+h<wy then imgui.Dummy(V2(iw,h));return end
local dl=imgui.GetWindowDrawList()
local lh=imgui.GetTextLineHeight()
local nick=HH.rcNick(s)
local open=HH.rcEdit==s.key
dl:AddRectFilled(p,V2(p.x+iw,p.y+h),u32(lerpColor(T.bg,T.accent,open and 0.16 or 0.06),0.75),rad())
dl:AddText(V2(p.x+D(14),p.y+(h-lh)/2),u32(T.accent2),s.id)
pushFont(fonts.body)
dl:AddText(V2(p.x+D(48),p.y+h/2-lh-D(1)),u32(T.text),s.name)
dl:AddText(V2(p.x+D(48),p.y+h/2+D(1)),u32(nick and T.accent2 or T.dim,nick and 1 or 0.8),
nick or'ник не задан, зайдёт с текущим')
if s==cur then
local nx=p.x+D(48)+imgui.CalcTextSize(s.name).x+D(10)
dl:AddText(V2(nx,p.y+h/2-lh-D(1)),u32(GREEN),'вы здесь')
end
popFont(fonts.body)
local bw,bh=D(112),D(32)
local x=p.x+iw-D(8)-bw
local y=p.y+(h-bh)/2
imgui.SetCursorScreenPos(V2(x,y))
local armed=HH.rcArm==s.key and os.clock()-HH.rcArmAt<3
if Button(armed and'Точно?'or'Войти',bw,bh,armed and'danger'or'secondary','rcgo_'..s.key)then
if armed or sampGetGamestate()~=3 then HH.rcArm=nil;HH.rcJoin(s)
else HH.rcArm,HH.rcArmAt=s.key,os.clock()end
end
imgui.SetCursorScreenPos(V2(x-D(8)-bh,y))
local g=imgui.GetCursorScreenPos()
if imgui.InvisibleButton('##rcgear_'..s.key,V2(bh,bh))then HH.rcEditOpen(s)end
hoverFx('Настройки сервера: ник')
local hv=animate('rcg'..s.key,(imgui.IsItemHovered()or open)and 1 or 0,16)
dl:AddRectFilled(g,V2(g.x+bh,g.y+bh),u32(lerpColor(T.card,T.accent,0.10+0.30*hv)),rad())
drawIcon(3,dl,g.x+bh/2,g.y+bh/2,u32(lerpColor(T.dim,WHITE,hv)),bh*0.26)
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(iw,h))
end
HH.rcPage=1
function HH.rcNow(w)
local R=HH.rc
local cur,ip,port=HH.rcCurrent()
Card('rc_now',w,0,function(iw,p,h)
local title=cur and('Вы на '..cur.id..' '..cur.name)or(ip~=''and'Сервер не из списка'or'Сервер неизвестен')
local sub
local label,kind,act='Переподключиться','primary',HH.rcAgain
if HH.rcBusy()then
local names={leave='отключаюсь',wait='пауза перед входом',connect='жду ответ сервера'}
title='Захожу на '..R.target.name
sub=string.format('%s, попытка %d из %d',names[R.phase],R.try,R.tries)
label,kind,act='Отменить','danger',HH.rcCancel
elseif R.phase=='fail'then
title,sub='Не удалось зайти на '..R.target.name,'Сервер не отвечает или не пускает'
label,act='Ещё раз',function()HH.rcStart(R.target)end
else
if sampGetGamestate()~=3 then title=title:gsub('^Вы на','Нет связи с')end
sub=(HH.playerName()or'-')..(ip~=''and('   '..ip..':'..tostring(port))or'')
end
local bw,bh=D(180),D(38)
pushFont(fonts.h);imgui.Text(title);popFont(fonts.h)
Gap(-D(6))
Dim(sub,iw-bw-D(16))
imgui.SetCursorScreenPos(V2(p.x+w-cp()-bw,p.y+(h-bh)/2))
if Button(label,bw,bh,kind,'rc_main')then act()end
end)
return cur
end
function HH.rcSettings(w)
Card('rc_set',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Подключение');popFont(fonts.h)
Dim('Если сервер не пускает сразу, увеличьте паузу или число попыток.',iw)
imgui.Dummy(V2(1,D(2)))
local c,prevW=ini.reconnect,HH.curW
HH.curW=iw
HH.cols2(function()
HH.sliderI('Пауза перед входом, сек##rcp',c,'pause',1,20)
end,function()
HH.sliderI('Сколько раз пробовать##rct',c,'tries',1,20)
end)
HH.curW=prevW
end)
Card('rc_cmd',w,0,function(iw,p)
pushFont(fonts.h);imgui.Text('Команда в чат');popFont(fonts.h)
Dim('Перезайти или сменить сервер, не открывая меню',iw-tgW()-D(12))
local c,prevW=ini.reconnect,HH.curW
if ToggleTR(p,w,'rc_cmdon',HH.ptr('bool','rc_cmdon',c.cmdon))then
c.cmdon=not c.cmdon;dirty=true
end
if c.cmdon then
HH.curW=iw
HH.text('Команда без косой черты##rcc',c,'cmd',20,D(160),true)
local n='/'..(c.cmd~=''and c.cmd or'recc')
HH.gap(2)
HH.keyRow(n,'перезайти на этот же сервер',iw)
HH.keyRow(n..' 9','войти на сервер по номеру',iw)
HH.keyRow(n..' yuma','войти по названию, можно начало слова',iw)
HH.curW=prevW
end
end,ini.reconnect.cmdon)
end
function HH.tabReconnect(w)
imgui.SetCursorPosX(D(10))
local page=HH.segTabs({'Серверы','Подключение'},HH.rcPage,w,'rc_page_',D(38))
if page~=HH.rcPage then
HH.rcPage=page
contentFade=0;scrollReset=true
end
Gap(D(6))
local cur=HH.rcNow(w)
if HH.rcPage==2 then HH.rcSettings(w);return end
Card('rc_list',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Серверы');popFont(fonts.h)
Gap(-D(6))
Dim('Шестерёнка - свой ник для сервера.',iw)
HH.input('##rcfind',HH.rcQuery,31,iw)
if HH.rcQuery[0]==0 then
local mn=imgui.GetItemRectMin()
imgui.GetWindowDrawList():AddText(V2(mn.x+D(10),mn.y+D(6)),u32(T.dim,0.65),'Поиск: номер, название или ник')
end
local q=HH.ffi.string(HH.rcQuery):lower():gsub('%s+','')
local shown=0
for _,s in ipairs(HH.servers)do
local nick,qn=HH.rcNick(s),HH.rcNorm(q)
if q==''or s.id:find(q,1,true)or(qn~=''and s.key:find(qn,1,true))
or(nick and nick:lower():find(q,1,true))then
shown=shown+1
HH.rcRow(s,iw,cur)
if HH.rcEdit==s.key then HH.rcEditor(s,iw)end
end
end
if shown==0 then Dim('Ничего не найдено.',iw)end
end)
end
HH.J={list={},bad={},shown=60,page=1,period=4,kind=1,srv='',fails=false,h={}}
HH.J.file=HH.DIR..'journal.txt'
function HH.J.setup()
local J,KINDS=HH.J,{'house','biz','car'}
local KNAME={house='Дом',biz='Бизнес',car='Транспорт'}
local ORDER={'t','k','ok','why','id','name','srv','nick','cap','code','price','pa','sold','note'}
local NUM={t=true,ok=true,cap=true,price=true,pa=true,sold=true}
local L=HH.rlower
local S={
verify=HH.dec('требует верификации'),prop=HH.dec('имущество'),
hnum=L(HH.dec('номер дома')),bnum=L(HH.dec('номер бизнеса')),
}
HH.sect('journal',{on=true,tries=false})
ini.journal.fails,ini.journal.toast=nil,nil
local function line(r)
local o={}
for _,k in ipairs(ORDER)do
local v=r[k]
if v~=nil and v~=''then
o[#o+1]=k..'='..(NUM[k]and k~='cap'and string.format('%.0f',v)
or tostring(v):gsub('\\','\\\\'):gsub('\r',''):gsub('\n','\\n'):gsub('\t',' '))
end
end
return table.concat(o,'\t')
end
local function sort()
for i,r in ipairs(J.list)do r.n=i end
table.sort(J.list,function(a,b)if a.t~=b.t then return a.t>b.t end return a.n<b.n end)
J.rev=(J.rev or 0)+1
end
local function exists(p)local f=io.open(p,'rb');if f then f:close();return true end return false end
function J.load()
J.list,J.bad={},{}
local f=io.open(J.file,'rb')or io.open(J.file..'.bak','rb')
if f then
for s in f:lines()do
s=s:gsub('[\r\n]+$','')
local r={}
for k,v in s:gmatch('(%w+)=([^\t]*)')do
if NUM[k]then r[k]=tonumber(v)
else r[k]=v:gsub('\\(.)',function(c)return c=='n'and'\n'or c end)end
end
if r.t and KNAME[r.k]then J.list[#J.list+1]=r elseif s~=''then J.bad[#J.bad+1]=s end
end
f:close()
end
local n=#J.list
for i=1,math.floor(n/2)do J.list[i],J.list[n+1-i]=J.list[n+1-i],J.list[i]end
sort()
end
function J.failSave()
HH.toast('Журнал','Не удалось записать файл журнала. Проверьте, что папка moonloader\\config доступна для записи.','warn',10)
end
function J.save()
local tmp,bak=J.file..'.tmp',J.file..'.bak'
local f=io.open(tmp,'wb')
if not f then J.failSave();return false end
local o={}
for i=#J.list,1,-1 do o[#o+1]=line(J.list[i])end
for _,s in ipairs(J.bad)do o[#o+1]=s end
local ok=f:write(table.concat(o,'\n'),#o>0 and'\n'or'')
f:close()
if not ok then os.remove(tmp);J.failSave();return false end
if exists(J.file)then os.remove(bak);os.rename(J.file,bak)end
if not os.rename(tmp,J.file)then J.failSave();return false end
return true
end
function J.add(r)
table.insert(J.list,1,r)
sort()
local f=io.open(J.file,'ab')
if not f then J.failSave();return end
f:write(line(r),'\n');f:close()
end
local function idOf(s)
local v=s:match(S.hnum..'[^%d\r\n]*(%d+)')
if v then return v,'house'end
v=s:match(S.bnum..'[^%d\r\n]*(%d+)')
if v then return v,'biz'end
end
local function nearId(kind)
if kind=='car'or not sampIs3dTextDefined or not sampGet3dTextInfoById then return nil end
local x,y,z=getCharCoordinates(PLAYER_PED)
local best,bd
for i=0,2047 do
if sampIs3dTextDefined(i)then
local text,_,tx,ty,tz=sampGet3dTextInfoById(i)
if type(text)=='string'and tx then
local d=(tx-x)^2+(ty-y)^2+(tz-z)^2
if d<100 and(not bd or d<bd)then
local s=L((text:gsub('{%x%x%x%x%x%x}','')))
local id,k=idOf(s)
if id and k==kind then best,bd=id,d end
end
end
end
end
return best
end
local function carName()
if not isCharInAnyCar(PLAYER_PED)then return nil end
local m=getCarModel(storeCarCharIsInNoSave(PLAYER_PED))
local ok,name=pcall(function()return getGxtText(getNameOfVehicleModel(m))end)
if ok and type(name)=='string'and name:find('^[%w%-%. ]+$')then return name end
return'модель '..tostring(m)
end
local function server()
local s=HH.rcCurrent()
if s then return s.name end
local ok,t=pcall(sampGetCurrentServerName)
t=ok and t and u8(tostring(t))or''
return(t:match('|%s*([^|]-)%s*|')or t:match('|%s*([^|]-)%s*$')or t):sub(1,40)
end
local function new(kind,ok)
local c=HH.capTime()
return{t=os.time(),k=kind,ok=ok and 1 or 0,srv=server(),nick=HH.playerName()or'',
cap=c and string.format('%.3f',c)+0 or nil,
code=c and tostring(HH.cap.input or''):gsub('[^%w]','')or nil}
end
function J.onBuy(kind)
if not ini.journal.on then return end
if J.pend then J.finish()end
local r=new(kind,true)
if kind=='car'then r.name=carName()end
J.add(r)
J.pend={r=r,at=os.clock(),near=nearId(kind)}
end
function J.onFail(kind,why)
if not ini.journal.on or not ini.journal.tries or not HH.capTime()then return end
if os.clock()-(J.failAt or-10)<1 then return end
J.failAt=os.clock()
local id
if kind then id=nearId(kind)
else
for _,k in ipairs({'house','biz'})do id=nearId(k);if id then kind=k;break end end
end
local r=new(kind or'house',false)
r.why,r.id=why,id and tostring(id)or nil
if not kind then r.name='Имущество'end
J.add(r)
end
function J.onChat(color,text)
local p=J.pend
if not p or not text:find(S.verify,1,true)then return end
local s=text:gsub('{%x%x%x%x%x%x}','')
local _,a=s:find(S.prop,1,true)
local b=s:find(S.verify,1,true)
if not a or b<=a then return end
s=u8((s:sub(a+1,b-1):gsub('^[%s\'"\171]+',''):gsub('[%s\'"\187]+$','')))
if s==''then return end
local id=s:match('№%s*(%d+)')or s:match('(%d+)%s*$')
p.r.id=id
local name=id and s:gsub('%s*№%s*'..id,''):gsub('%s+$','')or s
if name~=''and name~=KNAME[p.r.k]then p.r.name=name end
end
function J.finish()
local p=J.pend
J.pend=nil
local r=p.r
if not r.id and p.near then r.id=tostring(p.near)end
J.rev=J.rev+1
J.save()
end
function J.tick()
if J.pend and os.clock()-J.pend.at>4 then J.finish()end
end
function J.title(r)
local n=(r.name and r.name~='')and r.name or KNAME[r.k]
return r.id and r.id~=''and(n..' №'..r.id)or n
end
function J.why(r)return r.why=='code'and'неверная капча'or'опередили'end
function J.copyText(r)
local o={J.title(r)}
if(r.srv or'')~=''then o[#o+1]=r.srv end
o[#o+1]=os.date('%d.%m.%Y %H:%M',r.t)
if r.ok~=1 then o[#o+1]=J.why(r)end
if r.cap then o[#o+1]=string.format('капча %.3f',r.cap)end
return table.concat(o,' | ')
end
function J.copy(text)
if not pcall(imgui.SetClipboardText,text)then pcall(setClipboardText,u8:decode(text))end
end
function J.calc()
local key=table.concat({J.rev,J.period,J.kind,J.srv,tostring(J.fails),J.q or'',os.date('%d')},'|')
if J.key==key then return J.out end
local d=os.date('*t')
local day=os.time{year=d.year,month=d.month,day=d.day,hour=0}
local from=({day,day-6*86400,day-29*86400,0})[J.period]
local o={rows={},n=0,capS=0,capN=0,tries=0,best=0,servers={}}
local days,seen={},{}
local q=J.q or''
local function fits(r)
if q==''then return true end
local s=L(u8:decode(table.concat({J.title(r),r.srv or'',r.nick or'',r.note or''},' ')))
return s:find(q,1,true)~=nil
end
for _,r in ipairs(J.list)do
if(r.srv or'')~=''and not seen[r.srv]then seen[r.srv]=true;o.servers[#o.servers+1]=r.srv end
if r.t>=from and(J.kind==1 or r.k==KINDS[J.kind-1])and(J.srv==''or r.srv==J.srv)and fits(r)then
o.tries=o.tries+1
if r.ok==1 then
o.n=o.n+1
if r.cap then o.capS,o.capN=o.capS+r.cap,o.capN+1 end
local k=os.date('%d.%m.%y',r.t)
days[k]=(days[k]or 0)+1
if days[k]>o.best then o.best,o.bestDay=days[k],k end
end
if r.ok==1 or J.fails then o.rows[#o.rows+1]=r end
end
end
table.sort(o.servers)
J.key,J.out=key,o
return o
end
local function icon(dl,k,cx,cy,col,h)
if k=='house'then
dl:AddTriangleFilled(V2(cx-h,cy),V2(cx,cy-h),V2(cx+h,cy),col)
dl:AddRectFilled(V2(cx-h*0.65,cy),V2(cx+h*0.65,cy+h*0.85),col,1)
elseif k=='biz'then
dl:AddRect(V2(cx-h*0.4,cy-h*0.85),V2(cx+h*0.4,cy),col,2,RC_ALL,2)
dl:AddRectFilled(V2(cx-h,cy-h*0.45),V2(cx+h,cy+h*0.8),col,3)
else
dl:AddRectFilled(V2(cx-h*0.6,cy-h*0.7),V2(cx+h*0.6,cy),col,3)
dl:AddRectFilled(V2(cx-h,cy-h*0.15),V2(cx+h,cy+h*0.45),col,3)
dl:AddCircleFilled(V2(cx-h*0.55,cy+h*0.5),h*0.3,col,12)
dl:AddCircleFilled(V2(cx+h*0.55,cy+h*0.5),h*0.3,col,12)
end
end
local function buf(k,text)
text=tostring(text or'')
while#text>90 do text=text:gsub('[%z\1-\127\194-\244][\128-\191]*$','')end
local b=J.h[k]
if not b then b=imgui.new.char[96]();J.h[k]=b end
HH.ffi.fill(b,96,0)
HH.ffi.copy(b,text,#text)
end
local function val(k)return(HH.ffi.string(J.h[k]):gsub('^%s+',''):gsub('%s+$',''))end
local NOTE=1024
function J.setNote(text)
text=tostring(text or'')
while#text>NOTE-8 do text=text:gsub('[%z\1-\127\194-\244][\128-\191]*$','')end
J.nb=J.nb or imgui.new.char[NOTE]()
HH.ffi.fill(J.nb,NOTE,0)
HH.ffi.copy(J.nb,text,#text)
end
local function getNote()
local v=HH.ffi.string(J.nb):gsub('\r',''):gsub('^%s+',''):gsub('%s+$','')
return v~=''and v or nil
end
function J.openNote(r)
if J.edit==r and J.noteOnly then J.edit=nil;return end
J.edit,J.isNew,J.noteOnly,J.err=r,false,true,nil
J.setNote(r.note)
J.focus=true
end
function J.saveNote()
J.edit.note=getNote()
J.edit=nil
J.rev=J.rev+1
J.save()
end
local function noteInput(w)
HH.pushFrame()
if J.focus then imgui.SetKeyboardFocusHere(0);J.focus=nil end
imgui.InputTextMultiline('##jnote',J.nb,NOTE-1,V2(w,D(78)))
HH.popFrame()
end
function J.open(r)
if J.edit==r and r and not J.noteOnly then J.edit=nil;return end
J.noteOnly=false
local isNew=not r
r=r or{t=os.time(),k='house',ok=1,srv=server()}
J.edit,J.isNew,J.err,J.ek,J.delAt=r,isNew,nil,r.k,nil
buf('id',r.id);buf('name',r.name);buf('srv',r.srv);J.setNote(r.note)
buf('t',os.date('%d.%m.%Y %H:%M',r.t))
end
function J.apply()
local r=J.edit
local d,m,y,h,mi=val('t'):match('^(%d+)%.(%d+)%.(%d%d%d%d)%s+(%d+):(%d+)$')
local t=d and tonumber(m)>=1 and tonumber(m)<=12 and tonumber(d)>=1 and tonumber(d)<=31
and tonumber(h)<24 and tonumber(mi)<60 and tonumber(y)>=2000 and tonumber(y)<2038
and os.time{year=tonumber(y),month=tonumber(m),day=tonumber(d),hour=tonumber(h),min=tonumber(mi)}
if not t then J.err='Дата пишется так: 17.12.2026 22:00';return end
if os.date('%d.%m.%Y %H:%M',r.t)~=os.date('%d.%m.%Y %H:%M',t)then r.t=t end
r.k=J.ek
r.note=getNote()
for _,k in ipairs({'id','name','srv'})do local v=val(k);r[k]=v~=''and v or nil end
if r.id then r.id=r.id:gsub('^№%s*','')end
if J.isNew then table.insert(J.list,1,r)end
J.edit=nil
sort();J.save()
end
function J.remove(r)
for i,x in ipairs(J.list)do if x==r then table.remove(J.list,i);break end end
if J.pend and J.pend.r==r then J.pend=nil end
J.edit=nil
sort();J.save()
end
local function field(label,k)HH.row(label..'##j'..k,D(170),function(fw)HH.input('##jf'..k,J.h[k],91,fw)end)end
function J.editor(iw)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local pad,h=D(14),J.eh or D(230)
dl:AddRectFilled(p,V2(p.x+iw,p.y+h),u32(lerpColor(T.bg,T.accent,0.10),0.85),rad())
imgui.SetCursorScreenPos(V2(p.x+pad,p.y+pad))
imgui.BeginGroup();depth.group=depth.group+1
local prevW,w=HH.curW,iw-pad*2
HH.curW=w
local bw,gp=D(116),D(8)
if J.noteOnly then
Dim('Заметка: '..J.title(J.edit):gsub('%%','%%%%'),w)
noteInput(w)
if Button('Сохранить',bw,D(32),'primary','jnsave')then J.saveNote()end
imgui.SameLine(0,gp)
if Button('Отмена',bw,D(32),'secondary','jncancel')then J.edit=nil end
else
local at=J.ek=='house'and 1 or J.ek=='biz'and 2 or 3
J.ek=KINDS[HH.segTabs({'Дом','Бизнес','Транспорт'},at,w,'jek',D(30))]
HH.gap(2)
HH.cols2(function()field('Номер','id');field('Название','name')end,
function()field('Сервер','srv');field('Дата','t')end)
local r=J.edit
if r.cap then Dim(string.format('Капча: %.3f сек.',r.cap)..((r.code or'')~=''and(' ['..r.code..']')or''),w)end
Dim('Заметка',w)
noteInput(w)
if J.err then pushText(RED);imgui.Text(J.err);popText()end
if Button(J.isNew and'Добавить'or'Сохранить',bw,D(32),'primary','jsave')then J.apply()end
imgui.SameLine(0,gp)
if Button('Отмена',bw,D(32),'secondary','jcancel')then J.edit=nil end
if J.edit and not J.isNew then
imgui.SameLine(0,gp)
local armed=J.delAt and os.clock()-J.delAt<3
if Button(armed and'Точно?'or'Удалить',bw,D(32),armed and'danger'or'secondary','jdel')then
if armed then J.remove(J.edit)else J.delAt=os.clock()end
end
end
end
HH.curW=prevW
imgui.EndGroup();depth.group=depth.group-1
J.eh=imgui.GetItemRectSize().y+pad*2
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(iw,h))
end
function J.row(r,i,iw)
local p=imgui.GetCursorScreenPos()
local h=D(52)
local wy,wh=imgui.GetWindowPos().y,imgui.GetWindowSize().y
if p.y>wy+wh or p.y+h<wy then imgui.Dummy(V2(iw,h));return end
local dl=imgui.GetWindowDrawList()
local lh,open,got=imgui.GetTextLineHeight(),J.edit==r,r.ok==1
dl:AddRectFilled(p,V2(p.x+iw,p.y+h),u32(lerpColor(T.bg,T.accent,open and 0.16 or 0.06),0.75),rad())
icon(dl,r.k,p.x+D(24),p.y+h/2,u32(got and T.accent2 or T.dim),D(9))
local y1,y2=p.y+h/2-lh-D(1),p.y+h/2+D(1)
local bh=D(32)
local x2=p.x+iw-D(8)-bh*3-D(16)
local cap=r.cap and string.format('капча %.3f',r.cap)
local rw=math.max(cap and imgui.CalcTextSize(cap).x or 0,not got and imgui.CalcTextSize(J.why(r)).x or 0)
if not got then dl:AddText(V2(x2-D(14)-imgui.CalcTextSize(J.why(r)).x,cap and y1 or p.y+(h-lh)/2),u32(RED),J.why(r))end
if cap then
dl:AddText(V2(x2-D(14)-imgui.CalcTextSize(cap).x,got and p.y+(h-lh)/2 or y2),u32(got and T.text or T.dim),cap)
end
local tx=p.x+D(48)
dl:PushClipRect(V2(tx,p.y),V2(math.max(tx,x2-D(28)-rw),p.y+h),true)
local title=J.title(r)
dl:AddText(V2(tx,y1),u32(got and T.text or T.dim),title)
local sub=os.date('%d.%m.%Y %H:%M',r.t)
if(r.srv or'')~=''then sub=sub..'   '..r.srv end
if(r.nick or'')~=''then sub=sub..'   '..r.nick end
dl:AddText(V2(tx,y2),u32(T.dim),sub)
dl:PopClipRect()
for b=1,3 do
imgui.SetCursorScreenPos(V2(x2+(b-1)*(bh+D(8)),p.y+(h-bh)/2))
local g=imgui.GetCursorScreenPos()
if imgui.InvisibleButton('##jb'..b..'_'..i,V2(bh,bh))then
if b==1 then J.copy(J.copyText(r));J.copied,J.copiedAt=r,os.clock()
elseif b==2 then J.open(r)else J.openNote(r)end
end
local done=b==1 and J.copied==r and os.clock()-J.copiedAt<2
local act=open and(b==2 and not J.noteOnly or b==3 and J.noteOnly)
hoverFx(b==1 and(done and'Скопировано'or'Скопировать строкой')or b==2 and'Изменить'or'Заметка')
local hv=animate('jb'..b..i,(imgui.IsItemHovered()or act)and 1 or 0,16)
dl:AddRectFilled(g,V2(g.x+bh,g.y+bh),u32(lerpColor(T.card,T.accent,0.10+0.30*hv)),rad())
local cx,cy,c,s=g.x+bh/2,g.y+bh/2,u32(done and GREEN or lerpColor(T.dim,WHITE,hv)),bh*0.2
if b==2 then drawIcon(3,dl,cx,cy,c,bh*0.26)
elseif b==3 then
if(r.note or'')~=''and hv<0.5 then c=u32(T.accent2)end
dl:AddLine(V2(cx-s*0.7,cy+s*0.7),V2(cx+s*0.9,cy-s*0.9),c,D(4))
dl:AddTriangleFilled(V2(cx-s*1.3,cy+s*1.3),V2(cx-s*1.1,cy+s*0.3),V2(cx-s*0.3,cy+s*1.1),c)
elseif done then
dl:AddLine(V2(cx-s,cy),V2(cx-s*0.2,cy+s*0.8),c,2)
dl:AddLine(V2(cx-s*0.2,cy+s*0.8),V2(cx+s*1.1,cy-s*0.8),c,2)
else
dl:AddRect(V2(cx-s*1.2,cy-s*1.2),V2(cx+s*0.5,cy+s*0.6),c,2,RC_ALL,1.5)
dl:AddRectFilled(V2(cx-s*0.5,cy-s*0.5),V2(cx+s*1.2,cy+s*1.3),c,2)
end
end
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(iw,h))
end
function J.noteRow(r,iw)
local p=imgui.GetCursorScreenPos()
local pad=D(12)
local tw=iw-D(48)-pad
local h=imgui.CalcTextSize(r.note,nil,false,tw).y
imgui.GetWindowDrawList():AddRectFilled(V2(p.x+D(36),p.y),V2(p.x+D(39),p.y+h),u32(T.accent,0.7),D(2))
imgui.SetCursorScreenPos(V2(p.x+D(48),p.y))
Dim((r.note:gsub('%%','%%%%')),tw)
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(iw,h+D(4)))
end
function J.tiles(o,iw)
local items={
{'Поймано',tostring(o.n)},
{'Средняя капча',o.capN>0 and string.format('%.3f',o.capS/o.capN)or'-'},
{o.best>0 and('Лучший день '..o.bestDay:sub(1,5))or'Лучший день',o.best>0 and tostring(o.best)or'-'},
}
local dl,start,gp=imgui.GetWindowDrawList(),imgui.GetCursorScreenPos(),D(8)
local tw,th=(iw-gp*2)/3,D(60)
for i,it in ipairs(items)do
local a=V2(start.x+(i-1)*(tw+gp),start.y)
dl:AddRectFilled(a,V2(a.x+tw,a.y+th),u32(lerpColor(T.bg,T.accent,0.10),0.9),rad())
dl:AddRect(a,V2(a.x+tw,a.y+th),u32(T.accent,0.28),rad(),RC_ALL,1)
pushFont(fonts.h)
local vs=imgui.CalcTextSize(it[2])
dl:AddText(V2(a.x+(tw-vs.x)/2,a.y+D(8)),u32(T.text),it[2])
popFont(fonts.h)
local ls=imgui.CalcTextSize(it[1])
dl:AddText(V2(a.x+(tw-ls.x)/2,a.y+th-ls.y-D(7)),u32(T.dim),it[1])
end
imgui.Dummy(V2(iw,th))
local s={}
if o.tries>o.n then s[1]=string.format('Попыток: %d, удачных: %.0f%%',o.tries,o.n*100/o.tries)end
if#s>0 then
local line=(table.concat(s,'.  ')..'.'):gsub('%%','%%%%')
Dim(line,iw)
end
end
local function combo(id,list,cur,w)
local fh=math.max(imgui.GetFrameHeight(),D(30))
local p,dl=imgui.GetCursorScreenPos(),imgui.GetWindowDrawList()
if imgui.InvisibleButton('##'..id,V2(w,fh))then imgui.OpenPopup('##pp'..id)end
hoverFx()
local opened=imgui.IsPopupOpen('##pp'..id)
local hv=animate('cb'..id,(imgui.IsItemHovered()or opened)and 1 or 0,14)
dl:AddRectFilled(p,V2(p.x+w,p.y+fh),u32(lerpColor(T.card,T.accent,0.08+0.16*hv)),rad())
dl:AddRect(p,V2(p.x+w,p.y+fh),u32(T.accent,0.30+0.45*hv),rad(),RC_ALL,1)
local lh=imgui.GetTextLineHeight()
dl:PushClipRect(p,V2(p.x+w-D(28),p.y+fh),true)
dl:AddText(V2(p.x+D(12),p.y+(fh-lh)/2),u32(T.text),list[cur]or list[1])
dl:PopClipRect()
local cx,cy,s=p.x+w-D(16),p.y+fh/2,D(4)*(opened and-1 or 1)
local ac=u32(lerpColor(T.dim,WHITE,hv))
dl:AddLine(V2(cx-D(4),cy-s/2),V2(cx,cy+s/2),ac,2)
dl:AddLine(V2(cx,cy+s/2),V2(cx+D(4),cy-s/2),ac,2)
if not opened then return cur end
local ih,pad,gp=D(30),D(6),D(2)
local n=math.min(#list,8)
local ph=n*ih+(n-1)*gp+pad*2
local disp=imgui.GetIO().DisplaySize
local y=p.y+fh+D(4)
if y+ph>disp.y then y=math.max(0,p.y-ph-D(4))end
imgui.SetNextWindowPos(V2(p.x,y))
imgui.SetNextWindowSize(V2(w,ph))
imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding,V2(pad,pad))
imgui.PushStyleVarVec2(imgui.StyleVar.ItemSpacing,V2(0,gp))
imgui.PushStyleVarFloat(imgui.StyleVar.PopupRounding,rad())
imgui.PushStyleVarFloat(imgui.StyleVar.PopupBorderSize,1)
imgui.PushStyleVarFloat(imgui.StyleVar.ScrollbarSize,D(6))
depth.alpha=depth.alpha+5
imgui.PushStyleColor(imgui.Col.PopupBg,v4(lerpColor(T.bg,T.panel,0.6),0.99))
imgui.PushStyleColor(imgui.Col.Border,v4(T.accent,0.55))
depth.col=depth.col+2
if imgui.BeginPopup('##pp'..id,imgui.WindowFlags.NoMove)then
local pl,iw=imgui.GetWindowDrawList(),imgui.GetContentRegionAvail().x
for i,name in ipairs(list)do
local a=imgui.GetCursorScreenPos()
if imgui.InvisibleButton('##'..id..'i'..i,V2(iw,ih))then cur=i;imgui.CloseCurrentPopup()end
hoverFx()
local on=i==cur
local h=animate('cbi'..id..i,imgui.IsItemHovered()and 1 or 0,18)
local k=math.max(on and 0.34 or 0,h*0.22)
if k>0.01 then
pl:AddRectFilled(a,V2(a.x+iw,a.y+ih),u32(T.accent,k),rad())
end
pl:AddText(V2(a.x+D(10),a.y+(ih-lh)/2),u32(on and WHITE or lerpColor(T.dim,T.text,0.45+0.55*h)),name)
if on then
local x,yy,q=a.x+iw-D(16),a.y+ih/2,D(4)
pl:AddLine(V2(x-q,yy),V2(x-q*0.2,yy+q*0.8),u32(T.accent2),2)
pl:AddLine(V2(x-q*0.2,yy+q*0.8),V2(x+q*1.2,yy-q*0.8),u32(T.accent2),2)
end
end
imgui.EndPopup()
end
imgui.PopStyleColor(2);depth.col=depth.col-2
imgui.PopStyleVar(5);depth.alpha=depth.alpha-5
return cur
end
function J.anyFail()
if J.failRev~=J.rev then
J.failRev,J.hasFail=J.rev,false
for _,r in ipairs(J.list)do if r.ok~=1 then J.hasFail=true;break end end
end
return J.hasFail
end
function J.filters(o,iw)
local p,k,sv,fl=J.period,J.kind,J.srv,J.fails
local gp=D(8)
local tries=ini.journal.tries or J.anyFail()
if not tries then J.fails=false end
local cols=tries and 4 or 3
local w=math.floor((iw-gp*(cols-1))/cols)
J.period=combo('jper',{'Сегодня','7 дней','30 дней','Всё время'},J.period,w)
imgui.SameLine(0,gp)
J.kind=combo('jkind',{'Всё имущество','Дома','Бизнесы','Транспорт'},J.kind,w)
imgui.SameLine(0,gp)
local list,cur={'Все серверы'},1
for i,n in ipairs(o.servers)do list[i+1]=n;if n==J.srv then cur=i+1 end end
cur=combo('jsrv',list,cur,w)
J.srv=cur>1 and list[cur]or''
if tries then
imgui.SameLine(0,gp)
if Button(J.fails and'Неудачи: видны'or'Неудачи: скрыты',w,math.max(imgui.GetFrameHeight(),D(30)),J.fails and'primary'or'secondary','jfails')then
J.fails=not J.fails
end
end
if p~=J.period or k~=J.kind or sv~=J.srv or fl~=J.fails then J.shown=60;J.edit=nil end
end
function J.settings(w)
Card('j_set',w,0,function(iw)
local prevW,c=HH.curW,ini.journal
HH.curW=iw
pushFont(fonts.h);imgui.Text('Запись');popFont(fonts.h)
HH.chk('Вести журнал',c,'on')
HH.chk('Записывать неудачные попытки',c,'tries')
HH.note('Журнал хранится только на вашем компьютере, файл config\\HirotoHelper\\journal.txt.')
HH.curW=prevW
end)
Card('j_files',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Данные');popFont(fonts.h)
local bw=math.floor((iw-D(10))/2)
local done=J.allAt and os.clock()-J.allAt<2
if Button(done and'Скопировано'or'Скопировать весь журнал',bw,D(34),'secondary','jall')then
local o={}
for _,r in ipairs(J.list)do o[#o+1]=J.copyText(r)end
J.copy(table.concat(o,'\n'));J.allAt=os.clock()
end
imgui.SameLine(0,D(10))
local armed=J.clrAt and os.clock()-J.clrAt<3
if Button(armed and'Точно удалить всё?'or'Очистить журнал',bw,D(34),'danger','jclr')then
if armed then J.list,J.bad,J.pend,J.edit,J.clrAt={},{},nil,nil,nil;sort();J.save()
else J.clrAt=os.clock()end
end
Dim('Перед очисткой остаётся копия: journal.txt.bak в той же папке.',iw)
end)
end
function J.tab(w)
imgui.SetCursorPosX(D(10))
local page=HH.segTabs({'Поимки','Настройки журнала'},J.page,w,'j_page_',D(38))
if page~=J.page then J.page=page;contentFade=0;scrollReset=true end
Gap(D(6))
if J.page==2 then J.settings(w);return end
local o=J.calc()
Card('j_top',w,0,function(iw)
local prevW=HH.curW
HH.curW=iw
J.tiles(o,iw)
HH.gap(2)
J.filters(o,iw)
HH.curW=prevW
end)
Card('j_list',w,0,function(iw,p)
local bw=D(170)
pushFont(fonts.h);imgui.Text('Поимки');popFont(fonts.h)
local save=imgui.GetCursorScreenPos()
imgui.SetCursorScreenPos(V2(p.x+w-cp()-bw,p.y+cp()-D(4)))
if Button('Добавить вручную',bw,D(32),'secondary','jadd')then
if J.edit and J.isNew then J.edit=nil else J.edit=nil;J.open(nil)end
end
imgui.SetCursorScreenPos(V2(save.x,save.y+D(4)))
if not ini.journal.on then
pushText(RED);imgui.Text('Запись выключена в настройках журнала.');popText()
end
if J.edit and J.isNew then J.editor(iw)end
if#J.list>0 then
J.qb=J.qb or imgui.new.char[64]()
if HH.input('##jfind',J.qb,63,iw)then
J.q=L(u8:decode(HH.ffi.string(J.qb))):gsub('^%s+',''):gsub('%s+$','')
J.shown=60
end
if J.qb[0]==0 then
local mn=imgui.GetItemRectMin()
imgui.GetWindowDrawList():AddText(V2(mn.x+D(10),mn.y+D(6)),u32(T.dim,0.65),'Поиск: номер, сервер, ник или слово из заметки')
end
end
if#J.list==0 then
Dim('Здесь пока пусто. Следующая поимка запишется сама, а прошлые можно добавить вручную.',iw)
elseif#o.rows==0 then Dim('По этим фильтрам ничего нет.',iw)end
for i=1,math.min(#o.rows,J.shown)do
local r=o.rows[i]
J.row(r,i,iw)
if(r.note or'')~=''and J.edit~=r then J.noteRow(r,iw)end
if J.edit==r and not J.isNew then J.editor(iw)end
end
if#o.rows>J.shown and Button('Показать ещё',iw,D(34),'secondary','jmore')then J.shown=J.shown+60 end
end)
end
J.load()
end
HH.J.setup()
function HH.newsEntries()
local info=HH.upd.info
local list={}
if type(info)~='table'then return list end
if type(info.history)=='table'then
for _,e in ipairs(info.history)do
if type(e)=='table'and e.version~=nil then
local ch={}
if type(e.changes)=='table'then
for _,c in ipairs(e.changes)do
if type(c)=='string'and c~=''then ch[#ch+1]=c end
end
elseif type(e.changes)=='string'and e.changes~=''then
ch[1]=e.changes
end
list[#list+1]={version=tostring(e.version),n=HH.remoteN(e),
date=type(e.date)=='string'and e.date or'',changes=ch}
end
end
end
if#list==0 and type(info.changelog)=='string'and info.changelog~=''then
list[1]={version=tostring(info.version or VERSION),n=HH.remoteN(info),
date='',changes={info.changelog}}
end
while#list>3 do table.remove(list)end
return list
end
function HH.newsBody(iw)
local U=HH.upd
local dl=imgui.GetWindowDrawList()
local AMBER={1.0,0.72,0.25}
pushFont(fonts.h);imgui.Text('Что нового');popFont(fonts.h)
local list=HH.newsEntries()
if#list==0 then
if U.checking then
Dim('Загружаем список изменений...',iw)
elseif U.failed then
Dim('Не удалось загрузить список изменений. Проверьте подключение к интернету.',iw)
else
Dim('Список изменений появится после проверки обновлений.',iw)
end
if not(U.checking or U.applying)then
imgui.Dummy(V2(1,D(4)))
if Button('Загрузить',D(150),D(34),'secondary','news_load')then HH.checkUpdates(true,true)end
end
return
end
Dim('Последние изменения скрипта. Список приходит с сервера обновлений.',iw)
imgui.Dummy(V2(1,D(6)))
local shown=#list
for i=1,shown do
local e=list[i]
local p=imgui.GetCursorScreenPos()
local vt='v'..e.version
pushFont(fonts.h)
local vs=imgui.CalcTextSize(vt)
dl:AddText(p,u32(T.accent2),vt)
popFont(fonts.h)
local tag,tcol
if e.n and e.n>VERSION_N then
tag,tcol='NEW',AMBER
elseif(e.n and e.n==VERSION_N)or e.version==VERSION then
tag,tcol='У ВАС',GREEN
end
if tag then
local ts=imgui.CalcTextSize(tag)
local pw,ph=ts.x+D(16),ts.y+D(4)
local a=V2(p.x+vs.x+D(10),p.y+(vs.y-ph)/2)
local b=V2(a.x+pw,a.y+ph)
dl:AddRectFilled(a,b,u32(tcol,0.18),ph/2)
dl:AddRect(a,b,u32(tcol,0.55),ph/2,RC_ALL,1)
dl:AddText(V2(a.x+D(8),a.y+D(2)),u32(tcol),tag)
end
if e.date~=''then
local ds=imgui.CalcTextSize(e.date)
dl:AddText(V2(p.x+iw-ds.x,p.y+(vs.y-ds.y)/2),u32(T.dim),e.date)
end
imgui.Dummy(V2(iw,vs.y+D(2)))
if#e.changes==0 then
Dim('Без описания.',iw)
else
for _,c in ipairs(e.changes)do Dim('•  '..c,iw)end
end
if i<shown then
imgui.Dummy(V2(1,D(6)))
local sp=imgui.GetCursorScreenPos()
dl:AddLine(sp,V2(sp.x+iw,sp.y),u32(T.accent,0.18),1)
imgui.Dummy(V2(1,D(8)))
end
end
end
HH.confRules={
{pat={'weather','settime','setweather','timeweather','погод'},fids={'settime'},what='смена погоды и времени'},
{pat={'fps'},fids={'fpsup'},what='FPS UP'},
{pat={'nametag','nicktag','nameplate'},fids={'fpsup'},what='скрытие ников'},
{pat={'antilag','antiload'},fids={'fpsup'},what='анти-загрузка (FPS UP)'},
{pat={'hideobj','removeobj','objectremov','objcleaner'},fids={'fpsup'},what='скрытие объектов (FPS UP)'},
{pat={'tuningoff','notuning'},fids={'fpsup'},what='удаление тюнинга (FPS UP)'},
{pat={'moneysep','moneyseparator','money_sep'},fids={'newmoneyseparator','oldmoneyseparator'},what='разделитель денег'},
{pat={'cursorpatch','sampcursor'},fids={'sampcursorpatch'},what='Samp-Cursor-Patch'},
{pat={'restoredialog','restore_dialog'},fids={'newrestoredialogs'},what='восстановление диалогов'},
{pat={'famcar'},fids={'delfamcarname'},what='DelFamCarName'},
{pat={'ctime','servertime'},fids={'servertime'},what='CTime (серверное время)'},
{pat={'vehiclehp','vehhp','carhp'},fids={'vehiclehp'},what='VehicleHP'},
{pat={'keyboard3','keyboard & mouse'},fids={'keysview'},what='экранная клавиатура'},
{pat={'skinchanger','skin changer','fskin'},test=function()return HH.SK.cfg.skin>=0 end,what='смена скина'},
{pat={'mipfix'},fids={'fpsup'},what='рябь на текстурах (FPS UP)'},
{pat={'checkpointeditor'},fids={'cpview'},what='вид чекпоинта'},
{pat={'visualaccessories'},test=function()return#HH.AC.cfg.worn>0 end,what='аксессуары'},
{pat={'keylogger'},fids={'keylogger'},what='KeyLogger'},
{pat={'pluschat'},fids={'pluschat'},what='плюс-чат'},
{pat={'quickenter'},fids={'quickenter'},what='QuickEnter'},
{pat={'battlepass'},fids={'antibattlepass'},what='анти баттл-пас'},
{pat={'cardoor','popcar'},fids={'popcardoors'},what='спиливание дверей'},
{pat={'captcha','kapch','капч'},fids={'timer','textcap','kapcheb','captrain'},what='работа с капчей'},
{pat={'lovl','ловл','catcher','arzhelper','arizonahelper'},fids=nil,what='другой помощник ловли'},
}
function HH.confScan()
local res={}
local okl,list=pcall(function()return script.list()end)
if okl and type(list)=='table'then
local me=thisScript()
for _,s in ipairs(list)do
local ok,name,file,dead,sid=pcall(function()return s.name,s.filename,s.dead,s.id end)
if ok and not dead and sid~=me.id then
local hay=HH.rlower(tostring(name or'')..' '..tostring(file or''))
if not hay:find('hiroto',1,true)then
local found={}
for _,r in ipairs(HH.confRules)do
local hit=false
for _,p in ipairs(r.pat)do
if hay:find(HH.rlower(u8:decode(p)),1,true)then hit=true;break end
end
if hit then
local active=r.fids==nil
if r.test then active=r.test()
elseif not active then
for _,id in ipairs(r.fids)do if HH.on(id)then active=true;break end end
end
if active then found[#found+1]=r.what end
end
end
if#found>0 then
res[#res+1]={name=tostring(name or file or'?'),file=tostring(file or''),what=table.concat(found,', ')}
end
end
end
end
end
HH.conf,HH.confAt=res,os.date('%H:%M:%S')
return res
end
function HH.confTick()
if not HH.confDue or os.clock()<HH.confDue then return end
HH.confDue=nil
local res=HH.confScan()
if#res>0 and ini.main.confwarn then
local names={}
for i=1,math.min(3,#res)do names[i]=u8(res[i].name)end
HH.toast('Возможен конфликт скриптов',table.concat(names,', ')..(#res>3 and(' и ещё '..(#res-3))or'')
..'. Подробности: «Настройки», страница «Работа хелпера».','warn',10)
end
end
function HH.confLine(text,col)
local pos=imgui.GetCursorScreenPos()
imgui.GetWindowDrawList():AddText(pos,u32(col),text)
imgui.Dummy(V2(1,imgui.GetTextLineHeight()+D(2)))
end
function HH.confBody(iw)
pushFont(fonts.h);imgui.Text('Совместимость');popFont(fonts.h)
imgui.Dummy(V2(1,D(4)))
Dim('Хелпер ищет среди загруженных скриптов те, что могут делать то же, что и его включённые функции, и мешать им.',iw)
imgui.Dummy(V2(1,D(6)))
if not HH.conf then
Dim('Проверка ещё не выполнялась.',iw)
elseif#HH.conf==0 then
HH.confLine('Конфликтов не найдено',GREEN)
else
for _,c in ipairs(HH.conf)do
HH.confLine(u8(c.name),{1.0,0.72,0.25})
Dim('Пересекается: '..c.what..(c.file~=''and('  ('..u8(c.file)..')')or''),iw)
imgui.Dummy(V2(1,D(4)))
end
Dim('Если что-то работает неправильно - выгрузите один из скриптов или выключите дублирующую функцию.',iw)
end
HH.infoRow('Последняя проверка',HH.confAt or'-',iw)
imgui.Dummy(V2(1,D(6)))
local prevW=HH.curW
HH.curW=iw
HH.chk('Предупреждать при запуске',ini.main,'confwarn')
HH.curW=prevW
imgui.Dummy(V2(1,D(6)))
if Button('Проверить сейчас',iw,D(36),'secondary','conf_scan')then HH.confScan()end
end
function HH.tabWork(w)
Card('ab_open',w,0,function(iw,p,h)
local f=HH.menuKey
local bw,dw,bh=D(170),D(130),D(34)
pushFont(fonts.h);imgui.Text('Клавиша открытия');popFont(fonts.h)
Gap(-D(6))
Dim('Открывает и закрывает хелпер. Команда /'..CMD..' работает всегда.',iw-bw-dw-D(24))
local x,y=p.x+w-cp()-bw,p.y+(h-bh)/2
if f.bindCode~=0x71 or(f.bindMods or 0)>0 then
imgui.SetCursorScreenPos(V2(x-D(8)-dw,y))
if Button('Вернуть F2',dw,bh,'secondary','menukey_def')then HH.setBind(f,0x71)end
end
imgui.SetCursorScreenPos(V2(x,y))
HH.bindToggle(f,bw,bh,'bind_')
end)
Card('ab_net',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Пользователи хелпера');popFont(fonts.h)
imgui.Dummy(V2(1,D(4)))
local N=HH.net
HH.infoRow('Сейчас онлайн',N.ok and tostring(N.online)or'-',iw)
HH.infoRow('За последние 24 часа',N.ok and tostring(N.total)or'-',iw)
HH.infoRow('Обновлено',N.last or'-',iw)
HH.infoRow('Хелпер-игроков рядом',tostring(#HH.lab.list),iw)
if N.err and N.err~=''then HH.infoRow('Ошибка',N.err,iw)end
imgui.Dummy(V2(1,D(8)))
local hl=ini.hhlabel
local function tgRow(id,ptr,key,text,tip)
if Toggle(id,ptr,tip)then hl[key]=ptr[0];dirty=true end
imgui.SameLine(0,D(10))
imgui.Text(text)
end
tgRow('hhlabel',HH.labOn,'enabled','Кристалл над игроками с хелпером',
'Показывать кристалл над игроками, которые пользуются хелпером')
Gap(-D(2))
Dim('Кристалл - объект в мире: уменьшается с расстоянием вместе с игроком и всегда висит над головой, '
..'не закрывая его. Его видят все, у кого включена эта настройка, над всеми, кто пользуется хелпером.',iw)
end)
Card('ab_conf',w,0,function(iw)HH.confBody(iw)end)
Card('ab_files',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Файлы');popFont(fonts.h)
Dim('Настройки, журнал и списки лежат в одной папке: moonloader\\config\\HirotoHelper. Её можно скопировать целиком, чтобы перенести хелпер на другой компьютер.',iw)
end)
end
local function tabAbout(w)
local U0=HH.upd
if not U0.info and not U0.checking and not U0.applying and not HH.newsTried then
HH.newsTried=true
HH.checkUpdates(true,true)
end
Card('ab_update',w,0,function(iw)
local U=HH.upd
local dl=imgui.GetWindowDrawList()
local AMBER={1.0,0.72,0.25}
local st=(U.applying and'apply')or(U.checking and'check')or(U.available and'new')
or(U.failed and'err')or(U.info and'ok')or'idle'
local col=({apply=T.accent,check=T.accent,new=AMBER,err=RED,ok=GREEN,idle=T.dim})[st]
local titles={apply='Загрузка обновления',check='Проверка обновлений',new='Доступно обновление',
err='Не удалось проверить',ok='Установлена последняя версия',idle='Обновления'}
local p=imgui.GetCursorScreenPos()
local isz=D(44)
local a,b=p,V2(p.x+isz,p.y+isz)
local pulse=HH.animOn()and(0.5+0.5*math.sin(animT*3))or 0.5
if st=='new'then GlowRect(dl,a,b,col,0.25+0.25*pulse,D(11),3,D(2))end
dl:AddRectFilled(a,b,u32(lerpColor(T.bg,col,0.28),0.95),D(11))
dl:AddRect(a,b,u32(col,0.55),D(11),RC_ALL,1)
local cx,cy=p.x+isz/2,p.y+isz/2
local gc,th=u32(col,1),math.max(2,D(2))
if st=='ok'then
dl:AddLine(V2(cx-D(8),cy),V2(cx-D(2),cy+D(6)),gc,th)
dl:AddLine(V2(cx-D(2),cy+D(6)),V2(cx+D(9),cy-D(6)),gc,th)
elseif st=='new'then
local off=HH.animOn()and math.sin(animT*4)*D(2)or 0
dl:AddLine(V2(cx,cy-D(9)+off),V2(cx,cy+D(7)+off),gc,th)
dl:AddLine(V2(cx-D(7),cy+off),V2(cx,cy+D(8)+off),gc,th)
dl:AddLine(V2(cx+D(7),cy+off),V2(cx,cy+D(8)+off),gc,th)
elseif st=='check'or st=='apply'then
for i=0,7 do
local ang=i/8*math.pi*2
local k=1-((animT*1.6-i/8)%1)
dl:AddCircleFilled(V2(cx+math.cos(ang)*D(10),cy+math.sin(ang)*D(10)),
D(2.5),u32(col,0.25+0.75*k),12)
end
else
local glyph=(st=='err')and'!'or'i'
pushFont(fonts.h)
local gs=imgui.CalcTextSize(glyph)
dl:AddText(V2(cx-gs.x/2,cy-gs.y/2),gc,glyph)
popFont(fonts.h)
end
local tx=p.x+isz+D(14)
pushFont(fonts.h)
local tlh=imgui.GetTextLineHeight()
dl:AddText(V2(tx,p.y+D(2)),u32(T.text),titles[st])
popFont(fonts.h)
local sy=p.y+D(2)+tlh+D(3)
if st=='new'and U.info then
local s1='v'..VERSION..'   >   '
dl:AddText(V2(tx,sy),u32(T.dim),s1)
dl:AddText(V2(tx+imgui.CalcTextSize(s1).x,sy),u32(col),'v'..tostring(U.info.version))
else
local sub=({
apply='Не закрывайте игру, скрипт перезагрузится сам',
check='Связываемся с сервером обновлений',
err='Проверьте подключение к интернету',
ok='Версия v'..VERSION,
idle=ini.main.autoupdate and'Проверка начнётся после входа на сервер'or'Автопроверка отключена',
})[st]
dl:AddText(V2(tx,sy),u32(T.dim),sub)
end
local pillT=(st=='new'and'NEW')or(st=='ok'and'АКТУАЛЬНО')or nil
if pillT then
local ps=imgui.CalcTextSize(pillT)
local pw,ph=ps.x+D(18),ps.y+D(6)
local pa=V2(p.x+iw-pw,p.y+D(2))
local pb=V2(pa.x+pw,pa.y+ph)
if st=='new'then
dl:AddRectFilled(pa,pb,u32(col,0.95),ph/2)
dl:AddText(V2(pa.x+D(9),pa.y+D(3)),u32({0.12,0.09,0.02}),pillT)
else
dl:AddRectFilled(pa,pb,u32(col,0.16),ph/2)
dl:AddRect(pa,pb,u32(col,0.55),ph/2,RC_ALL,1)
dl:AddText(V2(pa.x+D(9),pa.y+D(3)),u32(col),pillT)
end
end
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(iw,isz))
imgui.Dummy(V2(1,D(8)))
local sp=imgui.GetCursorScreenPos()
dl:AddLine(sp,V2(sp.x+iw,sp.y),u32(T.accent,0.18),1)
imgui.Dummy(V2(1,D(10)))
if st=='new'and U.info and type(U.info.changelog)=='string'and U.info.changelog~=''then
Dim('Что нового: '..U.info.changelog,iw)
imgui.Dummy(V2(1,D(6)))
end
HH.infoRow('Установленная версия','v'..VERSION..', автор '..CREATOR_NAME,iw)
HH.infoRow('Последняя проверка',U.last~=''and U.last or'-',iw)
imgui.Dummy(V2(1,D(8)))
local prevW=HH.curW
HH.curW=iw
HH.chk('Автоматическая проверка при запуске',ini.main,'autoupdate')
HH.curW=prevW
imgui.Dummy(V2(1,D(6)))
local busy=U.checking or U.applying
if U.available and U.info then
local bw=math.floor((iw-D(12))/2)
if Button(U.applying and'Загрузка...'or('Обновить до v'..tostring(U.info.version)),
bw,D(38),'primary','upd_apply')then
if not busy then U.apply=true end
end
imgui.SameLine(0,D(12))
if Button('Проверить снова',bw,D(38),'secondary','upd_check')then
if not busy then HH.checkUpdates(true)end
end
else
if Button(U.checking and'Проверка...'or'Проверить обновления',iw,D(38),'secondary','upd_check')then
if not busy then HH.checkUpdates(true)end
end
end
end)
Card('ab_news',w,0,function(iw)HH.newsBody(iw)end)
Card('ab_creator',w,0,function(iw)
pushFont(fonts.h);imgui.Text('Создатель');popFont(fonts.h)
Dim(CREATOR_NAME..' - автор Hiroto Helper. Новости, обновления и дополнительные материалы - в каналах автора.',iw)
local bw=math.floor((iw-D(12))/2)
if Button('YouTube',bw,D(38),'primary','about_youtube')then openUrl(YOUTUBE_URL)end
imgui.SameLine(0,D(12))
if Button('Telegram',bw,D(38),'secondary','about_telegram')then openUrl(TELEGRAM_URL)end
end)
end
HH.cache,HH.tb={},{}
HH.modals={}
HH.curW=0
HH.boxH={}
function HH.ptr(kind,id,val)
local p=HH.cache[id]
if not p then p=imgui.new[kind](val);HH.cache[id]=p end
p[0]=val
return p
end
function HH.clean(s)return(tostring(s):gsub('##.*$',''))end
function HH.cw()return HH.curW>0 and HH.curW or D(408)end
function HH.pushFrame()
imgui.PushStyleVarFloat(imgui.StyleVar.FrameBorderSize,1);depth.alpha=depth.alpha+1
imgui.PushStyleColor(imgui.Col.Border,v4(T.accent,0.38));depth.col=depth.col+1
end
function HH.popFrame()
imgui.PopStyleColor();depth.col=depth.col-1
imgui.PopStyleVar();depth.alpha=depth.alpha-1
end
function HH.row(label,fw,fn)
local cw=HH.cw()
local lab=HH.clean(label)
local fh=imgui.GetFrameHeight()
local rowH=math.max(fh,D(30))
local start=imgui.GetCursorScreenPos()
if lab~=''then
local lx=imgui.GetCursorPos().x
local wrapW=cw-fw-D(14)
local th=imgui.GetTextLineHeight()
local wrapped=imgui.CalcTextSize(lab).x>wrapW
imgui.SetCursorScreenPos(V2(start.x,start.y+(wrapped and 0 or(rowH-th)/2)))
imgui.PushTextWrapPos(lx+wrapW)
imgui.Text(lab)
imgui.PopTextWrapPos()
if wrapped then rowH=math.max(rowH,imgui.GetItemRectMax().y-start.y)end
end
imgui.SetCursorScreenPos(V2(start.x+cw-fw,start.y+(rowH-fh)/2))
local res=fn(fw)
imgui.SetCursorScreenPos(start)
imgui.Dummy(V2(cw,rowH))
return res
end
function HH.toggleRow(label,id,ptr,extra)
local cw=HH.cw()
local lab=HH.clean(label)
local start=imgui.GetCursorScreenPos()
local lx=imgui.GetCursorPos().x
local wrapW=cw-tgW()-D(16)
local th=imgui.GetTextLineHeight()
local rowH=math.max(tgH()+D(extra),th)
local wrapped=imgui.CalcTextSize(lab).x>wrapW
imgui.SetCursorScreenPos(V2(start.x,start.y+(wrapped and 0 or(rowH-th)/2)))
imgui.PushTextWrapPos(lx+wrapW)
imgui.Text(lab)
imgui.PopTextWrapPos()
if wrapped then rowH=math.max(rowH,imgui.GetItemRectMax().y-start.y)end
imgui.SetCursorScreenPos(V2(start.x+cw-tgW(),start.y+(rowH-tgH())/2))
local clicked=Toggle(id,ptr)
imgui.SetCursorScreenPos(start)
imgui.Dummy(V2(cw,rowH))
return clicked
end
function HH.chk(label,tbl,key,onChange)
local p=HH.ptr('bool','c_'..label..key,tbl[key])
local clicked=HH.toggleRow(label,'hm'..label..key,p,6)
if clicked then
tbl[key]=p[0];dirty=true
if onChange then onChange()end
return true
end
end
function HH.slider(label,tbl,key,lo,hi,fmt,isInt)
local p=HH.ptr('float','sf_'..label..key,tbl[key])
local cw=HH.cw()
local start=imgui.GetCursorScreenPos()
imgui.Dummy(V2(cw,1))
imgui.SetCursorScreenPos(start)
local ch=Slider(HH.clean(label),'m'..label..key,p,lo,hi,fmt,cw)
imgui.Dummy(V2(1,D(2)))
if ch then
local v=p[0]
if isInt then v=math.floor(v+0.5)end
if v~=tbl[key]then tbl[key]=v;dirty=true;return true end
end
end
function HH.sliderI(label,tbl,key,lo,hi)return HH.slider(label,tbl,key,lo,hi,'%.0f',true)end
function HH.sliderF(label,tbl,key,lo,hi,fmt)return HH.slider(label,tbl,key,lo,hi,fmt or'%.2f',false)end
function HH.inputI(label,tbl,key,lo,hi,w,step)
local p=HH.ptr('int','ii_'..label..key,tbl[key])
return HH.row(label,D(150),function(fw)
HH.pushFrame()
imgui.PushItemWidth(fw)
local ch=imgui.InputInt('##'..label..key,p,step or 1)
imgui.PopItemWidth()
HH.popFrame()
if ch then
local v=math.max(lo,math.min(hi,p[0]))
tbl[key]=v;p[0]=v;dirty=true
return true
end
end)
end
function HH.input(id,buf,size,w,flags)
HH.pushFrame()
imgui.PushItemWidth(w)
local ch=imgui.InputText(id,buf,size,flags or 0)
imgui.PopItemWidth()
HH.popFrame()
return ch
end
function HH.text(label,tbl,key,size,w,ascii)
size=size or 128
local id='t_'..label..key
local b=HH.tb[id]
if not b then
local s0=u8(tbl[key])
if#s0>=size then s0=s0:sub(1,size-1)end
b=imgui.new.char[size](s0);HH.tb[id]=b
end
local full=HH.clean(label)==''
local fw=full and HH.cw()or math.min(w or D(260),HH.cw()-D(120))
return HH.row(label,fw,function()
local ch=HH.input('##'..label..key,b,size-1,fw)
if ch then
local v=u8:decode(HH.ffi.string(b))
if ascii then v=v:gsub('[^%w_]','')end
tbl[key]=v;dirty=true
return true
end
end)
end
function HH.colRGB(label,tbl,key)
local p=HH.cache['cr_'..label]
if not p then p=imgui.new.float[3](0,0,0);HH.cache['cr_'..label]=p end
local c=tbl[key]
p[0],p[1],p[2]=bit.band(bit.rshift(c,16),255)/255,bit.band(bit.rshift(c,8),255)/255,bit.band(c,255)/255
local fl=imgui.ColorEditFlags and imgui.ColorEditFlags.NoInputs or 0
HH.row(label,imgui.GetFrameHeight(),function()
if imgui.ColorEdit3('##'..label,p,fl)then
tbl[key]=math.floor(p[0]*255+0.5)*65536+math.floor(p[1]*255+0.5)*256+math.floor(p[2]*255+0.5)
dirty=true
end
end)
end
function HH.colARGB(label,tbl,key)
local p=HH.cache['ca_'..label]
if not p then p=imgui.new.float[4](0,0,0,0);HH.cache['ca_'..label]=p end
local c=tbl[key]
p[0],p[1],p[2],p[3]=bit.band(bit.rshift(c,16),255)/255,bit.band(bit.rshift(c,8),255)/255,
bit.band(c,255)/255,bit.band(bit.rshift(c,24),255)/255
local fl=imgui.ColorEditFlags and imgui.ColorEditFlags.NoInputs or 0
HH.row(label,imgui.GetFrameHeight(),function()
if imgui.ColorEdit4('##'..label,p,fl)then
tbl[key]=math.floor(p[3]*255+0.5)*16777216+math.floor(p[0]*255+0.5)*65536
+math.floor(p[1]*255+0.5)*256+math.floor(p[2]*255+0.5)
dirty=true
end
end)
end
function HH.fontPick(label,tbl,key)
local fw=math.min(D(240),HH.cw()-D(120))
return HH.row(label,fw,function()
local changed=false
local cur=tostring(tbl[key]or'')
HH.pushFrame()
imgui.PushItemWidth(fw)
local flags=imgui.ComboFlags and imgui.ComboFlags.HeightLarge or 0
if imgui.BeginCombo('##fp'..label..key,u8(cur),flags)then
local fid='fpf_'..label..key
local buf=HH.tb[fid]
if not buf then buf=imgui.new.char[48]();HH.tb[fid]=buf end
imgui.PushItemWidth(-1)
imgui.InputText('##fpq'..label..key,buf,47)
imgui.PopItemWidth()
local q=HH.rlower(u8:decode(HH.ffi.string(buf)))
for i,name in ipairs(HH.sysFonts())do
if q==''or HH.rlower(name):find(q,1,true)then
if imgui.Selectable(u8(name)..'##fpi'..i,name==cur)then
tbl[key]=name;dirty=true;changed=true
end
end
end
imgui.EndCombo()
end
imgui.PopItemWidth()
HH.popFrame()
return changed
end)
end
function HH.flags(tbl,key,list)
local cw=HH.cw()
local dl=imgui.GetWindowDrawList()
local start=imgui.GetCursorScreenPos()
local ph,pd,gp=D(28),D(14),D(8)
local x,y=0,0
for _,f in ipairs(list)do
local on=bit.band(tbl[key],f[2])~=0
local ts=imgui.CalcTextSize(f[1])
local pw=ts.x+pd*2
if x>0 and x+pw>cw then x=0;y=y+ph+gp end
imgui.SetCursorScreenPos(V2(start.x+x,start.y+y))
local a=imgui.GetCursorScreenPos()
local clicked=imgui.InvisibleButton('##flg'..key..f[1],V2(pw,ph))
hoverFx()
local hv=animate('flh'..key..f[1],imgui.IsItemHovered()and 1 or 0,14)
local k=animate('flo'..key..f[1],on and 1 or 0,14,on and 1 or 0)
local b=V2(a.x+pw,a.y+ph)
dl:AddRectFilled(a,b,u32(lerpColor(T.bg,T.accent,0.10+0.12*hv)),ph/2)
if k>0.01 then GradRect(dl,a,b,T.accent,T.accent2,ph/2,k)end
dl:AddRect(a,b,u32(T.accent,0.30+0.30*math.max(hv,k)),ph/2,RC_ALL,1)
dl:AddText(V2(a.x+pd,a.y+(ph-ts.y)/2),u32(lerpColor(T.dim,WHITE,math.max(k,hv*0.5))),f[1])
if clicked then tbl[key]=bit.bxor(tbl[key],f[2]);dirty=true end
x=x+pw+gp
end
imgui.SetCursorScreenPos(start)
imgui.Dummy(V2(cw,y+ph))
end
HH.fontFlags={{'Жирный',1},{'Курсив',2},{'Обводка',4},{'Тень',8}}
function HH.note(s)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
imgui.Indent(D(11))
Dim(s,HH.cw()-D(11))
imgui.Unindent(D(11))
local e=imgui.GetItemRectMax()
dl:AddRectFilled(V2(p.x,p.y+D(1)),V2(p.x+D(3),e.y-D(1)),u32(T.accent,0.55),D(2))
end
function HH.head(text)
local cw=HH.cw()
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local ts=imgui.CalcTextSize(text)
dl:AddText(p,u32(T.accent2),text)
dl:AddLine(V2(p.x+ts.x+D(10),p.y+ts.y/2),V2(p.x+cw,p.y+ts.y/2),u32(T.accent,0.28),1)
imgui.Dummy(V2(cw,ts.y))
end
function HH.gap(n)imgui.Dummy(V2(1,D(n or 4)))end
function HH.btn(label,w,kind,id)
return Button(label,D(w),D(32),kind or'secondary','hh_'..(id or label))
end
function HH.bindButton(f,w)
if HH.bindToggle(f,D(w or 190),D(30),'hhb_')then
HH.gap(2)
HH.note('Нажмите клавишу, боковую кнопку мыши или сочетание с Ctrl, Alt, Shift. Backspace - убрать бинд, Esc - отмена.')
end
end
function HH.feat(id)return HH.featById[id]end
function HH.capItems()
local c=ini.captcha
local total=c.vcode+c.ncode
return{
{'Рекорд',c.record>0 and string.format('%.3f с',c.record)or'-'},
{'Верно',tostring(c.vcode)},
{'Неверно',tostring(c.ncode)},
{'Точность',total>0 and string.format('%.0f%%',c.vcode*100/total)or'-'},
}
end
function HH.stats()
local c=ini.captcha
local items=HH.capItems()
local cw=HH.cw()
local dl=imgui.GetWindowDrawList()
local start=imgui.GetCursorScreenPos()
local gp=D(8)
local tw,th=(cw-gp*3)/4,D(58)
for i,it in ipairs(items)do
local a=V2(start.x+(i-1)*(tw+gp),start.y)
local b=V2(a.x+tw,a.y+th)
dl:AddRectFilled(a,b,u32(lerpColor(T.bg,T.accent,0.10),0.9),rad())
dl:AddRect(a,b,u32(T.accent,0.28),rad(),RC_ALL,1)
pushFont(fonts.h)
local vs=imgui.CalcTextSize(it[2])
dl:AddText(V2(a.x+(tw-vs.x)/2,a.y+D(8)),u32(T.text),it[2])
popFont(fonts.h)
local ls=imgui.CalcTextSize(it[1])
dl:AddText(V2(a.x+(tw-ls.x)/2,a.y+th-ls.y-D(7)),u32(T.dim),it[1])
end
imgui.Dummy(V2(cw,th))
HH.gap(2)
if HH.btn('Сбросить статистику',200,'danger','statreset')then
c.record,c.vcode,c.ncode=0,0,0
dirty=true
end
end
function HH.box(id,w,fn)
local pad=D(16)
local p=imgui.GetCursorScreenPos()
local h=HH.boxH[id]or D(80)
local dl=imgui.GetWindowDrawList()
local r=rad()
local a,b=p,V2(p.x+w,p.y+h)
dl:AddRectFilled(a,b,u32(lerpColor(T.panel,T.card,0.80),0.85),r)
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.26),r,RC_ALL,1)
imgui.SetCursorScreenPos(V2(p.x+pad,p.y+pad))
imgui.BeginGroup();depth.group=depth.group+1
HH.curW=w-2*pad
fn()
imgui.EndGroup();depth.group=depth.group-1
HH.boxH[id]=imgui.GetItemRectSize().y+2*pad
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(w,h))
end
function HH.winHeader(title,desc,w,closeId)
local hp=imgui.GetCursorScreenPos()
imgui.Dummy(V2(w,1))
imgui.SetCursorScreenPos(hp)
pushFont(fonts.h);imgui.Text(title);popFont(fonts.h)
if desc and desc~=''then Dim(desc,w-D(44))end
local after=imgui.GetCursorScreenPos()
imgui.SetCursorScreenPos(V2(hp.x+w-D(30),hp.y))
local closed=CloseButton(closeId,D(30))
imgui.SetCursorScreenPos(after)
local lp=imgui.GetCursorScreenPos()
GradRect(imgui.GetWindowDrawList(),lp,V2(lp.x+D(52),lp.y+D(3)),T.accent,T.accent2,D(2),1)
imgui.Dummy(V2(w,D(3)))
imgui.Dummy(V2(1,D(2)))
return closed
end
function HH.winGlow()
local wpos,wsz=imgui.GetWindowPos(),imgui.GetWindowSize()
local a,b=wpos,V2(wpos.x+wsz.x,wpos.y+wsz.y)
local fdl=imgui.GetForegroundDrawList()
local R=math.max(D(10),D(ini.main.rounding))
GlowRect(fdl,a,b,lerpColor(T.accent,T.accent2,0.5),0.28,R,5,D(2))
ShadowRect(fdl,a,b,R,1.6)
HH.snowCap(fdl,a,b,R,6,D(9))
HH.icicles(fdl,a,b,R,9)
end
function HH.gearButton(f,p,w,h)
local size=D(30)
local x=p.x+w-cp()-tgW()-D(10)-(f.bind and(D(156)+D(10))or 0)-size
local y=p.y+(h-size)/2
local old=imgui.GetCursorScreenPos()
imgui.SetCursorScreenPos(V2(x,y))
local pos=imgui.GetCursorScreenPos()
local clicked=imgui.InvisibleButton('##gear_'..f.id,V2(size,size))
hoverFx('Настройки функции')
local hv=animate('gear'..f.id,imgui.IsItemHovered()and 1 or 0,16)
local dl=imgui.GetWindowDrawList()
local a,b=pos,V2(pos.x+size,pos.y+size)
dl:AddRectFilled(a,b,u32(lerpColor(T.card,T.accent,0.10+0.25*hv)),rad(),RC_ALL)
dl:AddRect(a,b,u32(T.accent2,0.32+0.30*hv),rad(),RC_ALL,1)
drawIcon(3,dl,pos.x+size/2,pos.y+size/2,u32(lerpColor(T.dim,WHITE,hv)),size*0.26)
imgui.SetCursorScreenPos(old)
if clicked then
if f.id=='fastmap'then HH.openMapEditor()else HH.modalReq=f.id end
end
end
function HH.fontBlock(tbl,id,lo,hi)
HH.fontPick('Шрифт##f'..id,tbl,'font')
HH.inputI('Размер##s'..id,tbl,'size',lo,hi)
HH.flags(tbl,'style',HH.fontFlags)
HH.note('Список - шрифты, установленные в Windows. Начните вводить название в поле сверху списка, чтобы найти шрифт.')
if HH.btn('Обновить список',170,'secondary','fr'..id)then HH.sysFonts(true)end
end
HH.modals.captrain={title='Тренировка капчи',draw=function()
HH.note('Кнопка запуска задаётся на карточке функции.')
HH.chk('Случайная задержка перед показом',ini.captcha,'randomDelay')
HH.note('Имитирует задержку сервера: 40-340 мс (без неё 34 мс).')
HH.chk('Капчи без нуля в конце',ini.captcha,'zero')
if ini.captcha.zero then
HH.sliderF('Шанс нуля',ini.captcha,'zeroChance',0.1,1.0,'%.1f',D(180))
HH.note('1.0 - всегда ноль, 0.1 - ноль выпадает редко.')
end
HH.chk('Результат в чат',ini.captcha,'timerChat')
HH.note('Открой чат и наведи курсор на строку с капчей: покажет время каждого нажатия.')
HH.chk('Результат на экран',ini.captcha,'timerScreen')
HH.chk('Показывать инфо-бар',ini.captcha,'showBar')
HH.gap();HH.stats()
end}
HH.modals.timer={title='Таймер ввода капчи',draw=function()
HH.chk('Показывать в чате',ini.captcha,'timerChat')
HH.chk('Показывать на экране',ini.captcha,'timerScreen')
HH.note('Если выключено всё, время всё равно пишется в чат.')
HH.gap();HH.stats()
end}
HH.modals.jt={title='Время в строке покупки',draw=function()
HH.note('Добавляет время ввода капчи к сообщению о покупке (дом, бизнес, транспорт).')
HH.chk('Также к сообщениям об ошибках',ini.captcha,'jtErrors')
HH.note('Например «Ответ неверный!» или «Этот дом уже куплен!».')
end}
HH.modals.textlovlya={title='Сообщение после покупки',draw=function()
HH.note('Текст уходит в чат сразу после успешной покупки. Пусто - стандартная фраза.')
HH.text('Текст##pt',ini.captcha,'purchaseText',128,D(300))
HH.inputI('Задержка, мс##pd',ini.captcha,'purchaseDelay',0,5000)
HH.note('Время и введённая капча добавляются отдельными функциями «Время в сообщении» и «Капча в сообщении».')
end}
HH.modals.kapcheb={title='Центрирование капчи',draw=function()
HH.note('Точка, куда переносится настоящая капча (экран 640x480).')
HH.inputI('X##kx',ini.captcha,'centerX',-200,1000)
HH.inputI('Y##ky',ini.captcha,'centerY',-200,1000)
if HH.btn('По умолчанию',160,'secondary','kdef')then
ini.captcha.centerX,ini.captcha.centerY=240,125
dirty=true
end
end}
HH.modals.pluschat={title='Плюс-чат',draw=function()
local p=ini.pluschat
HH.head('Шрифт')
HH.fontBlock(p,'pc',1,60)
HH.gap(4)
HH.head('Сообщения')
HH.inputI('Строк##pcl',p,'lines',1,20)
HH.chk('Показывать время сообщения',p,'timestamp')
HH.inputI('Убирать через, сек (0 - не убирать)##pct',p,'ttl',0,600)
HH.chk('Показывать все сообщения сервера',p,'showAll')
if not p.showAll then
HH.gap(4);HH.head('Ключевые слова');HH.note('Достаточно совпадения части строки.')
local words,remove={},nil
for w in p.words:gmatch('[^|]+')do words[#words+1]=w end
for i,w in ipairs(words)do
if Button('x',D(26),D(24),'secondary','hh_pcdel'..i)then remove=i end
imgui.SameLine(0,D(6))
imgui.Text(u8(w))
end
if remove then
table.remove(words,remove)
p.words=table.concat(words,'|');dirty=true
end
local b=HH.tb.pcnew
if not b then b=imgui.new.char[96]();HH.tb.pcnew=b end
HH.input('##pcnew',b,95,D(240))
imgui.SameLine(0,D(6))
if Button('Добавить',D(100),D(26),'primary','hh_pcadd')then
local v=u8:decode(HH.ffi.string(b)):gsub('|',''):match('^%s*(.-)%s*$')
if v~=''then
p.words=(p.words~=''and(p.words..'|')or'')..v;dirty=true
end
b[0]=0
end
end
HH.gap()
if HH.btn('Изменить расположение',220,'primary','pcpos')then
HH.clickPlace('pc',ini.pluschat,'Выберите расположение плюс-чата курсором и нажмите ЛКМ.')
HH.modalCur=nil;imgui.CloseCurrentPopup()
end
imgui.SameLine(0,D(8))
if HH.btn('Очистить',110,'secondary','pcclr')then HH.pcMsgs={}end
end}
HH.modals.servertime={title='CTime (серверное время)',draw=function()
local c=ini.ctime
HH.head('Шрифт')
HH.fontBlock(c,'ct',1,80)
HH.gap(4)
HH.head('Вид')
HH.colRGB('Цвет##ctc',c,'color')
HH.chk('Показывать миллисекунды',c,'ms')
HH.note('Время берётся из окна «/time». Пока его не открывали - показывается время ПК.')
HH.gap()
if HH.btn('Изменить расположение',220,'primary','ctpos')then
HH.clickPlace('ct',ini.ctime,'Выберите расположение времени курсором и нажмите ЛКМ.')
HH.modalCur=nil;imgui.CloseCurrentPopup()
end
end}
HH.modals.vehiclehp={title='VehicleHP',draw=function()
local v=ini.vehiclehp
HH.chk('Показывать HP транспорта',v,'hp')
HH.chk('Показывать скорость (км/ч)',v,'speed')
HH.chk('Показывать замок (LOCK / OPEN)',v,'lock')
HH.colRGB('Цвет текста##vhpc',v,'color')
HH.gap(4)
HH.head('Шрифт')
HH.fontBlock(v,'vhp',6,40)
end}
HH.modals.settime={title='Смена погоды и времени',draw=function()
local c=ini.cmds
HH.text('Команда времени##cst',c,'stime',24,D(160),true)
HH.text('Команда погоды##csw',c,'sweather',24,D(160),true)
HH.chk('Не давать серверу менять после моей установки',c,'lock')
HH.note('Работает после того, как вы один раз поставили время или погоду.')
HH.gap()
HH.sliderI('Час##sth',c,'hour',0,23)
if HH.btn('Применить время',170,'primary','hset')then HH.setTime(c.hour)end
HH.gap(4)
HH.sliderI('Погода##stw',c,'weather',0,45)
if HH.btn('Применить погоду',180,'primary','wset')then HH.setWeather(c.weather)end
if HH.lockHour or HH.lockWeather then
if HH.btn('Снять блокировку',170,'secondary','unlock')then
HH.lockHour,HH.lockWeather=nil,nil
ini.cmds.lockH,ini.cmds.lockW=-1,-1;dirty=true
end
end
end}
HH.modals.fogdist={title='Fogdist',draw=function()
local fd=ini.fogdist
HH.note('Бинд отправляет в чат «/fogdist» с одним из двух значений и переключает их при каждом нажатии.')
HH.inputI('Дальность 1##fd1',fd,'first',0,3600)
HH.inputI('Дальность 2##fd2',fd,'second',0,3600)
HH.note(string.format('Пример: /fogdist %d',fd.first))
local f=HH.feat('fogdist')
if f then HH.gap();HH.bindButton(f,220)end
end}
HH.modals.carejector={title='Авто-выкидывание',draw=function()
local e=ini.eject
HH.sliderI('Задержка, мс##ei',e,'interval',0,10000)
HH.chk('Только пассажиры моей машины',e,'onlyMine')
HH.chk('Выключать после успешного выкидывания',e,'autooff')
HH.chk('Скрывать сообщения о флуде и попытках',e,'suppress')
HH.chk('Сообщение в чат после выкидывания',e,'chatsucc')
if e.chatsucc then HH.text('##et',e,'succtext',128,D(300))end
HH.gap()
HH.chk('Не выкидывать игроков из игнор-листа',e,'useignore')
local b=HH.tb.ejnick
if not b then b=imgui.new.char[32]();HH.tb.ejnick=b end
HH.input('##ejnick',b,31,D(200))
imgui.SameLine(0,D(6))
if Button('В игнор',D(100),D(26),'primary','hh_ejadd')then
HH.ejAdd(u8:decode(HH.ffi.string(b)))
b[0]=0
end
if#HH.ejList==0 then Dim('Игнор-лист пуст')end
local remove
for i,nick in ipairs(HH.ejList)do
if Button('x',D(26),D(24),'secondary','hh_ejdel'..i)then remove=i end
imgui.SameLine(0,D(6))
imgui.Text(u8(nick))
end
if remove then HH.ejRemove(remove)end
HH.gap()
HH.sliderF('Игроки рядом, м##ed',e,'dist',1,100,'%.0f')
local px,py,pz=getCharCoordinates(PLAYER_PED)
local shown=0
for _,ped in ipairs(getAllChars())do
if shown>=8 then break end
if doesCharExist(ped)and ped~=PLAYER_PED then
local ok,id=sampGetPlayerIdByCharHandle(ped)
if ok then
local nick=sampGetPlayerNickname(id)
local x,y,z=getCharCoordinates(ped)
local d=getDistanceBetweenCoords3d(px,py,pz,x,y,z)
if d<=e.dist and not HH.ejIgnored(nick)then
shown=shown+1
if Button('В игнор',D(90),D(24),'secondary','hh_ejn'..id)then HH.ejAdd(nick)end
imgui.SameLine(0,D(6))
imgui.Text(u8(string.format('[%d] %s - %.1f м',id,nick,d)))
end
end
end
end
end}
HH.modals.limit={title='Лимит',draw=function()
local l=ini.limit
HH.inputI('Первый лимит##l1',l,'first',0,500)
HH.inputI('Второй лимит##l2',l,'second',0,500)
HH.note('Бинд отправляет «/limit первый», ждёт 100 мс и отправляет «/limit второй». Работает только в транспорте.')
end}
function HH.refChk(label,ref,fn)
local clicked=HH.toggleRow(label,'hr'..label,ref,4)
if clicked then
if fn then
local ok,err=pcall(fn)
if not ok then print('[HirotoHelper] FPS UP: '..tostring(err))end
end
HH.FPS.env.markDirty()
return true
end
end
function HH.refSlider(label,ref,lo,hi,fmt,fn)
local cw=HH.cw()
local start=imgui.GetCursorScreenPos()
imgui.Dummy(V2(cw,1))
imgui.SetCursorScreenPos(start)
local ch=Slider(HH.clean(label),'mr'..label,ref,lo,hi,fmt,cw)
imgui.Dummy(V2(1,D(2)))
if ch then
if fn then pcall(fn)end
HH.FPS.env.markDirty()
end
end
HH.FPS.tabNames={'Основное','Объекты','Тюнинг','Ники','Графика','Эффекты','Прочее'}
function HH.FPS.drawTuning()
local TN,t=HH.TUN,HH.FPS.env.tun
local function upd()TN.soon=true end
HH.head('Удаление тюнинга')
if not TN.ok then
HH.note('В этой версии MoonLoader нет нужных функций. Обнови MoonLoader.')
return
end
HH.refChk('Скрывать тюнинг на машинах',t.on,upd)
HH.note('Быстро скрыть или показать тюнинг можно командой /tunoff.')
if not t.on[0]then return end
if TN.active()then HH.note(string.format('Сейчас скрыто: деталей %d, объектов %d.',TN.parts,TN.objects))end
HH.gap(6)
HH.head('Что скрывать')
HH.refChk('Обвес: спойлеры, бамперы, пороги, капоты, выхлоп',t.parts,upd)
HH.refChk('Диски',t.wheels,upd)
HH.refChk('Рисунки на кузове',t.paint,upd)
HH.refChk('Объекты на машинах: неон, фигуры',t.objects,upd)
HH.refChk('Цвет фар и стробоскопы',t.lights,upd)
HH.note('Цвет фар скрывается у машин, которые появятся после включения.')
HH.refChk('Нитро и гидравлика',t.func,upd)
HH.refChk('Скрывать и на своей машине',t.mine,upd)
HH.note('Перед тюнинг-салоном выключи «Скрывать и на своей машине», иначе не увидишь, что ставишь.')
if not t.objects[0]then return end
local keep,list=TN.keepSet(),{}
for m,n in pairs(TN.models)do list[#list+1]={m,n}end
for m in pairs(keep)do if not TN.models[m]then list[#list+1]={m,0}end end
if#list==0 then return end
table.sort(list,function(a,b)return a[1]<b[1]end)
HH.gap(6)
HH.head('Объекты на машинах рядом')
HH.note('Если скрылось лишнее, выключи эту модель.')
for _,it in ipairs(list)do
local p=HH.ptr('bool','tunm'..it[1],not keep[it[1]])
if HH.toggleRow(string.format('Модель %d, рядом: %d',it[1],it[2]),'tunm'..it[1],p,4)then TN.keepToggle(it[1])end
end
end
function HH.FPS.drawTab(i)
local E=HH.FPS.env
if i==1 then
HH.head('Аксессуары')
local function acsFn()
if not E.enabled[0]then return end
local myId=E.getMyId()
if myId then
if E.acsMine[0]then E.objectsRemoveAll(myId)else E.objectsAddAll(myId)end
end
if not E.acsOther[0]then E.objectsAddAll(nil)end
end
HH.refChk('Скрывать свои аксессуары',E.acsMine,acsFn)
HH.refChk('Скрывать чужие аксессуары',E.acsOther,acsFn)
elseif i==2 then
HH.head('Скрытие и удаление объектов')
HH.refChk('Скрывать лавки и ларьки',E.objLavki,function()
E.rebuildObjSet()
if not E.objectRulesActive()then E.restoreObjects()end
end)
HH.note('Объект выгружается через DestroyObject; если не вышло, он прячется и теряет коллизию. Вернуть выгруженные объекты можно обновлением зоны стрима.')
elseif i==3 then
HH.FPS.drawTuning()
elseif i==4 then
HH.head('Никнеймы и ID над головами')
HH.refChk('Скрывать ники и ID всех игроков',E.hideAllNameTags,function()
E.applyNameTagState(not E.hideAllNameTags[0])
end)
HH.note('Быстро переключить можно командой /hnickall.')
elseif i==5 then
HH.head('Дальность прорисовки и LOD')
HH.refChk('Менять прорисовку, туман и LOD',E.visOn,E.applyVisibility)
if E.visOn[0]then
HH.refSlider('Дальность прорисовки',E.visDraw,35.0,2000.0,'%.0f',E.applyVisibilityValues)
HH.refSlider('Туман',E.visFog,-2000.0,2000.0,'%.0f',E.applyVisibilityValues)
HH.refSlider('Мировые LOD',E.visLod,0.0,2000.0,'%.0f',E.applyVisibilityValues)
HH.refSlider('LOD транспорта',E.visVehLod,0.0,200.0,'%.0f',E.applyVisibilityValues)
HH.note('Быстро менять можно командами /dd, /fd, /ld и /vld.')
end
HH.gap(6)
HH.head('Постобработка и свет')
HH.refChk('Отключить постобработку',E.postfxOff,E.applyPostfx)
HH.refChk('Отключить точечный свет',E.noPointLight,E.applyPointLight)
HH.gap(6)
HH.head('Рябь вдалеке')
HH.refChk('Убрать рябь на текстурах вдалеке',E.mipFix)
if HH.MIP.dead then HH.note('Не получилось, функция остановлена. Подробности в moonloader.log.')end
HH.gap(6)
HH.head('Тени')
for _,sh in ipairs(E.SHADOWS)do
HH.refChk(sh[2],E.shadowRefs[sh[1]],E.applyShadows)
end
HH.gap(6)
HH.head('Растительность')
HH.refChk('Убрать деревья и кусты',E.vegHide,E.applyVegetation)
HH.gap(6)
HH.head('Задержка кадра')
HH.refChk('Патч задержки кадра',E.frameDelayOn,E.applyFrameDelay)
elseif i==6 then
for gi,group in ipairs(E.FX_GROUPS)do
HH.head(group[1])
for _,fx in ipairs(group[2])do
HH.refChk(fx[2],E.fxRefs[fx[1]],E.applyFx)
end
if gi<#E.FX_GROUPS then HH.gap(6)end
end
else
HH.head('Охранники и NPC')
HH.refChk('Поднимать охранников и NPC на +1000 по Z',E.hideGuards,function()
if not E.hideGuards[0]then E.restoreGuards()end
end)
HH.gap(6)
HH.head('Anti-Loading')
HH.refChk('Восстановление после зависания на загрузке',E.antiLoadingOn)
end
end
HH.modals.fpsup={title='FPS UP',width=function()return D(660)end,draw=function()
if not HH.FPS.ok then
HH.note('Модуль FPS UP не загрузился. Подробности смотри в консоли MoonLoader.')
return
end
if not HH.FPS.env.enabled[0]then
HH.note('Функция выключена. Включи тумблер «FPS UP» на карточке, чтобы настройки применялись.')
HH.gap(6)
end
local cw=HH.cw()
HH.FPS.tab=HH.segTabs(HH.FPS.tabNames,HH.FPS.tab,cw,'fpst')
HH.gap(8)
imgui.BeginChild('##fpsbody',V2(cw,D(330)),false)
local prev=HH.curW
HH.curW=cw-D(14)
local ok,err=pcall(HH.FPS.drawTab,HH.FPS.tab)
HH.curW=prev
imgui.EndChild()
if not ok then error(err,0)end
end}
HH.modals.fastmap={title='Фаст-мап',draw=function()end}
function HH.cols2(left,right)
local cw,gp=HH.cw(),D(20)
local half=math.floor((cw-gp)/2)
local p=imgui.GetCursorScreenPos()
local bottom=p.y
HH.curW=half
for i,fn in ipairs({left,right})do
imgui.SetCursorScreenPos(V2(p.x+(i-1)*(half+gp),p.y))
imgui.BeginGroup();depth.group=depth.group+1
fn()
imgui.EndGroup();depth.group=depth.group-1
bottom=math.max(bottom,imgui.GetItemRectMax().y)
end
HH.curW=cw
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(cw,bottom-p.y))
end
function HH.argbU32(c)
return HH.labPack(bit.band(bit.rshift(c,16),255)/255,bit.band(bit.rshift(c,8),255)/255,
bit.band(c,255)/255,bit.band(bit.rshift(c,24),255)/255*curAlpha)
end
function HH.wpPreview(c)
local cw,h=HH.cw(),D(92)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local a,b=p,V2(p.x+cw,p.y+h)
dl:AddRectFilled(a,b,u32({0.16,0.19,0.18}),rad())
dl:AddRect(a,b,u32(T.accent,0.35),rad(),RC_ALL,1)
dl:PushClipRect(a,b,true)
local ground=p.y+h*0.74
local x0,x1=p.x+D(46),p.x+cw-D(74)
local meter=D(17)
local body=u32({0.75,0.80,0.85},0.9)
dl:AddRectFilled(V2(x0-D(5),ground-meter*1.35),V2(x0+D(5),ground),body,D(4))
dl:AddCircleFilled(V2(x0,ground-meter*1.6),D(6),body,16)
local y0,y1=ground-c.lineFromH*meter,ground-c.lineToH*meter
if c.lineOn then
dl:AddLine(V2(x0,y0),V2(x1,y1),HH.argbU32(c.lineColor),c.lineWidth)
end
local rr=math.min(D(40),math.max(D(13),c.markerRadius*D(28)))
local px,py
for i=0,32 do
local a1=i/32*math.pi*2
local x,y=x1+math.cos(a1)*rr,ground+math.sin(a1)*rr*0.35
if px then dl:AddLine(V2(px,py),V2(x,y),HH.argbU32(c.markerColor),c.markerWidth)end
px,py=x,y
end
if c.lineOn then
local col=HH.argbU32(c.dotOwn and c.dotColor or c.lineColor)
for _,d in ipairs({{c.dotStart,x0,y0},{c.dotEnd,x1,y1}})do
if d[1]then
local pos=V2(d[2],d[3])
dl:AddCircleFilled(pos,c.dotPx/2,col,24)
end
end
end
if c.showDistance then
local ts=imgui.CalcTextSize('23 м')
dl:AddText(V2(x1-ts.x/2,ground-ts.y-D(16)),u32(WHITE),'23 м')
end
dl:PopClipRect()
imgui.Dummy(V2(cw,h))
end
HH.wpSwatches={0xFFFFFF,0xFF4B4B,0xFF9A2E,0xFFE04A,0x4BE07A,0x3FD0FF,0x8B7BFF,0xFF6FC3}
function HH.wpColorRow(c)
local dl=imgui.GetWindowDrawList()
local p=imgui.GetCursorScreenPos()
local d,gp=D(24),D(9)
local a1=T.accent
local list={math.floor(a1[1]*255+0.5)*65536+math.floor(a1[2]*255+0.5)*256+math.floor(a1[3]*255+0.5)}
for _,v in ipairs(HH.wpSwatches)do list[#list+1]=v end
dl:AddText(V2(p.x,p.y+(d-imgui.GetTextLineHeight())/2),u32(T.dim),'Один цвет для всего')
local x=p.x+HH.cw()-#list*d-(#list-1)*gp
for i,rgb in ipairs(list)do
imgui.SetCursorScreenPos(V2(x,p.y))
if imgui.InvisibleButton('##wpsw'..i,V2(d,d))then
for _,k in ipairs({'markerColor','lineColor','dotColor'})do
c[k]=math.floor(c[k]/16777216)*16777216+rgb
end
dirty=true
end
hoverFx(i==1 and'Цвет темы меню'or nil)
local hv=animate('wpsw'..i,imgui.IsItemHovered()and 1 or 0,14)
local cc=V2(x+d/2,p.y+d/2)
dl:AddCircleFilled(cc,d/2-D(2)+hv*D(2),HH.argbU32(0xFF000000+rgb),24)
dl:AddCircle(cc,d/2,u32(T.text,0.25+0.5*hv),24,1)
x=x+d+gp
end
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(HH.cw(),d))
end
HH.wpDefaults={lineWidth=2,lineColor=0xFFFFFFFF,hideDistance=50.0,groundOffset=0.03,markerRadius=0.4,
markerWidth=2,markerColor=0xFFFFFFFF,markerSegments=24,autoRotate=true,autoRemove=true,
showDistance=true,lineOn=true,lineFromH=0.0,lineToH=0.0,dotStart=true,dotEnd=true,dotPx=9,
dotOwn=false,dotColor=0xFFFFFFFF}
HH.wpPage=1
HH.wpPages={
function(w)
HH.cols2(function()
HH.sliderF('Размер круга, м##wr',w,'markerRadius',0.3,6.0,'%.1f')
HH.sliderI('Толщина круга##wmw',w,'markerWidth',1,6)
HH.sliderF('Высота над землёй, м##wg',w,'groundOffset',0.0,0.2)
end,function()
HH.sliderF('Видна не дальше, м##wd',w,'hideDistance',5,1000,'%.0f')
HH.sliderI('Гладкость круга##wsg',w,'markerSegments',8,120)
HH.colARGB('Цвет круга##wmc',w,'markerColor')
end)
HH.chk('Показывать расстояние до метки',w,'showDistance')
end,
function(w)
HH.chk('Рисовать линию от игрока до метки',w,'lineOn')
HH.cols2(function()
HH.sliderF('Высота у персонажа, м##wlf',w,'lineFromH',0.0,2.0,'%.2f')
HH.sliderI('Толщина линии##wlw',w,'lineWidth',1,6)
end,function()
HH.sliderF('Высота у метки, м##wlt',w,'lineToH',0.0,3.0,'%.2f')
HH.colARGB('Цвет линии##wlc',w,'lineColor')
end)
HH.note('Высота у персонажа: 0 - ноги, 1 - пояс, 1.7 - голова.')
HH.gap(4)
HH.head('Кружочки на концах линии')
HH.cols2(function()
HH.chk('В начале, у персонажа',w,'dotStart')
HH.sliderI('Размер кружочков, пикс.##wdp',w,'dotPx',4,30)
end,function()
HH.chk('В конце, у метки',w,'dotEnd')
HH.chk('Свой цвет',w,'dotOwn')
if w.dotOwn then HH.colARGB('Цвет кружочков##wdc',w,'dotColor')end
end)
if not w.lineOn then HH.note('Линия выключена, поэтому кружочков не видно.')end
end,
function(w)
HH.chk('Поворачивать персонажа к метке после телепорта',w,'autoRotate')
HH.chk('Удалять метку, когда дошёл до неё',w,'autoRemove')
HH.gap(2)
if HH.btn('Сбросить настройки трейсера',250,'danger','wpreset')then
for k,v in pairs(HH.wpDefaults)do w[k]=v end
dirty=true
end
end,
}
HH.modals.wpline={title='Трейсер до метки',width=function()return D(560)end,draw=function()
local w=ini.wpline
local f=HH.feat('wpline')
if not f.enabled[0]then
HH.note('Функция выключена. Включи тумблер на карточке, чтобы трейсер появился в игре.')
end
HH.wpPreview(w)
HH.wpColorRow(w)
HH.gap(2)
local status='Метка не поставлена'
if wplineHasWp then
local x,y,z=getCharCoordinates(PLAYER_PED)
status=string.format('Метка стоит, до неё %.0f м',math.sqrt((x-wplineX)^2+(y-wplineY)^2+(z-wplineZ)^2))
end
HH.head(status)
if HH.btn(wplineHasWp and'Переставить сюда'or'Поставить здесь',165,'primary','wpme')then
wplineSetPoint(getCharCoordinates(PLAYER_PED))
end
imgui.SameLine(0,D(8))
if HH.btn('Убрать',110,'danger','wpoff')then wplineHasWp=false;wplineLeft=false end
imgui.SameLine(0,D(8))
if HH.bindToggle(f,HH.cw()-D(165+110+16),D(32),'hhb_')then
HH.note('Нажмите клавишу, боковую кнопку мыши или сочетание с Ctrl, Alt, Shift. Backspace - убрать бинд, Esc - отмена.')
end
HH.gap(4)
local cw=HH.cw()
HH.wpPage=HH.segTabs({'Метка','Линия','Поведение'},HH.wpPage,cw,'wppg')
HH.gap(2)
local bodyH=clamp(imgui.GetIO().DisplaySize.y-D(530),D(170),D(378))
imgui.BeginChild('##wpbody',V2(cw,bodyH),false)
HH.curW=cw-D(14)
local ok,err=pcall(HH.wpPages[HH.wpPage],w)
HH.curW=cw
imgui.EndChild()
if not ok then error(err,0)end
end}
HH.msRows={
{'Чат','chat',true},{'Диалоги','dialogs',true},{'TextDraw','textdraws',true},
{'3D Text','texts3d',true},{'Object Material','object_material',false},
{'CEF глобальный','cef_global',true},{'CEF HUD','cef_hud',true},
{'CEF ввод в диалоге','cef_inputs',true},{'CEF трейд','cef_trade',true},
}
function HH.msRow(label,name,hasPfx)
local m=ini.moneysep
HH.row(label,D(176),function()
local ids,idp='ms_s_'..name,'ms_p_'..name
local bs=HH.tb[ids]
if not bs then bs=imgui.new.char[8](u8(HH.msDecSep(m['sep_'..name])));HH.tb[ids]=bs end
if HH.input('##'..ids,bs,7,D(80))then
m['sep_'..name]=HH.msEncSep(u8:decode(HH.ffi.string(bs)));dirty=true
end
if hasPfx then
imgui.SameLine(0,D(10))
local bp=HH.tb[idp]
if not bp then bp=imgui.new.char[16](u8(HH.msDecSep(m['pfx_'..name])));HH.tb[idp]=bp end
if HH.input('##'..idp,bp,15,D(86))then
m['pfx_'..name]=HH.msEncSep(u8:decode(HH.ffi.string(bp)));dirty=true
end
end
end)
end
HH.modals.newmoneyseparator={title='NewMoneySeparator',width=function()return D(560)end,draw=function()
local m=ini.moneysep
HH.note('После включения и смены настроек перезайдите на сервер: уже созданные текстдравы, 3D-тексты и окна CEF полностью обновятся только после перезахода.')
HH.gap(6)
HH.head('Модули')
HH.chk('Чат',m,'chat')
HH.chk('Диалоги',m,'dialogs')
HH.chk('TextDraw',m,'textdraws')
HH.chk('3D Text',m,'texts3d')
HH.chk('CEF HUD',m,'cefhud')
HH.chk('Стандартный худ (деньги GTA)',m,'gtasync')
HH.chk('CEF глобальный',m,'cefglobal')
HH.chk('CEF ввод в диалоге',m,'cefinputs')
HH.chk('CEF трейд',m,'ceftrade')
HH.gap(6)
HH.head('Разделитель и символ')
HH.note('В каждой строке слева разделитель тысяч, справа символ перед суммой. Пустой разделитель - число без разделения.')
for _,r in ipairs(HH.msRows)do HH.msRow(r[1],r[2],r[3])end
HH.gap(2)
HH.note("Примеры: '.' - 1.234.567,  ' ' - 1 234 567,  пусто - 1234567.")
HH.note('Для «CEF ввод в диалоге» и «CEF трейд» новые символы применятся только после перезахода на сервер.')
HH.gap()
if HH.btn('Применить к CEF',170,'primary','msapply')then HH.msReinject()end
imgui.SameLine(0,D(8))
if HH.btn('Сбросить',120,'danger','msreset')then HH.msReset()end
end}
HH.winSize={}
function HH.winFit(id,x,y)
local disp,sz=imgui.GetIO().DisplaySize,HH.winSize[id]
if not sz then return x,y end
return clamp(x,0,math.max(0,disp.x-sz[1])),clamp(y,0,math.max(0,disp.y-sz[2]))
end
function HH.winPlace(id,defX,defY,pivot)
local x,y=tonumber(ini.winpos[id..'_x']),tonumber(ini.winpos[id..'_y'])
if x and y then
x,y=HH.winFit(id,x,y)
imgui.SetNextWindowPos(V2(x,y),imgui.Cond.Always,V2(0,0))
else
imgui.SetNextWindowPos(V2(defX,defY),imgui.Cond.Always,V2(pivot,pivot))
end
end
function HH.winDrag(id)
local io,pos,sz=imgui.GetIO(),imgui.GetWindowPos(),imgui.GetWindowSize()
HH.winSize[id]={sz.x,sz.y}
local mx,my=io.MousePos.x,io.MousePos.y
local d=HH.winDragged
if d and d.id==id then
if not imgui.IsMouseDown(0)then HH.winDragged=nil;return end
if not d.moved and math.abs(mx-d.mx)+math.abs(my-d.my)<3 then return end
d.moved=true
local x,y=HH.winFit(id,mx-d.dx,my-d.dy)
ini.winpos[id..'_x'],ini.winpos[id..'_y']=math.floor(x),math.floor(y)
dirty=true
return
end
local inside=mx>=pos.x and my>=pos.y and mx<=pos.x+sz.x and my<=pos.y+sz.y
local hf=imgui.HoveredFlags and imgui.HoveredFlags.ChildWindows or 1
if imgui.IsMouseClicked(0)and inside and imgui.IsWindowHovered(hf)
and not imgui.IsAnyItemHovered()and not imgui.IsAnyItemActive()then
if imgui.IsMouseDoubleClicked(0)then
ini.winpos[id..'_x'],ini.winpos[id..'_y']=nil,nil
dirty=true
else
HH.winDragged={id=id,dx=mx-pos.x,dy=my-pos.y,mx=mx,my=my}
end
end
end
local function drawFeatureModals(wp,W,H)
if HH.modalReq then
HH.modalCur,HH.modalReq=HH.modalReq,nil
HH.cache,HH.tb={},{}
HH.modalClose=nil
anim['mfade']=0
imgui.OpenPopup('##hhm')
end
local id=HH.modalCur
if not id then return end
local m=HH.modals[id]
if not m then HH.modalCur=nil;return end
local R=math.max(D(10),D(ini.main.rounding))
local ma=animate('mfade',1,12,0)
local MW=m.width and m.width()or D(440)
pushA(ma)
local io=imgui.GetIO()
HH.winPlace(id,io.DisplaySize.x/2,io.DisplaySize.y/2,0.5)
imgui.PushStyleVarFloat(imgui.StyleVar.WindowRounding,R)
imgui.PushStyleVarFloat(imgui.StyleVar.PopupRounding,R)
imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize,1.5)
imgui.PushStyleVarFloat(imgui.StyleVar.PopupBorderSize,1.5)
imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding,V2(D(22),D(18)))
depth.alpha=depth.alpha+5
imgui.PushStyleColor(imgui.Col.Border,v4(lerpColor(T.accent,T.accent2,0.5),0.65));depth.col=depth.col+1
local opened=imgui.BeginPopupModal('##hhm',nil,imgui.WindowFlags.AlwaysAutoResize+imgui.WindowFlags.NoMove
+imgui.WindowFlags.NoCollapse+imgui.WindowFlags.NoTitleBar+imgui.WindowFlags.NoSavedSettings)
imgui.PopStyleColor();depth.col=depth.col-1
imgui.PopStyleVar(5);depth.alpha=depth.alpha-5
if opened then
local snap=snapshot()
local failed=false
pushFont(fonts.body)
HH.winGlow()
local feat=HH.feat(id)
if HH.winHeader(m.title,feat and feat.desc,MW,'mdl')then HH.modalClose=true end
if not show then
HH.modalClose=true
else
local used=imgui.GetCursorScreenPos().y-imgui.GetWindowPos().y
local maxH=math.floor(io.DisplaySize.y-D(40)-used-D(38)-D(18)-D(12))
local need=HH.boxH['m_'..id]
local ok,err
if need and maxH>D(120)and need>maxH then
imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding,V2(0,0))
imgui.BeginChild('##mscroll',V2(MW+D(16),maxH),false)
imgui.PopStyleVar()
ok,err=pcall(HH.box,'m_'..id,MW,m.draw)
if not ok then recover(snap)end
imgui.EndChild()
imgui.Dummy(V2(1,D(4)))
else
ok,err=pcall(HH.box,'m_'..id,MW,m.draw)
end
if not ok then
recover(snap);failed=true
print('[HirotoHelper] окно «'..tostring(id)..'»: '..tostring(err))
HH.modalClose=true
end
end
if not failed and HH.modalCur then
local fp=imgui.GetCursorScreenPos()
local bw,bh=D(150),D(38)
local lh=imgui.GetTextLineHeight()
local fdl=imgui.GetWindowDrawList()
fdl:AddText(V2(fp.x+D(2),fp.y+bh/2-lh),u32(T.dim,0.8),'Esc - закрыть окно')
fdl:AddText(V2(fp.x+D(2),fp.y+bh/2+1),u32(T.dim,0.8),'Тяни за пустое место - двигать')
imgui.SetCursorScreenPos(V2(fp.x+MW-bw,fp.y))
if Button('Готово',bw,bh,'primary','hh_close')then HH.modalClose=true end
end
if not failed then popFont(fonts.body)end
HH.winDrag(id)
if HH.modalClose then
HH.winDragged=nil
imgui.CloseCurrentPopup()
HH.modalCur,HH.modalClose=nil,nil
if dirty then save()end
end
imgui.EndPopup()
end
popA(1)
end
function HH.openMapEditor()
local f=HH.feat('fastmap')
if f and not f.enabled[0]then
HH.featSet('fastmap',true)
msg('Фаст-мап включён для настройки.')
end
HH.mapEdit=true
HH.cache,HH.tb={},{}
setShow(false)
end
function HH.closeMapEditor()
HH.mapEdit=false
HH.HirotoBindCapture=nil
if dirty then save()end
end
function HH.setBind(f,code)
HH.HirotoBindCapture=f
HH.HirotoSetUnifiedBinding(code)
end
function HH.mapTiles(m)
if HH.mapPrev==nil and HH.mapPrevState=='ok'then
local ok,tex=pcall(imgui.CreateTextureFromFile,HH.assetPath('maps_preview.png'))
HH.mapPrev=ok and tex or false
end
local cw,gp,cols=HH.cw(),D(10),3
local w=math.floor((cw-gp*(cols-1))/cols)
local ih,h=math.floor(w/2),math.floor(w/2)+D(26)
local p0,dl=imgui.GetCursorScreenPos(),imgui.GetWindowDrawList()
local cur=HH.mapSel()
for i,it in ipairs(HH.MAPS)do
local x=p0.x+((i-1)%cols)*(w+gp)
local y=p0.y+math.floor((i-1)/cols)*(h+gp)
imgui.SetCursorScreenPos(V2(x,y))
if imgui.InvisibleButton('##mapt'..i,V2(w,h))and cur~=it then
m.map,cur,dirty=it.id,it,true
HH.assetRetry(it.file)
end
hoverFx()
local sel=animate('mapts'..i,cur==it and 1 or 0,12)
local hv=animate('mapth'..i,imgui.IsItemHovered()and 1 or 0,12)
local a,b=V2(x,y),V2(x+w,y+h)
dl:AddRectFilled(a,b,u32(lerpColor(T.card,T.accent,0.08+0.12*hv+0.2*sel)),rad())
if HH.mapPrev then
dl:AddImageRounded(HH.mapPrev,a,V2(b.x,y+ih),V2(0,it.pic/8),V2(1,(it.pic+1)/8),
u32(WHITE,0.75+0.25*math.max(hv,sel)),rad(),3)
end
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.2+0.3*hv+0.5*sel),rad(),RC_ALL,1+sel)
local st=cur==it and HH.ASSETS[it.file].state
local label=st=='wait'and'Скачивается'or st=='fail'and'Не скачалась'or it.name
local ts=imgui.CalcTextSize(label)
dl:AddText(V2(x+(w-ts.x)/2,y+ih+(h-ih-ts.y)/2),u32(cur==it and T.text or T.dim),label)
end
imgui.SetCursorScreenPos(p0)
local rows=math.ceil(#HH.MAPS/cols)
imgui.Dummy(V2(cw,rows*h+(rows-1)*gp))
end
function HH.rgbU32(c)
return u32({bit.band(bit.rshift(c,16),255)/255,bit.band(bit.rshift(c,8),255)/255,bit.band(c,255)/255})
end
HH.mapIcons={
playerNew={
[false]=function(dl,x,y,k)
local bk,wh=u32({0,0,0}),u32(WHITE)
dl:AddCircleFilled(V2(x,y+k*0.3),k*0.62,bk,24)
dl:AddTriangleFilled(V2(x-k*0.56,y+k*0.05),V2(x,y-k),V2(x+k*0.56,y+k*0.05),bk)
dl:AddCircleFilled(V2(x,y+k*0.3),k*0.42,wh,24)
dl:AddTriangleFilled(V2(x-k*0.38,y+k*0.12),V2(x,y-k*0.66),V2(x+k*0.38,y+k*0.12),wh)
end,
[true]=function(dl,x,y,k)
local p={V2(x,y-k*0.8),V2(x+k*0.6,y+k*0.7),V2(x,y+k*0.36),V2(x-k*0.6,y+k*0.7)}
for pass=1,2 do
local col,w=u32(pass==1 and{0,0,0}or WHITE),k*(pass==1 and 0.36 or 0.17)
for i=1,4 do
dl:AddLine(p[i],p[i%4+1],col,w)
dl:AddCircleFilled(p[i],w/2,col,12)
end
end
end,
},
cpNew={
[false]=function(dl,x,y,k)
local c=ini.fastmap
local h=math.min(c.cpSize/2*k/10,k*1.25)
dl:AddRectFilled(V2(x-h,y-h),V2(x+h,y+h),u32({0,0,0}))
h=h-math.max(1,k*0.1)
dl:AddRectFilled(V2(x-h,y-h),V2(x+h,y+h),HH.rgbU32(c.cpColor))
end,
[true]=function(dl,x,y,k)
local c=ini.fastmap
local big=math.max(c.ringSize,c.dotSize)/2
local z=math.min(k/12,k*1.4/big)
local w=math.min(c.ringWidth,c.ringSize/2)*z
dl:AddCircle(V2(x,y),c.ringSize/2*z-w/2,HH.rgbU32(c.ringColor),48,w)
if c.dotSize>0 then dl:AddCircleFilled(V2(x,y),c.dotSize/2*z,HH.rgbU32(c.dotColor),32)end
end,
},
}
function HH.mapIconRow(m,key)
local gp,h=D(10),D(86)
local w=math.floor((HH.cw()-gp)/2)
local p0,dl=imgui.GetCursorScreenPos(),imgui.GetWindowDrawList()
for i,new in ipairs({false,true})do
local x=p0.x+(i-1)*(w+gp)
imgui.SetCursorScreenPos(V2(x,p0.y))
if imgui.InvisibleButton('##mapi'..key..i,V2(w,h))and m[key]~=new then m[key],dirty=new,true end
hoverFx()
local sel=animate('mapis'..key..i,m[key]==new and 1 or 0,12)
local hv=animate('mapih'..key..i,imgui.IsItemHovered()and 1 or 0,12)
local a,b=V2(x,p0.y),V2(x+w,p0.y+h)
dl:AddRectFilled(a,b,u32(lerpColor(T.card,T.accent,0.08+0.12*hv+0.2*sel)),rad())
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.2+0.3*hv+0.5*sel),rad(),RC_ALL,1+sel)
HH.mapIcons[key][new](dl,x+w/2,p0.y+D(34),D(20))
local label=new and'Обновлённый'or'Обычный'
local ts=imgui.CalcTextSize(label)
dl:AddText(V2(x+(w-ts.x)/2,b.y-ts.y-D(8)),u32(m[key]==new and T.text or T.dim),label)
end
imgui.SetCursorScreenPos(p0)
imgui.Dummy(V2(HH.cw(),h))
end
function HH.mapEditorBody(f,m)
local MW=D(440)
if HH.winHeader('Настройки карты','Вид, линия до чекпоинта и клавиша фаст-мапа. Карта видна, пока открыто это окно.',MW,'mapx')then
HH.closeMapEditor()
return
end
HH.box('mapbox',MW,function()
HH.mapPage=HH.segTabs({'Карта','Игрок','Чекпоинт','Линия','Клавиша'},HH.mapPage or 1,HH.cw(),'mappg')
HH.gap(2)
if HH.mapPage==1 then
HH.mapTiles(m)
HH.gap(4)
HH.inputI('Размер карты##msize',m,'sizeOffset',-4000,4000,nil,10)
HH.sliderI('Прозрачность##malpha',m,'alpha',0,255)
HH.note(string.format('Смещение: X=%d  Y=%d',math.floor(m.offsetX),math.floor(m.offsetY)))
HH.note('Перетаскивание карты - зажать ЛКМ и потянуть, колесо мыши - изменение размера. Размер и место меняются только здесь, в игре карта закреплена.')
elseif HH.mapPage==2 then
HH.head('Значок игрока')
HH.mapIconRow(m,'playerNew')
elseif HH.mapPage==3 then
HH.mapIconRow(m,'cpNew')
HH.gap(2)
if m.cpNew then
HH.head('Круг')
HH.colRGB('Цвет##mrc',m,'ringColor')
HH.cols2(function()HH.sliderI('Размер##mrs',m,'ringSize',10,60)end,
function()HH.sliderF('Толщина##mrw',m,'ringWidth',1,10,'%.1f')end)
HH.head('Точка')
HH.colRGB('Цвет##mdc',m,'dotColor')
HH.sliderI('Размер##mds',m,'dotSize',0,40)
else
HH.colRGB('Цвет##mcc',m,'cpColor')
HH.sliderI('Размер##mcs',m,'cpSize',6,40)
end
if HH.btn('Вернуть цвет и размер',200,'secondary','mcdef')then
if m.cpNew then
m.ringColor,m.ringSize,m.ringWidth,m.dotColor,m.dotSize=0xFF2D3D,20,2.5,0xFF2D3D,6
else m.cpColor,m.cpSize=0xFA3C3C,12 end
HH.cache,dirty={},true
end
HH.note('Пока чекпоинта нет, на карте показан пример.')
elseif HH.mapPage==4 then
HH.chk('Линия от меня до чекпоинта',m,'gpsLine')
if m.gpsLine then
HH.cols2(function()
HH.sliderI('Толщина##mgw',m,'gpsWidth',1,8)
end,function()
HH.colARGB('Цвет##mgc',m,'gpsColor')
end)
HH.chk('Расстояние возле чекпоинта##mgd',m,'gpsDist')
HH.note('Пока чекпоинта нет, здесь показан пример.')
end
else
if f then
HH.bindButton(f,200)
imgui.SameLine(0,D(8))
if Button('По умолчанию',D(150),D(30),'secondary','hh_mapdef')then
HH.setBind(f,0x43)
msg('Бинд сброшен: C')
end
end
HH.gap(2)
HH.chk('Держать зажатой',m,'hold')
HH.note(m.hold and'Карта отображается, пока клавиша зажата.'or'Карта включается и выключается нажатием клавиши.')
end
HH.gap(6)
if Button('Сохранить',D(120),D(32),'primary','hh_mapsave')then
save()
msg(string.format('Карта сохранена: size=%d x=%d y=%d alpha=%d',math.floor(m.sizeOffset),
math.floor(m.offsetX),math.floor(m.offsetY),math.floor(m.alpha)))
end
imgui.SameLine(0,D(8))
if Button('Сбросить позицию',D(160),D(32),'secondary','hh_mapreset')then
m.offsetX,m.offsetY=0,0
dirty=true
end
imgui.SameLine(0,D(8))
if Button('Закрыть',D(100),D(32),'secondary','hh_mapclose')then HH.closeMapEditor()end
end)
end
function HH.drawMapEditor()
if not HH.mapEdit then return end
curAlpha=1
local R=math.max(D(10),D(ini.main.rounding))
HH.winPlace('mapedit',D(20),D(20),0)
imgui.PushStyleColor(imgui.Col.WindowBg,v4(T.panel,0.98))
imgui.PushStyleColor(imgui.Col.Border,v4(lerpColor(T.accent,T.accent2,0.5),0.65))
imgui.PushStyleVarFloat(imgui.StyleVar.WindowRounding,R)
imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize,1.5)
imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding,V2(D(22),D(18)))
imgui.Begin('##hhmapedit',nil,imgui.WindowFlags.AlwaysAutoResize+imgui.WindowFlags.NoCollapse+imgui.WindowFlags.NoMove
+imgui.WindowFlags.NoTitleBar+imgui.WindowFlags.NoSavedSettings)
imgui.PopStyleVar(3)
imgui.PopStyleColor(2)
local snap=snapshot()
pushFont(fonts.body)
HH.winGlow()
local ok,err=pcall(HH.mapEditorBody,HH.feat('fastmap'),ini.fastmap)
if ok then
popFont(fonts.body)
else
recover(snap)
print('[HirotoHelper] редактор карты: '..tostring(err))
HH.mapEdit=false
end
HH.winDrag('mapedit')
imgui.End()
end
HH.KV={hit={},lvl={},cache={},log={}}
function HH.KV.setup()
local KV=HH.KV
KV.names={'Полная','Без нумпада','Капча','Нумпад','Своя'}
local CUSTOM=5
local function letters(s)
local t={}
for ch in s:gmatch('.')do t[#t+1]={ch,ch:byte()}end
return t
end
local function row(...)
local t={}
for _,part in ipairs({...})do
if type(part)=='table'and type(part[1])=='table'then
for _,k in ipairs(part)do t[#t+1]=k end
else
t[#t+1]=part
end
end
return t
end
local function fkeys(a,b)
local t={}
for i=a,b do t[#t+1]={'F'..i,0x6F+i}end
return t
end
local TILDE,TAB,CAPS={'`',0xC0},{'Tab',0x09,1.5},{'Caps',0x14,1.75}
local main={x=0,y=0,rows={
row({'Esc',0x1B},1,fkeys(1,4),0.5,fkeys(5,8),0.5,fkeys(9,12)),
row(TILDE,letters('1234567890'),{'-',0xBD},{'=',0xBB},{'Back',0x08,2}),
row(TAB,letters('QWERTYUIOP'),{'[',0xDB},{']',0xDD},{'\\',0xDC,1.5}),
row(CAPS,letters('ASDFGHJKL'),{';',0xBA},{"'",0xDE},{'Enter',0x0D,2.25,ext=false}),
row({'Shift',0xA0,2.25},letters('ZXCVBNM'),{',',0xBC},{'.',0xBE},{'/',0xBF},{'Shift',0xA1,2.75}),
row({'Ctrl',0xA2,1.25},{'Win',0x5B,1.25},{'Alt',0xA4,1.25},{'',0x20,6.25},
{'Alt',0xA5,1.25},{'Win',0x5C,1.25},{'Menu',0x5D,1.25},{'Ctrl',0xA3,1.25}),
}}
local nav={x=15.25,y=0,rows={
row({'Prt',0x2C},{'Scr',0x91},{'Pau',0x13}),
row({'Ins',0x2D},{'Home',0x24},{'PgUp',0x21}),
row({'Del',0x2E},{'End',0x23},{'PgDn',0x22}),
{},
row(1,{'up',0x26,arrow=0}),
row({'left',0x25,arrow=3},{'down',0x28,arrow=2},{'right',0x27,arrow=1}),
}}
local function pad(x,y)
return{x=x,y=y,rows={
row({'Num',0x90},{'/',0x6F},{'*',0x6A},{'-',0x6D}),
row({'7',0x67},{'8',0x68},{'9',0x69},{'+',0x6B,1,2}),
row({'4',0x64},{'5',0x65},{'6',0x66}),
row({'1',0x61},{'2',0x62},{'3',0x63},{'Ent',0x0D,1,2,ext=true}),
row({'0',0x60,2},{'.',0x6E}),
}}
end
local captcha={x=0,y=0,rows={row(letters('1234567890'),0.25,{'N',0x4E},{'Enter',0x0D,2})}}
local LAYOUTS={{main,nav,pad(18.5,1)},{main,nav},{captcha},{pad(0,0)}}
local function keysOf(n)
local c=KV.cache[n]
if c then return c end
if n==CUSTOM then
c=KV.customKeys()
KV.cache[n]=c
return c
end
c={w=0,h=0}
for _,block in ipairs(LAYOUTS[n])do
for r,line in ipairs(block.rows)do
local x,y=block.x,block.y+r-1
for _,k in ipairs(line)do
if type(k)=='number'then
x=x+k
else
local w,h=k[3]or 1,k[4]or 1
c[#c+1]={text=k[1],vk=k[2],ext=k.ext,arrow=k.arrow,x=x,y=y,w=w,h=h}
x=x+w
c.h=math.max(c.h,y+h)
end
c.w=math.max(c.w,x)
end
end
end
KV.cache[n]=c
return c
end
KV.keysOf=keysOf
local CW,CH=22.5,7
local function codeOf(k)return string.format('%02X%s',k.vk,k.ext and'e'or'')end
local byCode={}
for _,k in ipairs(keysOf(1))do byCode[codeOf(k)]=k end
function KV.parse(s)
local list={}
for code,x,y,w,h in tostring(s):gmatch('(%x%xe?):([%d%.]+):([%d%.]+):([%d%.]+):([%d%.]+)')do
local k=byCode[code]
x,y,w,h=tonumber(x),tonumber(y),tonumber(w),tonumber(h)
if k and x and y and w and h and#list<110 then
list[#list+1]={text=k.text,vk=k.vk,ext=k.ext,arrow=k.arrow,code=code,
w=clamp(w,1,8),h=clamp(h,1,2),x=clamp(x,0,CW-1),y=clamp(y,0,CH-1)}
end
end
return list
end
local function cust()
if not KV.cust then KV.cust=KV.parse(ini.keysview.custom)end
return KV.cust
end
local function custSave()
local t={}
for _,k in ipairs(cust())do t[#t+1]=string.format('%s:%g:%g:%g:%g',k.code,k.x,k.y,k.w,k.h)end
ini.keysview.custom=table.concat(t,' ')
KV.cache[CUSTOM],KV.lvl,dirty=nil,{},true
end
function KV.customKeys()
local list,x0,y0=cust(),math.huge,math.huge
for _,k in ipairs(list)do x0,y0=math.min(x0,k.x),math.min(y0,k.y)end
local c={w=1,h=1}
for i,k in ipairs(list)do
c[i]={text=k.text,vk=k.vk,ext=k.ext,arrow=k.arrow,x=k.x-x0,y=k.y-y0,w=k.w,h=k.h}
c.w,c.h=math.max(c.w,k.x-x0+k.w),math.max(c.h,k.y-y0+k.h)
end
return c
end
local function custFind(code)
for i,k in ipairs(cust())do if k.code==code then return i end end
end
local function custAdd(src)
local list,x,y=cust(),0,0
for _,k in ipairs(list)do y=math.max(y,k.y)end
for _,k in ipairs(list)do if k.y==y then x=math.max(x,k.x+k.w)end end
if x+src.w>CW then x,y=0,math.min(CH-1,y+1)end
list[#list+1]={text=src.text,vk=src.vk,ext=src.ext,arrow=src.arrow,code=codeOf(src),
x=x,y=y,w=src.w,h=src.h}
KV.sel=#list
custSave()
end
local function custFrom(n)
KV.cust,KV.sel={},nil
for _,k in ipairs(keysOf(n))do
KV.cust[#KV.cust+1]={text=k.text,vk=k.vk,ext=k.ext,arrow=k.arrow,code=codeOf(k),x=k.x,y=k.y,w=k.w,h=k.h}
end
custSave()
end
local NAMES={[0x01]='ЛКМ',[0x02]='ПКМ',[0x04]='СКМ',[0x05]='Мышь 4',[0x06]='Мышь 5',[0x20]='Пробел',
[0x26]='Вверх',[0x28]='Вниз',[0x25]='Влево',[0x27]='Вправо',[0x08]='Backspace',[0x14]='CapsLock',
[0x2C]='PrtSc',[0x13]='Pause',[0x91]='ScrollLock',[0x90]='NumLock',[0x5D]='Menu',
[0xA1]='Shift (пр.)',[0xA3]='Ctrl (пр.)',[0xA5]='Alt (пр.)'}
for _,k in ipairs(keysOf(1))do
if not NAMES[k.vk]then
NAMES[k.vk]=(k.vk>=0x60 and k.vk<=0x6F and'Num 'or'')..k.text
end
end
local function nameOf(vk)return NAMES[vk]or string.format('0x%02X',vk)end
local MOUSE={[0x201]=0x01,[0x203]=0x01,[0x204]=0x02,[0x206]=0x02,[0x207]=0x04,[0x209]=0x04}
local secret
local function addLog(vk)
local ok,s=pcall(secret)
if not ok or s then return end
local log=KV.log
log[#log+1]={vk=vk,t=os.clock()}
while#log>20 do table.remove(log,1)end
end
addEventHandler('onWindowMessage',function(id,wp,lp)
if not KV.on and not KV.logOn then return end
if id==0x100 or id==0x104 then
local scan,ext=bit.band(bit.rshift(lp,16),255),bit.band(bit.rshift(lp,24),1)==1
if wp==0x10 then wp=scan==0x36 and 0xA1 or 0xA0
elseif wp==0x11 then wp=ext and 0xA3 or 0xA2
elseif wp==0x12 then wp=ext and 0xA5 or 0xA4
elseif wp==0x0D then KV.enterExt=ext end
KV.hit[wp]=os.clock()
if KV.logOn and bit.band(bit.rshift(lp,30),1)==0 then HH.safe(addLog,wp)end
elseif id==0x008 then
KV.hit={}
elseif KV.logOn and ini.keylog.mouse then
local vk=MOUSE[id]
if id==0x20B or id==0x20D then vk=bit.rshift(wp,16)%65536==1 and 0x05 or 0x06 end
if vk then HH.safe(addLog,vk)end
end
end)
function secret()
if not sampIsLocalPlayerSpawned()then return true end
if not sampIsDialogActive()then return false end
if sampGetCurrentDialogType()==3 then return true end
local cap=HH.rlower(tostring(sampGetDialogCaption()or''))
return cap:find(KV.sPass,1,true)~=nil or cap:find(KV.sPin,1,true)~=nil or cap:find('pin',1,true)~=nil
or cap:find('password',1,true)~=nil
end
KV.sPass,KV.sPin=HH.rlower(HH.dec('парол')),HH.rlower(HH.dec('пин-код'))
local function readKeys(dt)
local now=os.clock()
if not KV.secAt or now-KV.secAt>0.1 or now<KV.secAt then
local ok,s=pcall(secret)
KV.secAt,KV.secret=now,not ok or s
end
KV.blind=KV.secret or(isGameWindowForeground and not isGameWindowForeground())
KV.step=HH.animOn()and dt/0.14 or 1
if KV.blind then KV.hit,KV.lvl={},{}end
end
local function level(vk,id)
if KV.blind then return 0 end
local h=KV.hit[vk]
local down=isKeyDown(vk)or(h and os.clock()-h<0.05)
local v=down and 1 or math.max(0,(KV.lvl[id]or 0)-KV.step)
KV.lvl[id]=v
return v
end
local function argb(c)
return{bit.band(bit.rshift(c,16),255)/255,bit.band(bit.rshift(c,8),255)/255,bit.band(c,255)/255}
end
local function palette(c)
if c.theme then
return{key=lerpColor(T.bg,{0,0,0},0.25),act=T.accent,act2=T.accent2,text=WHITE,
line=lerpColor(T.accent,T.accent2,0.5),a=c.opacity}
end
local act=argb(c.actColor)
return{key=argb(c.keyColor),act=act,act2=act,text=argb(c.txtColor),line=act,a=c.opacity}
end
local function cell(dl,a,b,v,P,r)
local k=(a.x+b.x)/2/math.max(1,imgui.GetIO().DisplaySize.x)
dl:AddRectFilled(a,b,u32(lerpColor(P.key,lerpColor(P.act,P.act2,k),v),P.a*(0.82+0.18*v)),r)
dl:AddRect(a,b,u32(lerpColor(P.line,WHITE,v*0.5),P.a*(0.45+0.4*v)),r,RC_ALL,1)
end
local function label(dl,text,cx,cy,maxW,size,P)
local base=D(16)
local ts=imgui.CalcTextSize(text)
local s=math.min(size,base*maxW/math.max(1,ts.x))
local k=s/base
dl:AddTextFontPtr(fonts.body,s,V2(math.floor(cx-ts.x*k/2+0.5),math.floor(cy-ts.y*k/2+0.5)),
u32(P.text,math.min(1,P.a+0.15)),text)
end
local function drawKey(dl,k,a,b,v,P,u)
cell(dl,a,b,v,P,math.max(2,u*0.2))
local cx,cy=(a.x+b.x)/2,(a.y+b.y)/2
if k.arrow then
local q,w=u*0.17,k.arrow*math.pi/2
local function pt(x,y)return V2(cx+x*math.cos(w)-y*math.sin(w),cy+x*math.sin(w)+y*math.cos(w))end
dl:AddTriangleFilled(pt(0,-q),pt(q,q*0.8),pt(-q,q*0.8),u32(P.text,math.min(1,P.a+0.15)))
elseif k.text~=''then
label(dl,k.text,cx,cy,b.x-a.x-u*0.1,#k.text>1 and u*0.4 or u*0.5,P)
end
end
local function keyRect(k,p,u)
local gap=math.max(1,math.floor(u*0.09+0.5))
local a=V2(p.x+k.x*u,p.y+k.y*u)
return a,V2(a.x+k.w*u-gap,a.y+k.h*u-gap)
end
local function drawKeyboard(dl,p,u,P)
for i,k in ipairs(keysOf(ini.keysview.layout))do
local a,b=keyRect(k,p,u)
local v=level(k.vk,i)
if k.ext~=nil and v>0 and(KV.enterExt or false)~=k.ext then v=0;KV.lvl[i]=0 end
drawKey(dl,k,a,b,v,P,u)
end
end
local LW,LH=8.6,1.25
local function drawLog(dl,p,u,P,w,h)
local c,log=ini.keylog,KV.log
local now=os.clock()
if KV.move and#log==0 then
log={{vk=0x57,t=now-1.2},{vk=0xA0,t=now-0.8},{vk=0x20,t=now-0.35}}
end
local right=p.x+w/2>imgui.GetIO().DisplaySize.x/2
local gap,size=math.max(1,u*0.12),u*0.62
local n=math.min(#log,c.limit)
for i=0,n-1 do
local e,nxt=log[#log-i],log[#log-i+1]
local y1=p.y+h-i*LH*u
local y0=y1-LH*u+gap
local fade=n>=c.limit and math.min(1,(n-i)/math.min(4,c.limit))or 1
local down=i==0 and not KV.blind and isKeyDown(e.vk)
local name=nameOf(e.vk)
local tw=imgui.CalcTextSize(name).x*size/D(16)
local time=c.time and(nxt and nxt.t or now)-e.t
local tstr=time and time<10 and string.format('%.3f',time)or nil
local ts=size*0.72
local sw=tstr and imgui.CalcTextSize(tstr).x*ts/D(16)+u*0.35 or 0
local bw=tw+u*0.7
local x0=right and p.x+w-bw or p.x
local a,b=V2(x0,y0),V2(x0+bw,y1)
if c.bg then
dl:AddRectFilled(a,b,u32(down and P.act or P.key,P.a*fade),u*0.22)
dl:AddRect(a,b,u32(P.line,P.a*fade*0.5),u*0.22,RC_ALL,1)
end
local cy=(y0+y1)/2
local function txt(s,x,sz,col,al)
local pos=V2(math.floor(x+0.5),math.floor(cy-imgui.GetTextLineHeight()*sz/D(16)/2+0.5))
dl:AddTextFontPtr(fonts.body,sz,V2(pos.x+1,pos.y+1),u32({0,0,0},al*0.8),s)
dl:AddTextFontPtr(fonts.body,sz,pos,u32(col,al),s)
end
txt(name,x0+u*0.35,size,(down and not c.bg)and P.act or P.text,fade)
if tstr then
txt(tstr,right and x0-sw or x0+bw+u*0.35,ts,P.text,fade*0.75)
end
end
end
local okVk,vkeys=pcall(require,'vkeys')
local COMMON={[0xA0]=0x10,[0xA1]=0x10,[0xA2]=0x11,[0xA3]=0x11,[0xA4]=0x12,[0xA5]=0x12}
function KV.classic()
local c=ini.keylog
if c.view~=1 or isPauseMenuActive()then return end
local big=HH.getFont('klbig','Calibri',math.floor(13*c.size+0.5),5)
local small=HH.getFont('klsmall','Calibri',math.max(1,math.floor(8*c.size+0.5)),5)
if not big or not small then return end
local h=renderGetFontDrawHeight(big)
KV.cw,KV.ch=210*c.size,h*(1+0.8*(c.limit-1))+3
local pos=KV.cpos
if not pos then return end
local log,now=KV.log,os.clock()
if KV.move and#log==0 then
log={{vk=0x57,t=now-1.2},{vk=0xA0,t=now-0.8},{vk=0x20,t=now-0.35}}
end
local n=math.min(#log,c.limit)
local X,Y=pos.x+KV.cw,pos.y+KV.ch-(h+3)
for i=0,n-1 do
local e,nxt=log[#log-i],log[#log-i+1]
local row=n-i
local down=i==0 and not KV.blind and isKeyDown(e.vk)
local alpha=200
if not down and n>c.limit-5 and row<=5 then alpha=row*35 end
local color=alpha*16777216+(down and 0x8DC100 or 0xAAAAAA)
local x=X
if c.time then
local s=string.format('%.3f',(nxt and nxt.t or now)-e.t)
local w=renderGetFontDrawTextLength(small,s)
renderFontDrawText(small,s,X-w,Y,color)
x=X-w-5
end
local id=COMMON[e.vk]or e.vk
local name=okVk and type(vkeys.id_to_name)=='function'and vkeys.id_to_name(id)or u8:decode(nameOf(e.vk))
renderFontDrawText(big,name,x-renderGetFontDrawTextLength(big,name),Y,color)
Y=Y-h*0.8
end
end
local FLAGS
local function window(id,w,h,defX,defY,fn)
local WF=imgui.WindowFlags
FLAGS=FLAGS or WF.NoTitleBar+WF.NoResize+WF.NoMove+WF.NoScrollbar+WF.NoScrollWithMouse+WF.NoCollapse
+WF.NoSavedSettings+WF.NoBackground+WF.NoFocusOnAppearing+WF.NoBringToFrontOnFocus+WF.NoNav
local m=D(6)
HH.winSize[id]={w+2*m,h+2*m}
HH.winPlace(id,defX-m,defY-m,0)
imgui.SetNextWindowSize(V2(w+2*m,h+2*m),imgui.Cond.Always)
imgui.Begin('##'..id,nil,KV.move and FLAGS or FLAGS+WF.NoInputs)
local ok,err=pcall(function()
local wp,dl=imgui.GetWindowPos(),imgui.GetWindowDrawList()
if KV.move then
local a,b=V2(wp.x+2,wp.y+2),V2(wp.x+w+2*m-2,wp.y+h+2*m-2)
dl:AddRectFilled(a,b,u32(T.accent,0.18),D(8))
dl:AddRect(a,b,u32(T.accent2,0.9),D(8),RC_ALL,2)
end
fn(dl,V2(wp.x+m,wp.y+m))
if KV.move then HH.winDrag(id)end
end)
imgui.End()
if not ok then error(err,0)end
end
local function drawAll()
if not T.bg or not T.accent or not fonts.body then return end
local io=imgui.GetIO()
curAlpha=1
readKeys(math.min(io.DeltaTime,0.1))
local snap=snapshot()
local ok,err=pcall(function()
pushFont(fonts.body)
local sw,sh=io.DisplaySize.x,io.DisplaySize.y
if KV.on and#keysOf(ini.keysview.layout)>0 then
local c=ini.keysview
local P,keys=palette(c),keysOf(c.layout)
local u=math.min(D(27)*c.size,(sw-D(20))/keys.w)
local w,h=keys.w*u,keys.h*u
window('kvkeys',w,h,(sw-w)/2,sh-h-D(24),function(dl,p)drawKeyboard(dl,p,u,P)end)
end
if KV.logOn and ini.keylog.view==1 then
local w,h=KV.cw or D(210),KV.ch or D(200)
window('kvlogc',w,h,sw-w-10,sh-h,function(_,p)KV.cpos={x=p.x,y=p.y}end)
elseif KV.logOn then
local c=ini.keylog
local P=palette(c)
local u=math.min(D(24)*c.size,(sh-D(20))/(LH*c.limit))
local w,h=LW*u,LH*u*c.limit
window('kvlog',w,h,sw-w-D(16),sh-h-D(24),function(dl,p)drawLog(dl,p,u,P,w,h)end)
end
popFont(fonts.body)
end)
if not ok then
recover(snap)
KV.move=false
error(err,0)
end
end
HH.overlay(function()
KV.on,KV.logOn=featureEnabled('keysview'),featureEnabled('keylogger')
if not KV.logOn and#KV.log>0 then KV.log={}end
if not KV.on and not KV.logOn then KV.move=false;return false end
return not KV.move and not isPauseMenuActive()
end,function()HH.safe(drawAll)end)
imgui.OnFrame(function()return KV.move==true and not isPauseMenuActive()end,function()
HH.safe(drawAll)
if not KV.move or not T.panel then return end
local R=math.max(D(10),D(ini.main.rounding))
imgui.SetNextWindowPos(V2(imgui.GetIO().DisplaySize.x/2,D(40)),imgui.Cond.Always,V2(0.5,0))
imgui.PushStyleColor(imgui.Col.WindowBg,v4(T.panel,0.98))
imgui.PushStyleColor(imgui.Col.Border,v4(lerpColor(T.accent,T.accent2,0.5),0.65))
imgui.PushStyleVarFloat(imgui.StyleVar.WindowRounding,R)
imgui.PushStyleVarFloat(imgui.StyleVar.WindowBorderSize,1.5)
imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding,V2(D(22),D(18)))
imgui.Begin('##kvmove',nil,imgui.WindowFlags.AlwaysAutoResize+imgui.WindowFlags.NoCollapse+imgui.WindowFlags.NoMove
+imgui.WindowFlags.NoTitleBar+imgui.WindowFlags.NoSavedSettings)
imgui.PopStyleVar(3)
imgui.PopStyleColor(2)
local snap=snapshot()
local ok,err=pcall(function()
pushFont(fonts.body)
Dim('Перетащи мышкой туда, где удобно.',D(330))
HH.gap(4)
if HH.btn('Готово',120,'primary','kvok')then KV.stop()end
imgui.SameLine(0,D(8))
if HH.btn('Вернуть на место',170,'secondary','kvreset')then KV.resetPos()end
popFont(fonts.body)
end)
if not ok then
recover(snap)
KV.move=false
print('[HirotoHelper] экранная клавиатура: '..tostring(err))
end
imgui.End()
HH.plainCursor()
end)
function KV.resetPos()
for _,id in ipairs({'kvkeys','kvlog','kvlogc'})do ini.winpos[id..'_x'],ini.winpos[id..'_y']=nil,nil end
HH.winDragged=nil
dirty=true
end
function KV.stop()
KV.move,HH.winDragged=false,nil
if dirty then save()end
setShow(true)
HH.modalReq=KV.back or'keysview'
end
local function placeButton(id)
if HH.btn('Изменить расположение',220,'primary','kvpos'..id)then
if HH.feat(id).enabled[0]then
KV.move,KV.back=true,id
HH.modalCur=nil;imgui.CloseCurrentPopup()
setShow(false)
else
HH.toast(HH.modals[id].title,'Сначала включи функцию на карточке.','warn')
end
end
end
local function colors(c,id)
HH.sliderF('Непрозрачность##kvo'..id,c,'opacity',0.2,1.0)
HH.chk('Цвета как у темы меню',c,'theme')
if not c.theme then
HH.colRGB('Клавиши##kvc1'..id,c,'keyColor')
HH.colRGB('Нажатая клавиша##kvc2'..id,c,'actColor')
HH.colRGB('Подписи##kvc3'..id,c,'txtColor')
end
end
local function editor()
local P=palette({theme=true,opacity=1})
local dl,cw=imgui.GetWindowDrawList(),HH.cw()
local u=cw/CW
HH.note('Нажми на клавишу, чтобы добавить её или убрать.')
local p=imgui.GetCursorScreenPos()
for i,k in ipairs(keysOf(1))do
local a,b=keyRect(k,p,u)
imgui.SetCursorScreenPos(a)
local at=custFind(codeOf(k))
if imgui.InvisibleButton('##kvp'..i,V2(b.x-a.x,b.y-a.y))then
if at then table.remove(cust(),at);KV.sel=nil;custSave()else custAdd(k)end
end
hoverFx()
local hv=animate('kvp'..i,imgui.IsItemHovered()and 1 or 0,14)
drawKey(dl,k,a,b,math.max(at and 0.85 or 0,hv*0.4),P,u)
end
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(cw,keysOf(1).h*u))
HH.gap(2)
HH.note('Твоя клавиатура: перетаскивай клавиши мышкой. Нажми на клавишу, чтобы изменить её ширину.')
p=imgui.GetCursorScreenPos()
local pb=V2(p.x+cw,p.y+CH*u)
dl:AddRectFilled(p,pb,u32(T.bg,0.7),rad())
dl:AddRect(p,pb,u32(T.accent,0.35),rad(),RC_ALL,1)
local list=cust()
for i,k in ipairs(list)do
local a,b=keyRect(k,p,u)
imgui.SetCursorScreenPos(a)
imgui.InvisibleButton('##kvc'..i,V2(b.x-a.x,b.y-a.y))
hoverFx()
if imgui.IsItemActive()then
local m=imgui.GetIO().MousePos
if KV.drag~=k then KV.drag,KV.dragX,KV.dragY,KV.sel=k,m.x-a.x,m.y-a.y,i end
local x=clamp(math.floor((m.x-KV.dragX-p.x)/u*4+0.5)/4,0,CW-k.w)
local y=clamp(math.floor((m.y-KV.dragY-p.y)/u*4+0.5)/4,0,CH-k.h)
if x~=k.x or y~=k.y then k.x,k.y=x,y;custSave()end
elseif KV.drag==k then
KV.drag=nil
end
a,b=keyRect(k,p,u)
drawKey(dl,k,a,b,KV.sel==i and 0.9 or imgui.IsItemHovered()and 0.3 or 0,P,u)
end
if#list==0 then
local s='Пока пусто'
local ts=imgui.CalcTextSize(s)
dl:AddText(V2((p.x+pb.x-ts.x)/2,(p.y+pb.y-ts.y)/2),u32(T.dim),s)
end
imgui.SetCursorScreenPos(p)
imgui.Dummy(V2(cw,CH*u))
HH.gap(2)
local k=list[KV.sel or 0]
if k then
if HH.btn('Уже',80,'secondary','kvw1')and k.w>1 then k.w=k.w-0.25;custSave()end
imgui.SameLine(0,D(8))
if HH.btn('Шире',80,'secondary','kvw2')and k.w<8 and k.x+k.w<CW then k.w=k.w+0.25;custSave()end
imgui.SameLine(0,D(8))
if HH.btn('Убрать клавишу',150,'danger','kvdel')then table.remove(list,KV.sel);KV.sel=nil;custSave()end
else
HH.btn('Клавиша не выбрана',326,'secondary','kvnone')
end
imgui.SameLine(0,D(8))
if HH.btn('Очистить всё',130,'danger','kvclear')then KV.cust,KV.sel={},nil;custSave()end
imgui.SameLine(0,D(8))
if HH.btn('Назад',110,'primary','kvdone')then KV.edit,KV.sel=false,nil end
HH.gap(2)
HH.note('Взять за основу готовую раскладку. Твоя текущая заменится.')
for n=1,CUSTOM-1 do
if HH.btn(KV.names[n],130,'secondary','kvbase'..n)then custFrom(n)end
if n<CUSTOM-1 then imgui.SameLine(0,D(8))end
end
end
HH.modals.keysview={title='Экранная клавиатура',width=function()return D(KV.edit and 780 or 560)end,draw=function()
local c=ini.keysview
if not KV.drawnAt or os.clock()-KV.drawnAt>0.4 then KV.edit,KV.sel=false,nil end
KV.drawnAt=os.clock()
if KV.edit then editor();return end
HH.head('Раскладка')
local n=HH.segTabs(KV.names,c.layout,HH.cw(),'kvl')
if n~=c.layout then c.layout,KV.lvl,dirty=n,{},true end
if c.layout==CUSTOM then
HH.gap(2)
if#cust()==0 then HH.note('Твоя клавиатура пока пустая, поэтому на экране её не видно.')end
if HH.btn('Собрать клавиатуру',200,'primary','kvedit')then KV.edit=true end
end
HH.gap(4)
HH.head('Вид')
HH.sliderF('Размер##kvs',c,'size',0.6,2.0)
colors(c,'k')
HH.note('При вводе пароля и до входа в игру нажатия не подсвечиваются.')
HH.gap()
placeButton('keysview')
end}
HH.modals.keylogger={title='KeyLogger',width=function()return D(560)end,draw=function()
local c=ini.keylog
HH.head('Вид')
local n=HH.segTabs({'Классический','Кастомный'},c.view,HH.cw(),'klv')
if n~=c.view then c.view,dirty=n,true end
HH.gap(2)
HH.sliderI('Сколько клавиш показывать##kll',c,'limit',3,20)
HH.sliderF('Размер##kls',c,'size',0.6,2.0)
HH.chk('Время между нажатиями',c,'time')
HH.chk('Показывать кнопки мыши',c,'mouse')
if c.view==2 then
HH.gap(4)
HH.head('Оформление')
HH.chk('Фон под клавишами',c,'bg')
colors(c,'l')
end
HH.note('Список виден только тебе на экране, никуда не сохраняется и не отправляется. Пароли при входе и в обычных диалогах в него не попадают.')
HH.gap()
placeButton('keylogger')
imgui.SameLine(0,D(8))
if HH.btn('Очистить',120,'secondary','klclr')then KV.log={}end
end}
end
HH.KV.setup()
do
local ffi=HH.ffi
local ok,f=pcall(function()
pcall(ffi.cdef,'int __stdcall QueryPerformanceCounter(int64_t*); int __stdcall QueryPerformanceFrequency(int64_t*);')
local v=ffi.new('int64_t[1]')
ffi.C.QueryPerformanceFrequency(v)
local k=tonumber(v[0])
if k<1000 then error('')end
return function()ffi.C.QueryPerformanceCounter(v);return tonumber(v[0])/k end
end)
HH.hpc=ok and f or os.clock
end
HH.CP={}
function HH.CP.setup()
local CP,ffi,memory=HH.CP,HH.ffi,HH.memory
HH.sect('cpview',{color=0xFF0000,trans=70,clean=true,tex=1,scale=100})
local C=ini.cpview
for _,k in ipairs({'trans','tex','scale'})do C[k]=math.floor(C[k])end
HH.clamp(C,'trans',0,99)
HH.clamp(C,'scale',30,300)
if C.color<0 or C.color>0xFFFFFF then C.color=0xFF0000 end
local floor,abs,sin,max,min=math.floor,math.abs,math.sin,math.max,math.min
local band=bit.band
local ARRAY,COUNT,SIZE=0xC7DD58,32,0xA0
local CLUMPS=0xC7C6DC
local O={atomic=0x48,mat=0x4C,kind=0x50,id=0x54,start=0x60,std=0x68}
local CYLINDER,TUBE=1,2
local MAGIC=0x4D504348
local rd,f32=memory.getuint32,memory.getfloat
local dummy
local slots,mats={},{}
local made,trash,job={},{},nil
local function ptr(v)return v and v>=0x10000 and v<0xFFFF0000 end
local function makeDummy()
dummy=allocateMemory(64)
if not dummy or dummy==0 then dummy=nil;error('не удалось выделить память')end
for i=0,60,4 do memory.setuint32(dummy+i,0)end
memory.setuint32(dummy+0x10,MAGIC)
end
local function realMaterial(m,atomic)
local p=rd(m+O.mat)
if not ptr(p)then return nil end
if rd(p+0x10)~=MAGIC then return p end
local geo=rd(atomic+0x18)
local list=ptr(geo)and rd(geo+0x20)
local real=ptr(list)and rd(list)
return ptr(real)and real or nil
end
local function restoreSlot(i)
local s=slots[i]
slots[i]=nil
if not s then return end
local m=ARRAY+i*SIZE
if rd(m+O.atomic)~=s.atomic or rd(m+O.start)~=s.start then return end
memory.setuint32(m+O.mat,s.mat)
memory.setfloat(m+O.std,s.std)
end
local function restoreMaterials()
for p,v in pairs(mats)do if v.now~=v.tex then memory.setuint32(p,v.tex)end end
mats={}
end
local function restoreAll()
for i=0,COUNT-1 do restoreSlot(i)end
restoreMaterials()
end
local function fr(x)return x-floor(x)end
local function lim(v,a,b)if v<a then return a elseif v>b then return b end return v end
local function line(x,w,soft)return lim((w/2-abs(fr(x)-0.5))/soft+0.5,0,1)end
local function fill(p)return 0.22+0.78*p end
local function around(n,z)return max(1,floor(n/z+0.5))end
local function rows(n,a,least)return max(least or 1,floor(n*a+0.5))end
local function soft(nx,w,ny,h)return lim(1.5*max(nx/w,ny/h),0.001,0.5)end
local TEX={
{'Как в игре'},
{'Сплошная',function()return function()return 1 end end},
{'Затухание',function()return function(s,t)return(1-t)^1.2 end end},
{'Полосы',function(z,a,w,h)
local n=around(10,z)
local e=soft(n,w,0,h)
return function(s)return fill(line(s*n,0.5,e))end
end},
{'Кольца',function(z,a,w,h)
local r=rows(4/z,a,around(3,z))
local e=soft(0,w,r,h)
return function(s,t)return fill(line(t*r,0.4,e))end
end},
{'Спираль',function(z,a,w,h)
local n=around(3,z)
local r=rows(n*4/3,a)
local e=soft(n,w,r,h)
return function(s,t)return fill(line(s*n-t*r,0.45,e))end
end},
{'Сетка',function(z,a,w,h)
local n=around(8,z)
local r=rows(n,a)
local ex,ey=soft(n,w,0,h),soft(0,w,r,h)
return function(s,t)return fill(max(line(s*n,0.14,ex),line(t*r,0.14,ey)))end
end},
{'Шахматы',function(z,a,w,h)
local n=around(4,z)
local r=rows(n*2,a)/2
local ex,ey=soft(n,w,0,h),soft(0,w,r,h)
return function(s,t)
local p,q=line(s*n,0.5,ex),line(t*r,0.5,ey)
return fill(p+q-2*p*q)
end
end},
{'Соты',function(z,a,w,h)
local k=1.7320508
local n=around(8,z)
local r=rows(n/k,a)*k
local e=soft(n,w,r,h)
return function(s,t)
local x,y=s*n,t*r
local ax,ay=x%1-0.5,y%k-k/2
local bx,by=(x-0.5)%1-0.5,(y-k/2)%k-k/2
if bx*bx+by*by<ax*ax+ay*ay then ax,ay=bx,by end
local edge=0.5-max(abs(ax),abs(ax)*0.5+abs(ay)*0.8660254)
return fill(lim((0.08-edge)/e+0.5,0,1))
end
end},
{'Точки',function(z,a,w,h)
local n=around(8,z)
local r=rows(n,a)
local e=soft(n,w,r,h)
return function(s,t)
local y=t*r
local x=s*n+(floor(y)%2)*0.5
local dx,dy=fr(x)-0.5,fr(y)-0.5
return fill(lim((0.32-(dx*dx+dy*dy)^0.5)/e+0.5,0,1))
end
end},
{'Стрелки',function(z,a,w,h)
local n=around(5,z)
local r=rows(n,a)
local e=soft(n*1.1,w,r,h)
return function(s,t)return fill(line(t*r-abs(fr(s*n)-0.5)*1.1,0.42,e))end
end},
{'Волны',function(z,a,w,h)
local n=around(4,z)
local r=rows(n*1.25,a)
local e=soft(n*0.8,w,r,h)
local k=n*2*math.pi
return function(s,t)return fill(line(t*r+0.25*sin(s*k),0.4,e))end
end},
}
HH.clamp(C,'tex',1,#TEX)
CP.TEX=TEX
local function readModel(geo)
local n,sets=rd(geo+0x14),rd(geo+0x1C)
local uv,morph=rd(geo+0x34),rd(geo+0x5C)
if band(rd(geo+8),0x84)==0 or sets<1 or sets>8 or n<3 or n>20000 or not ptr(uv)or not ptr(morph)then return nil end
local verts=rd(morph+0x14)
if not ptr(verts)then return nil end
local z0,z1,r=math.huge,-math.huge,0
for i=0,n-1 do
local x,y,z=f32(verts+i*12),f32(verts+i*12+4),f32(verts+i*12+8)
z0,z1,r=min(z0,z),max(z1,z),max(r,(x*x+y*y)^0.5)
end
if not(z1-z0>0.001 and r>0.001)then return nil end
local lo,hi,nl,nh={0,0},{0,0},0,0
local mn,mx={math.huge,math.huge},{-math.huge,-math.huge}
for i=0,n-1 do
local k=(f32(verts+i*12+8)-z0)/(z1-z0)
local c={f32(uv+i*8),f32(uv+i*8+4)}
if k<0.02 then nl=nl+1 elseif k>0.98 then nh=nh+1 end
for a=1,2 do
if k<0.02 then lo[a]=lo[a]+c[a]elseif k>0.98 then hi[a]=hi[a]+c[a]end
mn[a],mx[a]=min(mn[a],c[a]),max(mx[a],c[a])
end
end
local du,dv=hi[1]/nh-lo[1]/nl,hi[2]/nh-lo[2]/nl
local up=abs(dv)>=abs(du)and 2 or 1
local side=3-up
local c0,c1=lo[up]/nl,hi[up]/nh
if not(abs(c1-c0)>0.01 and mx[side]-mn[side]>0.01)then return nil end
return{up=up,c0=c0,long=c1-c0,a0=mn[side],wide=mx[side]-mn[side],aspect=(z1-z0)/(2*math.pi*r)}
end
local function dims(a,budget)
local function pow(v,lo,hi)return lim(2^floor(math.log(v)/math.log(2)+0.5),lo,hi)end
local w=pow((budget/a)^0.5,64,2048)
local h=pow(w*a,64,4096)
while w*h>budget do if w>64 then w=w/2 else h=h/2 end end
return w,h
end
local function paint(j)
local m=j.m
local w,h=j.w,j.h
local a8=ffi.new('uint8_t[?]',floor(w*h*4/3)+4096)
j.px=a8
local fn,up,long,wide,c0,a0=j.fn,m.up,m.long,m.wide,m.c0,m.a0
local function atS(u)return fr(wide>1.001 and u or(u-a0)%1/wide)end
local function atT(v)
if abs(long)>1.001 then return long>0 and v or 1-v end
return lim(long>0 and(v-c0)%1/long or(c0-v)%1/-long,0,1)
end
local X=ffi.new('double[?]',w)
for x=0,w-1 do X[x]=up==2 and atS((x+0.5)/w)or atT((x+0.5)/w)end
for y=0,h-1 do
local o=y*w
if up==2 then
local t=atT((y+0.5)/h)
for x=0,w-1 do a8[o+x]=fn(X[x],t)*255+0.5 end
else
local s=atS((y+0.5)/h)
for x=0,w-1 do a8[o+x]=fn(s,X[x])*255+0.5 end
end
coroutine.yield()
end
local from=0
for l=0,j.mips and 12 or 0 do
j.levels[l]={at=from,w=w,h=h}
if w==1 and h==1 then break end
local to,w2,h2=from+w*h,max(1,w/2),max(1,h/2)
local dx,sx,sy,dy=w>1 and 2 or 1,w>1 and 1 or 0,h>1 and w or 0,h>1 and 2*w or w
for y=0,h2-1 do
for x=0,w2-1 do
local p=from+y*dy+x*dx
a8[to+y*w2+x]=(a8[p]+a8[p+sx]+a8[p+sy]+a8[p+sx+sy]+2)/4
end
if y%4==0 then coroutine.yield()end
end
from,w,h=to,w2,h2
end
j.ready=true
end
local rw
local function rwInit()
if rw then return end
rw={
create=ffi.cast('uint32_t(__cdecl*)(int, int, int, int)',0x7FB230),
levels=ffi.cast('int(__cdecl*)(uint32_t)',0x7FB160),
lock=ffi.cast('uint32_t(__cdecl*)(uint32_t, int, int)',0x7FB2D0),
unlock=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x7FAEC0),
texture=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x7F37C0),
drop=ffi.cast('int(__cdecl*)(uint32_t)',0x7F3820),
dropRaster=ffi.cast('int(__cdecl*)(uint32_t)',0x7FB020),
}
end
local function upload(j)
rwInit()
local lut,pixel=ffi.new('uint32_t[256]'),ffi.typeof(j.bytes==4 and'uint32_t*'or'uint16_t*')
for i=0,255 do
local c=0.6+0.4*i/255
if j.bytes==4 then c=floor(c*255+0.5);lut[i]=c*0x10101+i*16777216
else c=floor(c*15+0.5);lut[i]=c*0x111+floor(i/17+0.5)*4096 end
end
local format=(j.bytes==4 and 0x0500 or 0x0300)+(j.mips and 0x8000 or 0)+4
local raster=rw.create(j.w,j.h,j.bytes*8,format)
if raster==0 then return nil,'RwRasterCreate'end
local count,done=j.mips and rw.levels(raster)or 1,0
for l=0,count-1 do
local lv=j.levels[l]
local px=lv and rw.lock(raster,l,5)or 0
if px==0 then break end
local stride,row=rd(raster+0x18),lv.w*j.bytes
local good=stride>=row and stride<=row*2+4096
if good then
local dst,src=ffi.cast(pixel,px),j.px
local step=stride/j.bytes
for y=0,lv.h-1 do
local o,p=y*step,lv.at+y*lv.w
for x=0,lv.w-1 do dst[o+x]=lut[src[p+x]]end
end
end
rw.unlock(raster)
if not good then break end
done=done+1
end
local tex=done>0 and rw.texture(raster)or 0
if tex==0 then rw.dropRaster(raster);return nil,'RwRasterLock'end
local m=j.m
local up=abs(m.long)>1.001 and 1 or 3
memory.setuint32(tex+0x50,(done>1 and done==count and 6 or 2)+(m.up==1 and up*256+4096 or 256+up*4096))
return tex
end
local level=1
local wantKey,wantAt={},{}
local noModel={}
local function plan(kind,geo)
local key=C.tex..' '..C.scale..' '..geo
if wantKey[kind]~=key then
wantAt[kind]=wantKey[kind]and os.clock()+0.2 or 0
wantKey[kind]=key
end
if made[kind]and made[kind].key==key then return false end
if job and job.kind==kind and job.key~=key then job=nil end
if job or noModel[geo]or level>2 or os.clock()<wantAt[kind]then return false end
local m=readModel(geo)
if not m then noModel[geo]=true;return false end
local tall=kind==TUBE and 20 or 1
local tiles=max(1,abs(m.long))/max(1,m.wide)
local a=lim(m.aspect*tall/tiles,0.05,10)
local fade=C.tex==3
local fast=not jit or jit.status()
local w,h=dims(a,level==2 and 131072 or fade and 262144 or fast and 4194304 or 524288)
local j={kind=kind,key=key,m=m,levels={},mips=level==1,bytes=(fade or level==2)and 4 or 2}
j.fn=TEX[C.tex][2](C.scale/100,a,w*min(1,m.wide),h*min(1,abs(m.long)))
if m.up==2 then j.w,j.h=w,h else j.w,j.h=h,w end
j.co=coroutine.create(paint)
job=j
return true
end
local function work()
if not job then return end
local t0=HH.hpc()
repeat
local ok,err=coroutine.resume(job.co,job)
if not ok then job=nil;level=3;error(err,0)end
until job.ready or HH.hpc()-t0>0.003
if not job.ready then return end
local j=job
job=nil
local tex,why=upload(j)
if not tex then
print('[HirotoHelper] текстура чекпоинта: '..why..' '..j.w..'x'..j.h)
level=level+1
return
end
local old=made[j.kind]
if old then trash[#trash+1]=old.tex end
made[j.kind]={tex=tex,key=j.key}
end
local function empty()
if#trash==0 then return end
for _,tex in ipairs(trash)do
for p,v in pairs(mats)do if v.now==tex then memory.setuint32(p,v.tex);v.now=v.tex end end
rw.drop(tex)
end
trash={}
end
local function freeAll()
job=nil
for _,v in pairs(made)do trash[#trash+1]=v.tex end
made,wantKey={},{}
empty()
end
local function clumpGeo()
local clump=rd(CLUMPS+4)
local link=ptr(clump)and rd(clump+8)
if not ptr(link)or link==clump+8 then return nil end
local geo=rd(link-0x40+0x18)
return ptr(geo)and geo or nil
end
local function tick()
if not ptr(rd(CLUMPS+4))then return end
if not dummy then makeDummy()end
local big,pick={},nil
for i=0,COUNT-1 do
local m=ARRAY+i*SIZE
local kind,atomic=memory.getuint16(m+O.kind),rd(m+O.atomic)
local ours=(kind==CYLINDER or kind==TUBE)and ptr(atomic)
local s=slots[i]
if s and(not ours or s.atomic~=atomic or s.start~=rd(m+O.start))then
if not ours then restoreSlot(i)end
slots[i]=nil;s=nil
end
if ours and not s then
local real=realMaterial(m,atomic)
local std=f32(m+O.std)
if real and std>0 and std<10000 then
s={atomic=atomic,start=rd(m+O.start),mat=real,std=std,kind=kind,id=rd(m+O.id)}
slots[i]=s
end
end
if s then
if not pick or s.kind==TUBE then pick=s end
if not big[s.id]or s.std>big[s.id]then big[s.id]=s.std end
end
end
local geo=pick and rd(pick.atomic+0x18)or CP.otherGeo~=true and clumpGeo()
if pick and ptr(geo)and geo~=clumpGeo()then CP.otherGeo=true end
CP.noUV=ptr(geo)and noModel[geo]or false
if C.tex>2 and ptr(geo)then
local first=pick and pick.kind or TUBE
if not plan(first,geo)then plan(3-first,geo)end
work()
end
local own=C.tex>2 and pick and not CP.noUV and made[pick.kind]and made[pick.kind].tex or nil
local c=C.color
local color=band(bit.rshift(c,16),255)+band(c,0xFF00)+band(c,255)*65536
+min(254,floor((100-C.trans)*2.55+0.5))*16777216
for i,s in pairs(slots)do
local m=ARRAY+i*SIZE
local k=1
if s.kind==CYLINDER and C.clean and s.std<big[s.id]-0.0001 then k=0.0001 end
memory.setfloat(m+O.std,s.std*k)
local v=mats[s.mat]
if not v then v={tex=rd(s.mat)};v.now=v.tex;mats[s.mat]=v end
local want=C.tex==2 and 0 or own or v.tex
if v.now~=want then memory.setuint32(s.mat,want);v.now=want end
memory.setuint32(m+O.mat,dummy)
memory.setuint32(s.mat+4,color)
end
if not next(slots)and next(mats)then restoreMaterials()end
empty()
end
local function rival()
if os.clock()<(CP.rivalAt or 0)then return CP.rival end
CP.rivalAt,CP.rival=os.clock()+2,false
local ok,list=pcall(function()return script.list()end)
for _,s in ipairs(ok and list or{})do
local okn,name,dead=pcall(function()return s.name,s.dead end)
if okn and not dead and name=='CheckpointEditor'then CP.rival=true end
end
return CP.rival
end
function CP.off()
CP.test=nil
restoreAll()
freeAll()
end
function CP.tick()
if rival()then
if next(slots)or next(made)then CP.off()end
return
end
local t=CP.test
if t then locateCharAnyMeans3d(PLAYER_PED,t[1],t[2],t[3],2.5,2.5,2.5,true)end
local ok,err=pcall(tick)
if not ok then pcall(restoreAll);error(err,0)end
end
function CP.shutdown(quitGame)
restoreAll()
if not quitGame then freeAll()end
end
local PW,PH=128,48
local function preview()
local px,ch={},{}
for i=0,255 do ch[i]='\255\255\255'..string.char(i)end
for i=1,#TEX do
local part=0.6
local fn=(TEX[i][2]or TEX[3][2])(1,PH/PW*part,PW/part,PH)
for y=0,PH-1 do
for x=0,PW-1 do px[#px+1]=ch[floor(lim(fn((x+0.5)/PW*part,1-(y+0.5)/PH),0,1)*255+0.5)]end
end
end
local data=HH.pngRgba(PW,px,PH*#TEX)
return imgui.CreateTextureFromFileInMemory(ffi.cast('const char*',data),#data)
end
local function tiles()
if CP.pic==nil then
local ok,tex=pcall(preview)
CP.pic=ok and tex or false
if not CP.pic then print('[HirotoHelper] образцы текстур: '..tostring(tex))end
end
local cw,gp,cols=HH.cw(),D(8),4
local w=floor((cw-gp*(cols-1))/cols)
local ih=floor(w*PH/PW)
local h=ih+D(24)
local p0,dl=imgui.GetCursorScreenPos(),imgui.GetWindowDrawList()
local tint={band(bit.rshift(C.color,16),255)/255,band(bit.rshift(C.color,8),255)/255,band(C.color,255)/255}
for i,it in ipairs(TEX)do
local x,y=p0.x+(i-1)%cols*(w+gp),p0.y+floor((i-1)/cols)*(h+gp)
imgui.SetCursorScreenPos(V2(x,y))
if imgui.InvisibleButton('##cpt'..i,V2(w,h))and C.tex~=i then C.tex,dirty=i,true end
hoverFx()
local sel=animate('cpts'..i,C.tex==i and 1 or 0,12)
local hv=animate('cpth'..i,imgui.IsItemHovered()and 1 or 0,12)
local a,b=V2(x,y),V2(x+w,y+h)
dl:AddRectFilled(a,b,u32(lerpColor(T.card,T.accent,0.08+0.12*hv+0.2*sel)),rad())
if CP.pic then
local e=0.5/(PH*#TEX)
dl:AddImageRounded(CP.pic,a,V2(b.x,y+ih),V2(0,(i-1)/#TEX+e),V2(1,i/#TEX-e),u32(tint,0.95),rad(),3)
end
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.2+0.3*hv+0.5*sel),rad(),RC_ALL,1+sel)
local ts=imgui.CalcTextSize(it[1])
dl:AddText(V2(x+(w-ts.x)/2,y+ih+(h-ih-ts.y)/2),u32(C.tex==i and T.text or T.dim),it[1])
end
imgui.SetCursorScreenPos(p0)
local n=math.ceil(#TEX/cols)
imgui.Dummy(V2(cw,n*h+(n-1)*gp))
end
HH.modals.cpview={title='Вид чекпоинта',width=function()return D(560)end,draw=function()
if CP.rival then HH.note('Запущен отдельный скрипт CheckpointEditor.lua. Удали его из папки moonloader, он мешает этой функции.')end
HH.colRGB('Цвет##cpc',C,'color')
HH.slider('Прозрачность##cpa',C,'trans',0,99,'%.0f%%',true)
HH.gap(4)
HH.head('Текстура')
tiles()
if C.tex>3 then HH.slider('Размер узора##cps',C,'scale',30,300,'%.0f%%',true)end
if C.tex>2 and CP.noUV then
HH.note('На этой модели столба текстуры не видны. Если у тебя свой cylinder.dff, попробуй обычный.')
end
HH.gap(2)
HH.chk('Один столб вместо трёх вложенных',C,'clean')
HH.gap()
if HH.btn(CP.test and'Убрать пробный'or'Пробный чекпоинт',200,'primary','cptest')then
if CP.test then CP.test=nil
elseif not HH.on('cpview')then HH.toast('Вид чекпоинта','Сначала включи функцию на карточке.','warn')
else
local x,y,z=getOffsetFromCharInWorldCoords(PLAYER_PED,0,12,0)
CP.test={x,y,z}
end
end
imgui.SameLine(0,D(8))
if HH.btn('Сбросить',120,'secondary','cpreset')then
C.color,C.trans,C.clean,C.tex,C.scale=0xFF0000,70,true,1,100
HH.cache,dirty={},true
end
HH.note('Пробный чекпоинт появится перед тобой. Его видишь только ты, сервер о нём не знает.')
end}
end
HH.CP.setup()
HH.TR={log={}}
function HH.TR.setup()
local TR=HH.TR
function TR.begin()TR.keys={}end
addEventHandler('onWindowMessage',function(id,wp)
if id~=0x100 or not TR.keys or not HH.train.code or#TR.keys>40 then return end
local ch
if wp>=0x30 and wp<=0x39 or wp>=0x41 and wp<=0x5A then ch=string.char(wp)
elseif wp>=0x60 and wp<=0x69 then ch=string.char(wp-0x30)
elseif wp==0x08 then ch='стёр'
elseif wp==0x0D then ch='enter'end
if ch then TR.keys[#TR.keys+1]={ch=ch,t=os.clock()-HH.train.start}end
end)
function TR.finish(input,dt)
local keys,out,prev,enter={},{},0,false
for _,k in ipairs(TR.keys or{})do
if k.ch=='enter'then enter=true else keys[#keys+1]=k end
end
TR.keys=nil
local typed=''
for _,k in ipairs(keys)do typed=typed..k.ch end
if#input>0 and#typed>#input and typed:sub(1,#input)==input then
while#keys>#input do table.remove(keys)end
end
if enter or#keys>0 then keys[#keys+1]={ch=enter and'enter'or'кнопка',t=dt}end
for i,k in ipairs(keys)do
local t=math.min(k.t,dt)
out[i]=string.format('%s - %.3f (%.3f)',k.ch,t-prev,t)
prev=t
end
table.insert(TR.log,1,{mark=HH.dec(HH.capMark(dt,input)),
m1=string.format('%.3f',dt),m2='['..tostring(input):gsub('[^%w]','?')..']',
text=#out>0 and table.concat(out,', ')or'Нажатия не записались'})
while#TR.log>100 do table.remove(TR.log)end
end
local ffi=HH.ffi
pcall(ffi.cdef,'int __stdcall ReadProcessMemory(void*, const void*, void*, unsigned long, unsigned long*);')
function TR.read(addr,n)
if not addr or addr<0x10000 then return nil end
local buf=ffi.new('char[?]',n)
if ffi.C.ReadProcessMemory(ffi.cast('void*',-1),ffi.cast('const void*',addr),buf,n,nil)==0 then return nil end
return ffi.string(buf,n)
end
local function u32at(addr)
local s=TR.read(addr,4)
if not s then return nil end
local a,b,c,d=s:byte(1,4)
return a+b*256+c*65536+d*16777216
end
local fbuf=ffi.new('float[1]')
local function fat(addr)
local s=TR.read(addr,4)
if not s then return nil end
ffi.copy(fbuf,s,4)
return tonumber(fbuf[0])
end
local function pat(hex)
return(hex:gsub('%s+',''):gsub('@','(....)'):gsub('%?%?','.'):gsub('%x%x',function(h)
local c=tonumber(h,16)
if c==0 then return'%z'end
local ch=string.char(c)
return ch:find('^%w$')and ch or c<128 and c>32 and'%'..ch or ch
end))
end
local CODE={
{'vis','tabOff','tabSel','tabSize','tabMap','rect',
'803D@000F84????????8B15@0315@A1@8BCA48C1E90223C883E203A1@68@8B04888B0C908B01FF500C'},
{'padY','winX','padX','winY',
'F30F1015@83C404F30F1008F30F110D@F30F104004F30F580D@F30F1105@'},
{'anim','page','803D@00A1@8B4F488945F88B45F4'},
{'8B473C483BC80F47C88B472C8B7F3C8945D42BF98B45FC0378388D57FF8955F03B7838'},
{'step','open','stamp','stampW',
'F30F104604F30F5C05@8B45D4F30F11460485C074048B08EB0233C98B410848D1EA23D08B41048B4DF083E101568B04908D04C88B088945E48B01FF5004'
..'803D@007464803D@008B45E48B00F30F1040407408F30F5805@'},
{'8B0683C024C745FC000000008378140F8B481076088B1003CA8BC2EB04'},
}
function TR.launcher()
if TR.asi~=nil then return TR.asi.addr end
local base=getModuleHandle and getModuleHandle('_chat.asi')or 0
if base==0 then return false end
TR.asi={}
local pe=u32at(base+0x3C)
local size=pe and u32at(base+pe+0x1C)
local from=pe and u32at(base+pe+0x2C)
local code=size and from and size<0x1000000 and TR.read(base+from,size)
if not code then return nil end
local a={}
for _,c in ipairs(CODE)do
local p=pat(c[#c])
local r={code:find(p)}
if not r[1]or code:find(p,r[1]+1)then
print('[HirotoHelper] тренировка: незнакомая версия чата лаунчера, подсказка в чате выключена')
return nil
end
for i=1,#c-1 do
local x,y,z,w=r[i+2]:byte(1,4)
a[c[i]]=x+y*256+z*65536+w*16777216
end
end
TR.asi.addr=a
return a
end
local function byteAt(addr)local s=TR.read(addr,1);return s and s:byte()or 0 end
local function asiHit(a,mx,my)
if byteAt(a.vis)==0 then return nil end
local x,y=fat(a.winX),fat(a.winY)
local px,py,step,page=fat(a.padX),fat(a.padY),fat(a.step),u32at(a.page)
if not(x and y and px and py and step and page)or step<6 or step>100 or page<1 or page>100 then return nil end
local top=y+py
local row=math.floor((top+page*step-my)/step)
if row<0 or row>=page or mx<x then return nil end
local off,sel,size,map=u32at(a.tabOff),u32at(a.tabSel),u32at(a.tabSize),u32at(a.tabMap)
if not(off and sel and size and map)or size==0 then return nil end
local i=off+sel
local block=u32at(map+bit.band(math.floor(i/4),size-1)*4)
local tab=block and u32at(block+i%4*4)
local proxy=tab and u32at(tab+0x2C)
if not proxy or u32at(proxy)~=tab+0x2C then return nil end
local lmap,lsize,loff,n,scroll=u32at(tab+0x30),u32at(tab+0x34),u32at(tab+0x38),u32at(tab+0x3C),u32at(tab+0x48)
if not(lmap and lsize and loff and n and scroll)or n==0 or lsize==0 or n>100000 then return nil end
local k=n-1-math.min(scroll,n-1)-row
if k<0 then return nil end
k=k+loff
local lb=u32at(lmap+bit.band(math.floor(k/2),lsize-1)*4)
local line=lb and u32at(lb+k%2*8)
local len,cap=line and u32at(line+0x34),line and u32at(line+0x38)
if not len or not cap or len<1 or len>2000 then return nil end
local text=TR.read(cap>15 and u32at(line+0x24)or line+0x24,len)
local width=fat(line+0x40)
if not text or not width then return nil end
if mx>x+px+width+(byteAt(a.stamp)~=0 and fat(a.stampW)or 0)+step then return nil end
for _,e in ipairs(TR.log)do
if text:find(e.m1,1,true)and text:find(e.m2,1,true)then
return e,top+(page-1-row)*step,step
end
end
end
function TR.lineAt(y)
local chat=sampGetChatInfoPtr()
if not chat or chat==0 then return nil end
local mem=HH.memory
local page=mem.getint32(chat)
if page<1 or page>100 then return nil end
local step=mem.getint32(chat+0x63E2)+1
if step<8 or step>60 then step=(mem.getint32(chat+0x12E)-10)/page end
if step<8 or step>60 then return nil end
local first=100-page
local bar=mem.getuint32(chat+0x11E)
if bar and bar~=0 then
local pos=mem.getint32(bar+0x8E)
if pos>=0 and pos<first then first=pos end
end
local row=math.floor((y-10)/step)
if row<0 or row>=page then return nil end
return first+row,10+row*step,step
end
function TR.hit(mx,my)
local a=TR.launcher()
if a then return asiHit(a,mx,my)elseif a==nil then return nil end
local id,top,step=TR.lineAt(my)
if not id then return nil end
local text=sampGetChatString(id)
if type(text)~='string'or text==''then return nil end
text=text:gsub('{%x%x%x%x%x%x}','')
if mx>110+#text*step*0.75 then return nil end
for _,e in ipairs(TR.log)do
if text:find(e.mark,1,true)then return e,top,step end
end
end
HH.overlay(function()
return#TR.log>0 and not show and(sampIsCursorActive()or sampIsChatInputActive()or sampIsDialogActive())
and not isPauseMenuActive()
end,function()
if not T.bg or not fonts.body then return end
HH.safe(function()
local io=imgui.GetIO()
local e,top,step=TR.hit(io.MousePos.x,io.MousePos.y)
if not e then return end
pushFont(fonts.body)
local dl,pad,wrap=imgui.GetForegroundDrawList(),D(9),D(420)
local lines,cur={},''
for part in(e.text..', '):gmatch('(.-), ')do
local try=cur==''and part or cur..', '..part
if cur~=''and imgui.CalcTextSize(try).x>wrap then lines[#lines+1]=cur..',';cur=part else cur=try end
end
lines[#lines+1]=cur
local w,lh=0,imgui.GetTextLineHeight()+D(2)
for _,s in ipairs(lines)do w=math.max(w,imgui.CalcTextSize(s).x)end
w=w+pad*2
local h=#lines*lh+pad*2-D(2)
local x=math.max(0,math.min(io.MousePos.x+D(14),io.DisplaySize.x-w))
local y=top+step+D(4)
if y+h>io.DisplaySize.y then y=top-h-D(4)end
local prev=curAlpha
curAlpha=1
dl:AddRectFilled(V2(x,y),V2(x+w,y+h),u32({0.05,0.05,0.07},0.96),D(6))
dl:AddRect(V2(x,y),V2(x+w,y+h),u32(T.accent,0.55),D(6),RC_ALL,1)
for i,s in ipairs(lines)do dl:AddText(V2(x+pad,y+pad+(i-1)*lh),u32(WHITE),s)end
curAlpha=prev
popFont(fonts.body)
end)
end)
end
HH.TR.setup()
HH.ib=0
function HH.drawCapBar()
local sw,sh=getScreenResolution()
local f=HH.feat('captrain')
local ip=clamp(HH.ib,0,1)
local k=ip*ip*ip*(ip*(ip*6-15)+10)
local items=HH.capItems()
pushFont(fonts.h);local hh=imgui.GetTextLineHeight();popFont(fonts.h)
pushFont(fonts.body)
local W,pad,gp=D(100),D(8),D(6)
local tw=W-pad*2
local lh=imgui.GetTextLineHeight()
local th,keyH=hh+lh+D(12),lh+D(4)
local H=pad+keyH+gp+#items*th+#items*gp+D(7)+lh+pad
local x=sw-W-D(12)+(1-k)*(W+D(30))
local y=math.floor((sh-H)/2)
local a,b=V2(x,y),V2(x+W,y+H)
local dl=imgui.GetForegroundDrawList()
local r=rad()
local mid=lerpColor(T.accent,T.accent2,0.5)
ShadowRect(dl,a,b,r,1.2)
GlowRect(dl,a,b,mid,0.20,r,4,D(2))
dl:AddRectFilled(a,b,u32(lerpColor(T.bg,T.panel,0.6),0.95),r)
dl:AddRect(a,b,u32(mid,0.55),r,RC_ALL,1.2)
local key=HH.bindText(f,'+')or'-'
local ks=imgui.CalcTextSize(key)
local kw=math.max(D(24),ks.x+D(14))
local ka=V2(a.x+(W-kw)/2,a.y+pad)
dl:AddRectFilled(ka,V2(ka.x+kw,ka.y+keyH),u32(lerpColor(T.bg,T.accent,0.22),0.95),D(6))
dl:AddRect(ka,V2(ka.x+kw,ka.y+keyH),u32(T.accent2,0.50),D(6),RC_ALL,1)
dl:AddText(V2(ka.x+(kw-ks.x)/2,ka.y+(keyH-ks.y)/2),u32(T.text),key)
local ty=ka.y+keyH+gp
for _,it in ipairs(items)do
local ta,tb=V2(a.x+pad,ty),V2(a.x+pad+tw,ty+th)
dl:AddRectFilled(ta,tb,u32(lerpColor(T.bg,T.accent,0.10),0.9),rad())
dl:AddRect(ta,tb,u32(T.accent,0.28),rad(),RC_ALL,1)
pushFont(fonts.h)
local vs=imgui.CalcTextSize(it[2])
dl:AddText(V2(ta.x+(tw-vs.x)/2,ta.y+D(4)),u32(T.text),it[2])
popFont(fonts.h)
local ls=imgui.CalcTextSize(it[1])
dl:AddText(V2(ta.x+(tw-ls.x)/2,tb.y-ls.y-D(4)),u32(T.dim),it[1])
ty=ty+th+gp
end
local yc=ty+D(4)
dl:AddLine(V2(a.x+pad,yc-D(3)),V2(b.x-pad,yc-D(3)),u32(T.accent,0.25),1)
local cs=imgui.CalcTextSize('/hhcap')
dl:AddText(V2(a.x+(W-cs.x)/2,yc+D(3)),u32(T.accent2,0.85),'/hhcap')
popFont(fonts.body)
end
HH.overlay(
function()return(featureEnabled('captrain')and ini.captcha.showBar)or HH.ib>0 end,
function()
if not T.bg or not fonts.body then return end
local dt=math.min(imgui.GetIO().DeltaTime,0.1)
local on=featureEnabled('captrain')and ini.captcha.showBar
local spd=(HH.animOn()and 1 or 100)*ini.main.speed
HH.ib=clamp(HH.ib+(on and 1 or-1)*dt*2.2*spd,0,1)
if HH.ib<=0 and not on then return end
local prevA,prevT=curAlpha,animT
local ipa=HH.ib
curAlpha=ipa*ipa*ipa*(ipa*(ipa*6-15)+10)
animT=HH.animOn()and now()or 0
local snap=snapshot()
local ok,err=pcall(HH.drawCapBar)
if not ok then
recover(snap)
print('[HirotoHelper] инфобар капчи: '..tostring(err))
end
curAlpha,animT=prevA,prevT
end
)
HH.toasts={}
function HH.toast(title,text,kind,dur)
local list,n=HH.toasts,os.clock()
for _,t in ipairs(list)do
if t.title==title and t.text==text then
t.t0=n
return
end
end
list[#list+1]={title=title,text=text,kind=kind or'info',dur=dur or 7,t0=n}
while#list>4 do table.remove(list,1)end
end
local function toastWrap(text,maxw)
local lines,cur={},''
for word in text:gmatch('%S+')do
local try=(cur=='')and word or(cur..' '..word)
if cur~=''and imgui.CalcTextSize(try).x>maxw then
lines[#lines+1]=cur;cur=word
else
cur=try
end
end
if cur~=''then lines[#lines+1]=cur end
return lines
end
function HH.drawToasts()
local list,nowc=HH.toasts,os.clock()
local dt=math.min(imgui.GetIO().DeltaTime,0.1)
local sw,sh=imgui.GetIO().DisplaySize.x,imgui.GetIO().DisplaySize.y
local W=math.min(D(370),sw-D(24))
local pad,isz,r=D(14),D(38),rad()
local textX=pad+isz+D(12)
local fdl=imgui.GetForegroundDrawList()
local IN,OUT=0.35,0.30
for i=#list,1,-1 do
local t=list[i]
if nowc-t.t0>t.dur+OUT then table.remove(list,i)end
end
local yBot=sh-D(22)
for i=#list,1,-1 do
local t=list[i]
if not t.lines then
pushFont(fonts.h);t.tlh=imgui.GetTextLineHeight();popFont(fonts.h)
pushFont(fonts.body)
t.lh=imgui.GetTextLineHeight()
t.lines=toastWrap(t.text,W-textX-pad)
popFont(fonts.body)
t.h=math.max(pad*2+isz,pad+t.tlh+D(4)+#t.lines*t.lh+D(20))
end
local age=nowc-t.t0
local p=1
if HH.animOn()then
if age<IN then p=ease(age/IN)
elseif age>t.dur then p=1-(age-t.dur)/OUT end
elseif age>t.dur then p=0 end
p=clamp(p,0,1)
local target=yBot-t.h
t.cy=t.cy and(t.cy+(target-t.cy)*math.min(1,dt*12))or target
local x=(sw-W)/2
local y=t.cy+(1-p)*D(26)
local a,b=V2(x,y),V2(x+W,y+t.h)
curAlpha=p
ShadowRect(fdl,a,b,r,1.6)
GlowRect(fdl,a,b,T.accent,0.30,r,3,D(2))
fdl:AddRectFilled(a,b,u32(lerpColor(T.panel,T.card,0.6),0.97),r)
fdl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.45),r,RC_ALL,1)
HH.snowCap(fdl,a,b,r,8,D(6))
local ic=V2(a.x+pad,a.y+pad)
fdl:AddRectFilled(ic,V2(ic.x+isz,ic.y+isz),u32(lerpColor(T.bg,T.accent,0.30),0.95),D(10))
fdl:AddRect(ic,V2(ic.x+isz,ic.y+isz),u32(T.accent,0.40),D(10),RC_ALL,1)
local glyph=(t.kind=='warn')and'!'or'i'
pushFont(fonts.h)
local gs=imgui.CalcTextSize(glyph)
fdl:AddText(V2(ic.x+(isz-gs.x)/2,ic.y+(isz-gs.y)/2),u32(T.accent2,1),glyph)
fdl:AddText(V2(a.x+textX,a.y+pad),u32(T.text,1),t.title)
popFont(fonts.h)
pushFont(fonts.body)
local ty=a.y+pad+t.tlh+D(4)
for j,line in ipairs(t.lines)do
fdl:AddText(V2(a.x+textX,ty+(j-1)*t.lh),u32(T.dim,1),line)
end
popFont(fonts.body)
local rem=clamp(1-age/t.dur,0,1)
GradRect(fdl,V2(a.x+pad,b.y-D(9)),V2(a.x+pad+(W-pad*2)*rem,b.y-D(6)),T.accent,T.accent2,D(2),1)
yBot=yBot-(t.h+D(10))*p
end
end
HH.overlay(
function()return#HH.toasts>0 end,
function()
if not T.bg or not fonts.body then return end
local prevA=curAlpha
local snap=snapshot()
local ok,err=pcall(HH.drawToasts)
if not ok then
recover(snap)
HH.toasts={}
print('[HirotoHelper] уведомления: '..tostring(err))
end
curAlpha=prevA
end
)
imgui.OnFrame(function()return HH.mapEdit==true end,function()HH.drawMapEditor();HH.plainCursor()end)
local tabFns={tabHome,tabFeatures,function(w)HH.LOOK.tab(w)end,HH.tabReconnect,HH.J.tab,HH.tabSettings,tabAbout}
imgui.OnInitialize(function()
calcLayout()
imgui.GetIO().IniFilename=nil
local atlas=imgui.GetIO().Fonts
HH.glyphs=HH.ffi.new('unsigned short[9]',{0x20,0xFF,0x400,0x52F,0x2010,0x2026,0x2116,0x2116,0})
local glyphs=HH.glyphs
local dir=getFolderPath(0x14)..'\\'
local function load(list,size)
for _,file in ipairs(list)do
if doesFileExist(dir..file)then
return atlas:AddFontFromFileTTF(dir..file,size,nil,glyphs)
end
end
end
local regular={'arial.ttf','segoeui.ttf','tahoma.ttf','verdana.ttf'}
local bold={'arialbd.ttf','segoeuib.ttf','tahomabd.ttf','verdanab.ttf'}
fonts.body=load(regular,D(16))
fonts.h=load(bold,D(21))or fonts.body
fonts.title=load(bold,D(30))or fonts.h
if not fonts.body then
print('[HirotoHelper] Не найден ни один системный шрифт с кириллицей, текст может отображаться как "?"')
end
applyStyle()
syncStars()
end)
WIN_FLAGS=imgui.WindowFlags.NoTitleBar+imgui.WindowFlags.NoResize+imgui.WindowFlags.NoMove
+imgui.WindowFlags.NoScrollbar+imgui.WindowFlags.NoScrollWithMouse
+imgui.WindowFlags.NoCollapse+imgui.WindowFlags.NoSavedSettings
CHILD_FLAGS=imgui.WindowFlags.NoScrollbar+imgui.WindowFlags.NoScrollWithMouse
local function monitorFps(rawdt,dt)
if not(show and openT>=0.999)or lowFx then return end
fpsAvg=fpsAvg+(rawdt-fpsAvg)*0.05
if fpsAvg>1/40 then slowT=slowT+dt else slowT=0 end
if slowT>2 then lowFx=true end
end
local function drawSidebar(wp,W,H,t)
imgui.SetCursorPos(V2(0,0))
imgui.BeginChild('##side',V2(SIDE_W,H),false,CHILD_FLAGS)
local sdl=imgui.GetWindowDrawList()
imgui.SetCursorPos(V2(D(24),D(24)))
local tp=imgui.GetCursorScreenPos()
GradText(sdl,tp,'Hiroto',fonts.title,t,true)
local th=fonts.title and D(30)+D(8)or D(34)
local hx=tp.x+D(2)
for i=1,#'HELPER'do
local ch=('HELPER'):sub(i,i)
sdl:AddText(V2(hx,tp.y+th),u32(T.dim),ch)
hx=hx+imgui.CalcTextSize(ch).x+D(5)
end
local ITEM_H,GAP=D(44),D(6)
local iw=SIDE_W-D(24)
imgui.SetCursorPos(V2(D(12),D(108)))
local base=imgui.GetCursorScreenPos()
local off=(tab-1)*(ITEM_H+GAP)
local indY=base.y+animate('ind',off,14,off)
local ia,ib=V2(base.x,indY),V2(base.x+iw,indY+ITEM_H)
GlowRect(sdl,ia,ib,T.accent,0.30,rad(),3,D(2))
GradRect(sdl,ia,ib,lerpColor(T.card,T.accent,0.45),lerpColor(T.card,T.accent2,0.30),rad(),0.85)
GradRect(sdl,V2(base.x,indY+D(10)),V2(base.x+D(3),indY+ITEM_H-D(10)),
T.accent2,T.accent,D(2),1)
HH.snowCap(sdl,ia,ib,rad(),5,D(5))
for i,tb in ipairs(tabs)do
imgui.SetCursorScreenPos(V2(base.x,base.y+(i-1)*(ITEM_H+GAP)))
local p=imgui.GetCursorScreenPos()
if imgui.InvisibleButton('##tab'..i,V2(iw,ITEM_H))then goTab(i)end
hoverFx(tb.sub)
local hv=animate('th_'..i,imgui.IsItemHovered()and 1 or 0,14)
local ac=animate('ta_'..i,(tab==i)and 1 or 0,14,(tab==i)and 1 or 0)
if hv>0.01 and ac<0.99 then
sdl:AddRectFilled(p,V2(p.x+iw,p.y+ITEM_H),u32(T.card,hv*0.6*(1-ac)),rad())
end
local col=lerpColor(T.dim,T.text,math.max(hv,ac))
local icol=lerpColor(T.dim,T.accent2,math.max(hv*0.6,ac))
drawIcon(tb.icon,sdl,p.x+D(24)+hv*D(2),p.y+ITEM_H/2,u32(icol),D(8))
local ts=imgui.CalcTextSize(tb.name)
sdl:AddText(V2(p.x+D(46)+hv*D(3),p.y+(ITEM_H-ts.y)/2),u32(col),tb.name)
end
local lh=imgui.GetTextLineHeight()
sdl:AddText(V2(wp.x+D(24),wp.y+H-D(24)-lh*2-D(4)),u32(T.dim),'Arizona RP')
sdl:AddText(V2(wp.x+D(24),wp.y+H-D(24)-lh),u32(T.dim,0.7),'v'..VERSION..'  ·  /'..CMD
..(HH.menuKeyName()and('  ·  '..HH.menuKeyName())or''))
imgui.Dummy(V2(1,1))
imgui.EndChild()
end
local function drawContent(H,CW,dt)
imgui.SetCursorPos(V2(SIDE_W,0))
imgui.BeginChild('##content',V2(CW,H),false,CHILD_FLAGS)
local cdl=imgui.GetWindowDrawList()
local cs=D(34)
imgui.SetCursorPos(V2(PAD,D(20)))
local words=HH.fsWords()
pushFont(fonts.title);imgui.Text(words and'Поиск'or tabs[tab].name);popFont(fonts.title)
local ly=imgui.GetCursorScreenPos()
GradRect(cdl,V2(ly.x+PAD,ly.y+D(1)),V2(ly.x+PAD+D(52),ly.y+D(4)),
T.accent,T.accent2,D(2),1)
imgui.SetCursorPosY(imgui.GetCursorPosY()+D(8))
imgui.SetCursorPosX(PAD)
Dim(words and'Функции и разделы по всему хелперу'or tabs[tab].sub)
local bodyY=imgui.GetCursorPosY()+D(14)
imgui.SetCursorPos(V2(CW-PAD-cs,D(22)))
if CloseButton('x',cs)then setShow(false)end
local sw=D(250)
imgui.SetCursorPos(V2(CW-PAD-cs-D(12)-sw,D(24)))
if HH.input('##fsearch',HH.fsBuf,63,sw)then scrollReset=true end
if HH.fsBuf[0]==0 then
local a,b=imgui.GetItemRectMin(),imgui.GetItemRectMax()
cdl:AddText(V2(a.x+D(11),(a.y+b.y-imgui.GetTextLineHeight())/2),u32(T.dim,0.7),'Поиск по хелперу')
end
local G=D(10)
imgui.SetCursorPos(V2(PAD-G,bodyY-G))
imgui.BeginChild('##body',V2(CW-2*PAD+2*G,H-bodyY-PAD+2*G),false,
imgui.WindowFlags.NoScrollWithMouse)
baseAlpha=fade
imgui.SetCursorPos(V2(G,G))
local cwid=CW-2*PAD
layoutOffset=0
if tabErr[tab]then
Dim('Ошибка во вкладке: '..tabErr[tab],cwid)
Dim('Исправь код и перезагрузи скрипт (Ctrl+R).',cwid)
else
local snap=snapshot()
local ok,err=pcall(words and HH.searchBody or tabFns[tab],cwid,words)
if not ok then
recover(snap)
tabErr[tab]=tostring(err)
print('[HirotoHelper] Ошибка вкладки '..tab..': '..tostring(err))
end
end
imgui.Dummy(V2(1,D(6)))
local maxY=imgui.GetScrollMaxY()
local y=imgui.GetScrollY()
if scrollReset then
scrollCur,scrollTarget,scrollReset=0,0,false
imgui.SetScrollY(0)
else
if math.abs(y-scrollCur)>2 then scrollCur,scrollTarget=y,y end
local wheel=imgui.GetIO().MouseWheel
if wheel~=0 and imgui.IsWindowHovered()then
scrollTarget=scrollTarget-wheel*D(90)
end
scrollTarget=clamp(scrollTarget,0,maxY)
if HH.animOn()then
scrollCur=scrollCur+(scrollTarget-scrollCur)*math.min(1,dt*14*ini.main.speed)
if math.abs(scrollTarget-scrollCur)<0.4 then scrollCur=scrollTarget end
else
scrollCur=scrollTarget
end
if scrollCur~=y then imgui.SetScrollY(scrollCur)end
end
imgui.EndChild()
imgui.EndChild()
end
local function drawOverlays(wp,H,CW,dt,sw,sh)
if tipRequest then
if tipRequest~=tipKey then tipKey=tipRequest;tipT=0 else tipT=tipT+dt end
local ta=clamp((tipT-0.45)/0.15,0,1)*fade
if ta>0.01 then
local fdl=imgui.GetForegroundDrawList()
pushFont(fonts.body)
local ts=imgui.CalcTextSize(tipRequest)
local mp=imgui.GetIO().MousePos
local bw,bh=ts.x+D(24),ts.y+D(16)
local tx=math.min(mp.x+D(16),sw-bw-D(8))
local ty=math.min(mp.y+D(22),sh-bh-D(8))
fdl:AddRectFilled(V2(tx,ty),V2(tx+bw,ty+bh),u32(T.panel,0.97*ta),D(8))
fdl:AddRect(V2(tx,ty),V2(tx+bw,ty+bh),u32(T.accent,0.45*ta),D(8),RC_ALL,1)
fdl:AddText(V2(tx+D(12),ty+D(8)),u32(T.text,ta),tipRequest)
popFont(fonts.body)
end
else
tipKey=nil
end
end
HH.wl=0
function HH.playerName()
local ok,found,id=pcall(sampGetPlayerIdByCharHandle,PLAYER_PED)
if ok and found and type(id)=='number'then
local ok2,nick=pcall(sampGetPlayerNickname,id)
if ok2 and type(nick)=='string'and nick~=''then return u8(nick)end
end
if HH.joinNick and HH.joinNick~=''then return u8(HH.joinNick)end
return nil
end
HH.wN=6
HH.wA0=1
HH.wPages={
{
title='Функции',icon=2,
sub='Модули скрипта собраны в четыре раздела. Включаются одним тумблером.',
cards={
{-1,'Основное','Транспорт, карта и метки','bolt'},
{-1,'Биндер','Команды и действия на одну клавишу','keys'},
{1,'Прочее','Капча, чат, время, ID имущества и экранные виджеты','star'},
{1,'Скрипты','Отдельные скрипты, встроенные в меню','cmd'},
},
},
{
title='Бинды',icon='keys',
sub='Любую функцию можно повесить на клавишу или боковую кнопку мыши.',
cards={
{-1,'Клавиша','Бинд на любую клавишу клавиатуры.','keys'},
{-1,'Боковая кнопка','Или на боковую кнопку мыши.','mouse'},
{1,'Любая функция','Бинд доступен для любой функции из меню.','bolt'},
{1,'Убрать бинд','Backspace убирает назначенный бинд.','back'},
},
},
{
title='Настройки',icon=3,
sub='Анимации, космос и внешний вид под твой вкус.',
cards={
{-1,'Анимации','Плавные анимации интерфейса.','bolt'},
{-1,'Космос','Космический фон и частицы.','star'},
{1,'Прозрачность','Прозрачность окна под твой вкус.','ring'},
{1,'Скругление','Скругление углов окна.','round'},
},
},
{
title='Темы',icon=4,
sub='25 готовых тем и свой акцентный цвет. Они во вкладке «Настройки», раздел «Темы».',
cards={
{-1,'Тёмные','Тёмные цветовые схемы.','moon'},
{-1,'Неоновые','Неоновые цветовые схемы.','bolt'},
{1,'Светлые','Светлые схемы с мягкой тенью.','sun'},
{1,'Свой акцент','Выбери собственный акцентный цвет.','dots'},
},
},
}
HH.wTeasers={
{2,'Функции','Модули, включаемые одним тумблером'},
{'keys','Бинды','Клавиша или боковая кнопка мыши'},
{3,'Настройки','Анимации, космос и внешний вид'},
{4,'Темы','Готовые темы и свой акцентный цвет'},
}
function HH.wPush(a)pushA(HH.wA0*a)end
function HH.wPop(prev)popA(HH.wA0*prev)end
function HH.wBack(p)
p=math.max(0,math.min(1,p))
local c1=1.70158
local c3=c1+1
return 1+c3*(p-1)^3+c1*(p-1)^2
end
function HH.wWrap(text,maxW)
local lines,cur={},''
for word in text:gmatch('%S+')do
local try=(cur=='')and word or(cur..' '..word)
if cur~=''and imgui.CalcTextSize(try).x>maxW then
lines[#lines+1]=cur
cur=word
else
cur=try
end
end
if cur~=''then lines[#lines+1]=cur end
return lines
end
function HH.wText(dl,lines,x,y,lh,col,a,center)
for i,ln in ipairs(lines)do
local px=x
if center then px=x-imgui.CalcTextSize(ln).x/2 end
dl:AddText(V2(px,y+(i-1)*lh),u32(col,a),ln)
end
end
function HH.wGlyph(kind,dl,cx,cy,col,h,chip)
if type(kind)=='number'then drawIcon(kind,dl,cx,cy,col,h);return end
if kind=='check'then
dl:AddLine(V2(cx-h*0.8,cy+h*0.05),V2(cx-h*0.25,cy+h*0.6),col,3)
dl:AddLine(V2(cx-h*0.25,cy+h*0.6),V2(cx+h*0.85,cy-h*0.6),col,3)
elseif kind=='bolt'then
dl:AddLine(V2(cx+h*0.25,cy-h),V2(cx-h*0.5,cy+h*0.1),col,2)
dl:AddLine(V2(cx-h*0.5,cy+h*0.1),V2(cx+h*0.35,cy+h*0.1),col,2)
dl:AddLine(V2(cx+h*0.35,cy+h*0.1),V2(cx-h*0.25,cy+h),col,2)
elseif kind=='keys'then
dl:AddRect(V2(cx-h,cy-h*0.65),V2(cx+h,cy+h*0.65),col,3,RC_ALL,2)
for k=-1,1 do
dl:AddCircleFilled(V2(cx+k*h*0.5,cy-h*0.18),h*0.13,col,8)
end
dl:AddLine(V2(cx-h*0.5,cy+h*0.28),V2(cx+h*0.5,cy+h*0.28),col,2)
elseif kind=='mouse'then
dl:AddRect(V2(cx-h*0.55,cy-h),V2(cx+h*0.55,cy+h),col,h*0.55,RC_ALL,2)
dl:AddLine(V2(cx,cy-h),V2(cx,cy-h*0.15),col,2)
elseif kind=='back'then
dl:AddLine(V2(cx-h,cy),V2(cx+h,cy),col,2)
dl:AddLine(V2(cx-h,cy),V2(cx-h*0.3,cy-h*0.6),col,2)
dl:AddLine(V2(cx-h,cy),V2(cx-h*0.3,cy+h*0.6),col,2)
elseif kind=='star'then
dl:AddTriangleFilled(V2(cx,cy-h),V2(cx-h*0.65,cy),V2(cx+h*0.65,cy),col)
dl:AddTriangleFilled(V2(cx,cy+h),V2(cx-h*0.65,cy),V2(cx+h*0.65,cy),col)
elseif kind=='ring'then
dl:AddCircle(V2(cx,cy),h,col,24,2)
dl:AddCircleFilled(V2(cx,cy),h*0.35,col,12)
elseif kind=='round'then
dl:AddRect(V2(cx-h,cy-h),V2(cx+h,cy+h),col,h*0.6,RC_ALL,2)
elseif kind=='cmd'then
dl:AddLine(V2(cx-h,cy-h*0.6),V2(cx-h*0.2,cy),col,2)
dl:AddLine(V2(cx-h*0.2,cy),V2(cx-h,cy+h*0.6),col,2)
dl:AddLine(V2(cx+h*0.1,cy+h*0.7),V2(cx+h,cy+h*0.7),col,2)
elseif kind=='moon'then
dl:AddCircleFilled(V2(cx,cy),h,col,24)
dl:AddCircleFilled(V2(cx+h*0.55,cy-h*0.3),h*0.85,chip or col,24)
elseif kind=='sun'then
dl:AddCircleFilled(V2(cx,cy),h*0.5,col,16)
for k=0,7 do
local an=k*math.pi/4
dl:AddLine(V2(cx+math.cos(an)*h*0.78,cy+math.sin(an)*h*0.78),
V2(cx+math.cos(an)*h*1.05,cy+math.sin(an)*h*1.05),col,2)
end
elseif kind=='dots'then
dl:AddCircleFilled(V2(cx-h*0.6,cy+h*0.35),h*0.38,col,12)
dl:AddCircleFilled(V2(cx+h*0.6,cy+h*0.35),h*0.38,col,12)
dl:AddCircleFilled(V2(cx,cy-h*0.5),h*0.38,col,12)
end
end
function HH.wMedal(dl,cx,cy,r,t,tt,kind)
local p=HH.wBack(tt/0.65)
local rr=r*p
if rr<1 then return end
local c=V2(cx,cy)
if not lowFx then
Blob(dl,cx,cy,r*3.4,T.accent,0.22*math.min(1,tt/0.8))
end
local pulse=0.5+0.5*math.sin(t*2.0)
dl:AddCircle(c,rr+D(12)+pulse*D(5),u32(T.accent2,0.10+0.16*pulse),56,1.5)
dl:AddCircleFilled(c,rr+D(5),u32(T.accent,0.10),56)
dl:AddCircleFilled(c,rr,u32(lerpColor(T.bg,T.accent,0.30),0.97),56)
dl:AddCircle(c,rr,u32(lerpColor(T.accent,T.accent2,0.5),0.95),56,2)
for k=0,2 do
local col=(k%2==0)and T.accent2 or T.accent
local orr=rr+D(20)
local an=t*0.9+k*2.0944
dl:AddCircleFilled(V2(cx+math.cos(an)*orr,cy+math.sin(an)*orr),D(3),u32(col,0.95),12)
local an2=an-0.22
dl:AddCircleFilled(V2(cx+math.cos(an2)*orr,cy+math.sin(an2)*orr),D(2),u32(col,0.45),10)
end
if kind=='logo'then
pushFont(fonts.title)
local ts=imgui.CalcTextSize('H')
popFont(fonts.title)
GradText(dl,V2(cx-ts.x/2,cy-ts.y/2),'H',fonts.title,t,true)
else
HH.wGlyph(kind,dl,cx,cy,u32(T.accent2),rr*0.42,u32(lerpColor(T.bg,T.accent,0.30),0.97))
end
end
function HH.wCard(dl,a,b,e,title,text,glyph)
local cw=b.x-a.x
GlowRect(dl,a,b,T.accent,0.18,rad(),2,D(2))
dl:AddRectFilled(a,b,u32(lerpColor(T.panel,T.card,0.6),0.94),rad())
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.40),rad(),RC_ALL,1)
local grow=ease(clamp((e-0.35)/0.65,0,1))
if grow>0.01 then
GradRect(dl,V2(a.x+D(14),a.y+D(2)),V2(a.x+D(14)+(cw-D(28))*grow,a.y+D(4)),
T.accent,T.accent2,D(2),1)
end
local ic=V2(a.x+D(16),a.y+D(16))
local chipCol=lerpColor(T.bg,T.accent,0.30)
dl:AddRectFilled(ic,V2(ic.x+D(38),ic.y+D(38)),u32(chipCol,0.95),D(10))
HH.wGlyph(glyph,dl,ic.x+D(19),ic.y+D(19),u32(T.accent2),D(9),u32(chipCol,0.95))
pushFont(fonts.h)
local th=imgui.CalcTextSize(title).y
dl:AddText(V2(a.x+D(64),ic.y+(D(38)-th)/2),u32(T.text),title)
popFont(fonts.h)
HH.wText(dl,HH.wWrap(text,cw-D(32)),a.x+D(16),a.y+D(64),D(21),T.dim,1,false)
end
function HH.wBg(dl,wp,W,H,R,t,ws,wl)
HH.wPush(wl)
dl:AddRectFilled(wp,V2(wp.x+W,wp.y+H),u32(T.bg,0.95),R)
local gx0,gx1=wp.x+R,wp.x+W-R
local gy0,gy1=wp.y+2,wp.y+H*0.5
local gw=gx1-gx0
local fw=math.min(D(110),gw/2)
local cL=lerpColor(T.accent,T.accent2,fw/gw)
local cR=lerpColor(T.accent,T.accent2,1-fw/gw)
dl:AddRectFilledMultiColor(V2(gx0+fw,gy0),V2(gx1-fw,gy1),
u32(cL,0.20),u32(cR,0.20),u32(cR,0),u32(cL,0))
dl:AddRectFilledMultiColor(V2(gx0,gy0),V2(gx0+fw,gy1),
u32(T.accent,0),u32(cL,0.20),u32(cL,0),u32(T.accent,0))
dl:AddRectFilledMultiColor(V2(gx1-fw,gy0),V2(gx1,gy1),
u32(cR,0.20),u32(T.accent2,0),u32(T.accent2,0),u32(cR,0))
if not lowFx then
Blob(dl,wp.x+W*ws.bx,wp.y+H*0.30,D(260),T.accent,0.22)
Blob(dl,wp.x+W*(1-ws.bx),wp.y+H*0.88,D(220),T.accent2,0.12)
end
drawParticles(dl,wp,W,H,R,t)
HH.wPop(1)
end
function HH.wPageHello(dl,wp,W,H,t,ws,pg,ox)
local tt=ws.t
local cx=wp.x+W/2+ox
local top=wp.y+D(62)
HH.wPush(pg)
HH.wMedal(dl,cx,top+D(54),D(42),t,tt,'logo')
local p1=ease(clamp((tt-0.15)/0.5,0,1))
pushFont(fonts.title)
local tw=imgui.CalcTextSize('Hiroto Helper').x
popFont(fonts.title)
HH.wPush(pg*p1)
GradText(dl,V2(cx-tw/2,top+D(112)+(1-p1)*D(14)),'Hiroto Helper',fonts.title,t,true)
HH.wPop(pg)
local name=HH.playerName()
local list,total={},0
pushFont(fonts.h)
local function add(str,isName)
for ch in str:gmatch('[%z\1-\127\194-\244][\128-\191]*')do
local w=imgui.CalcTextSize(ch).x
list[#list+1]={ch=ch,w=w,name=isName}
total=total+w
end
end
add(name and'Добро пожаловать, 'or'Добро пожаловать',false)
if name then add(name,true)end
add('!',false)
local gy=top+D(160)
local x=cx-total/2
for i,c in ipairs(list)do
local p=ease(clamp((tt-0.55-i*0.03)/0.35,0,1))
if p>0.01 then
local col=T.text
if c.name then
col=lerpColor(T.accent,T.accent2,0.5+0.5*math.sin(t*2.2+i*0.6))
end
dl:AddText(V2(x,gy+(1-p)*D(10)),u32(col,p),c.ch)
end
x=x+c.w
end
popFont(fonts.h)
local p2=ease(clamp((tt-1.35)/0.5,0,1))
if p2>0.01 then
local lines=HH.wWrap('Спасибо, что выбрали Hiroto Helper. Сейчас коротко покажу, что здесь есть.',D(520))
HH.wText(dl,lines,cx,top+D(200)+(1-p2)*D(8),D(22),T.dim,p2,true)
end
local gap=D(14)
local pw=(W-D(80)-gap*3)/4
local ph=D(128)
for i,it in ipairs(HH.wTeasers)do
local side=(i<=2)and-1 or 1
local delay=1.6+((i==1 or i==4)and 0 or 0.18)
local e=ease(clamp((tt-delay)/0.55,0,1))
if e>0.01 then
local a=V2(wp.x+D(40)+(i-1)*(pw+gap)+ox+side*(1-e)*D(80),top+D(266))
HH.wPush(pg*e)
HH.wCard(dl,a,V2(a.x+pw,a.y+ph),e,it[2],it[3],it[1])
HH.wPop(pg)
end
end
HH.wPop(1)
end
function HH.wPageInfo(dl,wp,W,H,t,ws,pg,ox,step)
local P=HH.wPages[step-1]
if not P then return end
local tt=ws.t
local cx=wp.x+W/2+ox
local top=wp.y+D(66)
local my=top+D(54)
HH.wPush(pg)
local m,gap=D(34),D(16)
local cw=math.max(D(170),math.min(D(250),(W-m*2-D(300)-gap*2)/2))
local ch=D(150)
local ys={top+D(16),top+D(16)+ch+D(16)}
local cnt={[-1]=0,[1]=0}
local rects={}
for i,c in ipairs(P.cards)do
local side=c[1]
cnt[side]=cnt[side]+1
local slot=cnt[side]
local delay=0.30+(slot-1)*0.2+((side==1)and 0.08 or 0)
local e=ease(clamp((tt-delay)/0.55,0,1))
local x=(side==-1)and(wp.x+m)or(wp.x+W-m-cw)
x=x+ox+side*(1-e)*D(90)
rects[i]={a=V2(x,ys[slot]or ys[2]),e=e,side=side,slot=slot}
end
for _,r in ipairs(rects)do
if r.slot==1 and r.e>0.01 then
local sx=(r.side==-1)and(r.a.x+cw)or r.a.x
local sy=r.a.y+ch/2
local ex,ey=cx+r.side*D(50),my
dl:AddLine(V2(sx,sy),V2(ex,ey),u32(T.accent,0.28*r.e),1.5)
if HH.animOn()and not lowFx then
local u=(t*0.4+((r.side==1)and 0.5 or 0))%1
dl:AddCircleFilled(V2(sx+(ex-sx)*u,sy+(ey-sy)*u),D(3),
u32(T.accent2,0.9*r.e*math.sin(u*math.pi)),10)
end
end
end
HH.wMedal(dl,cx,my,D(40),t,tt,P.icon)
local p1=ease(clamp((tt-0.12)/0.5,0,1))
pushFont(fonts.title)
local tw=imgui.CalcTextSize(P.title).x
popFont(fonts.title)
HH.wPush(pg*p1)
GradText(dl,V2(cx-tw/2,top+D(108)+(1-p1)*D(12)),P.title,fonts.title,t,true)
HH.wPop(pg)
local p2=ease(clamp((tt-0.25)/0.5,0,1))
if p2>0.01 then
HH.wText(dl,HH.wWrap(P.sub,D(290)),cx,top+D(154)+(1-p2)*D(8),D(22),T.dim,p2,true)
end
for i,c in ipairs(P.cards)do
local r=rects[i]
if r.e>0.01 then
HH.wPush(pg*r.e)
HH.wCard(dl,r.a,V2(r.a.x+cw,r.a.y+ch),r.e,c[2],c[3],c[4])
HH.wPop(pg)
end
end
HH.wPop(1)
end
function HH.wPageEnd(dl,wp,W,H,t,ws,pg,ox)
local tt=ws.t
local cx=wp.x+W/2+ox
local top=wp.y+D(66)
HH.wPush(pg)
HH.wMedal(dl,cx,top+D(54),D(40),t,tt,'check')
local p1=ease(clamp((tt-0.12)/0.5,0,1))
pushFont(fonts.title)
local tw=imgui.CalcTextSize('Всё готово!').x
popFont(fonts.title)
HH.wPush(pg*p1)
GradText(dl,V2(cx-tw/2,top+D(108)+(1-p1)*D(12)),'Всё готово!',fonts.title,t,true)
HH.wPop(pg)
local p2=ease(clamp((tt-0.25)/0.5,0,1))
if p2>0.01 then
local lines=HH.wWrap('Hiroto Helper ждёт тебя. Запомни три быстрых действия:',D(560))
HH.wText(dl,lines,cx,top+D(154)+(1-p2)*D(8),D(22),T.dim,p2,true)
end
local items={{'/hh','Открыть меню'},{'Esc','Закрыть меню'},{'Backspace','Убрать бинд'}}
local kw,kh,kg=D(210),D(122),D(16)
local x0=cx-(kw*3+kg*2)/2
local ky=top+D(222)
for i,it in ipairs(items)do
local e=ease(clamp((tt-0.5-(i-1)*0.15)/0.55,0,1))
if e>0.01 then
local a=V2(x0+(i-1)*(kw+kg),ky+(1-e)*D(34))
local b=V2(a.x+kw,a.y+kh)
HH.wPush(pg*e)
GlowRect(dl,a,b,T.accent,0.18,rad(),2,D(2))
dl:AddRectFilled(a,b,u32(lerpColor(T.panel,T.card,0.6),0.94),rad())
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.40),rad(),RC_ALL,1)
pushFont(fonts.h)
local ts=imgui.CalcTextSize(it[1])
popFont(fonts.h)
local capW,capH=ts.x+D(34),D(42)
local capX=a.x+(kw-capW)/2
local capY=a.y+D(18)
local press=0
if HH.animOn()then press=math.max(0,math.sin(t*1.8+i*1.3))^10*D(3)end
dl:AddRectFilled(V2(capX,capY+D(4)),V2(capX+capW,capY+capH+D(4)),
u32(lerpColor(T.bg,T.accent,0.12)),D(9))
dl:AddRectFilled(V2(capX,capY+press),V2(capX+capW,capY+capH+press),
u32(lerpColor(T.bg,T.accent,0.32)),D(9))
dl:AddRect(V2(capX,capY+press),V2(capX+capW,capY+capH+press),
u32(T.accent2,0.9),D(9),RC_ALL,1.5)
pushFont(fonts.h)
dl:AddText(V2(capX+D(17),capY+press+(capH-ts.y)/2),u32(T.text),it[1])
popFont(fonts.h)
local dsz=imgui.CalcTextSize(it[2])
dl:AddText(V2(a.x+(kw-dsz.x)/2,a.y+D(84)),u32(T.dim),it[2])
HH.wPop(pg)
end
end
HH.wPop(1)
end
function HH.wGo(n)
local ws=HH.ws
if not ws then return end
n=math.max(1,math.min(HH.wN,n))
if n==ws.goal then return end
ws.dir=(n>ws.goal)and 1 or-1
ws.goal=n
end
function HH.wDone()
ini.main.welcomed=true
save()
HH.ws=nil
end
function HH.wNav(dl,wp,W,H,t,ws,wl)
local N=HH.wN
local cx=wp.x+W/2
local last=(ws.goal==N)
HH.wPush(wl)
local label='Знакомство'
dl:AddText(V2(wp.x+D(28),wp.y+D(24)),u32(T.dim),label)
local lw=imgui.CalcTextSize(label).x
dl:AddText(V2(wp.x+D(28)+lw+D(10),wp.y+D(24)),u32(T.accent2),
string.format('%d / %d',ws.goal,N))
if not last then
imgui.SetCursorScreenPos(V2(wp.x+W-D(28)-D(120),wp.y+D(16)))
if Button('Пропустить',D(120),D(32),'secondary','welcome_skip')then HH.wDone()end
end
local gap=D(8)
local widths,total={},0
for i=1,N do
local act=animate('wdot'..i,(ws.goal==i)and 1 or 0,14,(i==1)and 1 or 0)
widths[i]=D(8)+D(20)*act
total=total+widths[i]
end
total=total+gap*(N-1)
local x=cx-total/2
local y=wp.y+H-D(90)
for i=1,N do
local w=widths[i]
imgui.SetCursorScreenPos(V2(x,y-D(6)))
if imgui.InvisibleButton('##wdot'..i,V2(w,D(20)))then HH.wGo(i)end
hoverFx()
local act=(w-D(8))/D(20)
local al=(i<=ws.goal)and(0.55+0.45*act)or 0.28
GradRect(dl,V2(x,y),V2(x+w,y+D(8)),T.accent,T.accent2,D(4),al)
x=x+w+gap
end
local by,bh=wp.y+H-D(66),D(44)
local nw=last and D(220)or D(180)
local pw,g2=D(130),D(14)
local hasBack=ws.goal>1
local bx=cx-(nw+(hasBack and(pw+g2)or 0))/2
if hasBack then
imgui.SetCursorScreenPos(V2(bx,by))
if Button('Назад',pw,bh,'secondary','welcome_back')then HH.wGo(ws.goal-1)end
bx=bx+pw+g2
end
if last then
local pulse=0.6+0.4*math.sin(t*3)
GlowRect(dl,V2(bx,by),V2(bx+nw,by+bh),T.accent2,0.30*pulse,rad(),3,D(2))
end
imgui.SetCursorScreenPos(V2(bx,by))
if Button(last and'Начать'or'Далее',nw,bh,'primary',last and'welcome_start'or'welcome_next')then
if last then HH.wDone()else HH.wGo(ws.goal+1)end
end
HH.wPop(1)
end
function HH.wDraw(dl,wp,W,H,R,t,ws,wl)
local pg=wl*(1-ease(ws.out))
local ox=-ws.dir*ease(ws.out)*D(36)
HH.wBg(dl,wp,W,H,R,t,ws,wl)
if ws.step==1 then
HH.wPageHello(dl,wp,W,H,t,ws,pg,ox)
elseif ws.step>=HH.wN then
HH.wPageEnd(dl,wp,W,H,t,ws,pg,ox)
else
HH.wPageInfo(dl,wp,W,H,t,ws,pg,ox,ws.step)
end
HH.wNav(dl,wp,W,H,t,ws,wl)
end
function HH.drawWelcome(wp,W,H,R,dt,t)
HH.wl=math.min(1,HH.wl+dt*(HH.animOn()and 1.4 or 100)*ini.main.speed)
local wl=ease(HH.wl)
if not HH.ws then
HH.ws={step=1,goal=1,t=0,out=0,dir=1,bx=0.18}
end
local ws=HH.ws
local spd=(HH.animOn()and 1 or 100)*ini.main.speed
if ws.goal~=ws.step then
ws.out=math.min(1,ws.out+dt*6*spd)
if ws.out>=1 then ws.step=ws.goal;ws.out=0;ws.t=0 end
else
ws.t=ws.t+dt*spd
end
local k=(ws.goal-1)/(HH.wN-1)
ws.bx=ws.bx+((0.18+0.64*k)-ws.bx)*math.min(1,dt*3*spd)
imgui.SetCursorPos(V2(0,0))
imgui.BeginChild('##welcome',V2(W,H),false,CHILD_FLAGS)
local dl=imgui.GetWindowDrawList()
local snap=snapshot()
HH.wA0=curAlpha
local ok,err=pcall(HH.wDraw,dl,wp,W,H,R,t,ws,wl)
if not ok then
recover(snap)
print('[HirotoHelper] приветствие: '..tostring(err))
ini.main.welcomed=true
HH.ws=nil
end
imgui.Dummy(V2(1,1))
imgui.EndChild()
end
function HH.UI.calm()return show and openT>=0.999 and contentFade>=1 and themeT>=1 end
imgui.OnFrame(
function()return show or openT>0.001 end,
function()
local rawdt=imgui.GetIO().DeltaTime
local dt=math.min(rawdt,0.1)
frameDt=dt
HH.wantText=imgui.GetIO().WantTextInput
tipRequest=nil
cardIdx=0
curAlpha=1
if resetArm>0 then resetArm=resetArm-dt end
if HH.animOn()then
local step=dt/(OPEN_DUR/ini.main.speed)
if show then openT=math.min(1,openT+step)
else openT=math.max(0,openT-step*1.4)end
contentFade=math.min(1,contentFade+dt*2.2*ini.main.speed)
featureGroupAnim=math.min(1,featureGroupAnim+dt*10*ini.main.speed)
else
openT,contentFade=show and 1 or 0,1
featureGroupAnim=1
end
if openT<=0.001 and not show then openT=0;fade=0;return end
fade=openT*openT*(3-2*openT)
baseAlpha=fade
local slide=(1-ease(openT))*D(36)
local t=HH.animOn()and now()or 0
animT=t
monitorFps(rawdt,dt)
if themeT<1 then
themeT=math.min(1,themeT+dt/(0.55/ini.main.speed))
blendTheme(themeT*themeT*(3-2*themeT))
applyColors()
end
syncStars()
if HH.animOn()and ini.main.particles then updateSpace(dt)end
local sw,sh=getScreenResolution()
WIN_W,WIN_H=math.min(D(1100),sw-40),math.min(D(720),sh-40)
local R,W,H=D(ini.main.rounding),WIN_W,WIN_H
HH.winterK=animate('winter',ini.main.winter and 1 or 0,5,ini.main.winter and 1 or 0)
local bdl=imgui.GetBackgroundDrawList()
bdl:AddRectFilled(V2(0,0),V2(sw,sh),u32(lerpColor(T.bg,{0,0,0},0.6),ini.main.dim*fade))
if not basePos then basePos={x=math.floor((sw-W)/2),y=math.floor((sh-H)/2)}end
local m=D(10)
local function keep(v,size,screen)return math.floor(clamp(v,math.min(m,(screen-size)/2),math.max(screen-size-m,(screen-size)/2)))end
local io,d=imgui.GetIO(),HH.mainDrag
if d then
if imgui.IsMouseDown(0)then basePos.x,basePos.y=io.MousePos.x-d.x,io.MousePos.y-d.y else HH.mainDrag=nil end
end
basePos.x,basePos.y=keep(basePos.x,W,sw),keep(basePos.y,H,sh)
imgui.SetNextWindowPos(V2(basePos.x,basePos.y+slide),imgui.Cond.Always)
imgui.SetNextWindowSize(V2(W,H),imgui.Cond.Always)
imgui.PushStyleVarFloat(imgui.StyleVar.Alpha,fade)
curAlpha=fade
imgui.PushStyleVarFloat(imgui.StyleVar.WindowRounding,R)
imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding,V2(0,0))
imgui.Begin('##hirotohelper',winOpen,WIN_FLAGS)
pushFont(fonts.body)
local wp=imgui.GetWindowPos()
local dl=imgui.GetWindowDrawList()
local wa,wb=wp,V2(wp.x+W,wp.y+H)
local pulse=0.75+0.25*math.sin(t*1.5)
GlowRect(bdl,wa,wb,lerpColor(T.accent,T.accent2,0.5),0.16*pulse,R,7,D(2))
ShadowRect(bdl,wa,wb,R,2.2)
local wk=HH.winter()
HH.snowBack(bdl,sw,sh,t,wk)
HH.icicles(bdl,wa,wb,R,3)
HH.snowCap(bdl,wa,wb,R,2,D(12))
dl:AddRectFilled(wa,wb,u32(T.bg,ini.main.opacity),R)
drawNebula(dl,wp,W,H,t)
HH.snowHills(dl,wa,wb,R,1,wk)
dl:AddRectFilled(wa,V2(wp.x+SIDE_W,wp.y+H),u32(T.panel,0.62),R,RC_LEFT)
dl:AddLine(V2(wp.x+SIDE_W,wp.y+R),V2(wp.x+SIDE_W,wp.y+H-R),u32(T.accent,0.22),1)
drawParticles(dl,wp,W,H,R,t)
dl:AddRect(wa,wb,u32(lerpColor(T.accent,T.accent2,0.5),0.55),R,RC_ALL,1.5)
HH.snowCap(dl,wa,wb,R,2,D(12))
drawSidebar(wp,W,H,t)
local CW=W-SIDE_W
drawContent(H,CW,dt)
if not ini.main.welcomed then HH.drawWelcome(wp,W,H,R,dt,t)end
if openT>=0.999 and not HH.mainDrag and imgui.IsMouseClicked(0)and imgui.IsWindowHovered(imgui.HoveredFlags.ChildWindows)
and not imgui.IsAnyItemHovered()and not imgui.IsAnyItemActive()then
HH.mainDrag={x=io.MousePos.x-basePos.x,y=io.MousePos.y-basePos.y}
end
popFont(fonts.body)
imgui.End()
imgui.PopStyleVar(3)
curAlpha=1
drawFeatureModals(wp,W,H)
drawOverlays(wp,H,CW,dt,sw,sh)
HH.plainCursor()
end
)
function sampev.onShowDialog(id,style,title,button1,button2,text)
HH.safe(HH.onDialog,id,style,title,button1,button2,text)
return HH.safe(HH.onDialogFeatures,id,style,title,button1,button2,text)
end
function sampev.onSendDialogResponse(id,button,list,input)
return HH.safe(HH.onDialogResp,id,button,list,input)
end
function sampev.onSendCommand(command)
return HH.safe(HH.onCommand,command)
end
function sampev.onShowTextDraw(textdrawId,data)
HH.safe(HH.capTdMark,textdrawId,data)
local r0=HH.safe(HH.omTextDraw,textdrawId,data)
local r1=HH.safe(HH.msTextDraw,textdrawId,data)
local r2=HH.safe(HH.onTextDraw,textdrawId,data)
return r2 or r1 or r0
end
HH.s.paraBody=HH.dec('Моментальное торможение с парашютом')
HH.s.paraTag=HH.dec('[Тюнинг]')
function sampev.onServerMessage(color,text)
local changed=false
if text:find(HH.s.paraBody,1,true)then
local a,b=text:find(HH.s.paraTag,1,true)
if a then
text=(text:sub(1,a-1)..'[Hiroto Helper]'..text:sub(b+1)):gsub('{%x%x%x%x%x%x}','')
local ac=T.accent or{0.55,0.36,0.96}
local r=math.floor(ac[1]*255+0.5)
local g=math.floor(ac[2]*255+0.5)
local bl=math.floor(ac[3]*255+0.5)
color=bit.tobit(r*16777216+g*65536+bl*256+255)
changed=true
end
end
local r0=HH.safe(HH.omMsg,color,text)
if type(r0)=='table'then color,text,changed=r0[1],r0[2],true end
local r1=HH.safe(HH.msMsg,color,text)
if type(r1)=='table'then color,text,changed=r1[1],r1[2],true end
local r2=HH.safe(HH.onMsg,color,text)
if r2==false then return false end
if type(r2)=='table'then return r2 end
if changed then return{color,text}end
end
function sampev.onTextDrawSetString(id,text)
local r0=HH.safe(HH.omTdString,id,text)
if type(r0)=='table'then text=r0[2]end
local r1=HH.safe(HH.msTdString,id,text)
return r1 or r0
end
function sampev.onCreate3DText(id,color,position,distance,testLOS,attachedPlayerId,attachedVehicleId,text)
local r0=HH.safe(HH.om3d,id,color,position,distance,testLOS,attachedPlayerId,attachedVehicleId,text)
if type(r0)=='table'then text=r0[8]end
local r1=HH.safe(HH.ms3d,id,color,position,distance,testLOS,attachedPlayerId,attachedVehicleId,text)
return r1 or r0
end
function sampev.onSetObjectMaterialText(id,data)
return HH.safe(HH.msObjMat,id,data,true)
end
function sampev.onSetPlayerObjectMaterialText(id,data)
return HH.safe(HH.msObjMat,id,data,false)
end
function sampev.onGivePlayerMoney(money)
return HH.safe(HH.onGiveMoney)
end
function sampev.onResetPlayerMoney()
return HH.safe(HH.onGiveMoney)
end
function sampev.onPassengerSync(playerId,data)
HH.safe(HH.onPassenger,playerId,data)
end
function sampev.onSetCheckpoint(position,radius)HH.safe(HH.cpSet,'std',position)end
function sampev.onDisableCheckpoint()HH.cp.std=nil end
function sampev.onSetRaceCheckpoint(kind,position,nextPosition,size)HH.safe(HH.cpSet,'race',position)end
function sampev.onDisableRaceCheckpoint()HH.cp.race=nil end
function sampev.onSetWorldTime(hour)
return HH.safe(HH.onSetTime,hour)
end
function sampev.onSetPlayerTime(hour,minute)
return HH.safe(HH.onSetTime,hour)
end
function sampev.onSetWeather(weatherId)
return HH.safe(HH.onSetWeather,weatherId)
end
function sampev.onInitGame(playerId,hostName,settings,vehicleModels,unknown)
return HH.safe(HH.onInitGame,playerId,hostName,settings,vehicleModels,unknown)
end
function sampev.onSendClientJoin(version,mod,nickname,response,authKey,clientVer,unk)
HH.joinNick=nickname
end
HH.FB_URL='https://hh-helper-bd59a-default-rtdb.europe-west1.firebasedatabase.app'
HH.FB_KEY='AIzaSyAX1lf71idxbQpLt8wC7jeanEJ7fWpZU2A'
function HH.initNetFiles()
local dir=HH.DIR
HH.NET_F={
auth=dir..'net_auth.json',
put=dir..'net_put.json',
usr=dir..'net_users.json',
all=dir..'net_all.json',
old=dir..'net_old.json',
del=dir..'net_del.json',
rt=dir..'net.dat',
cfg=dir..'net_c',
}
for i=0,15 do os.remove(HH.NET_F.cfg..i..'.cfg')end
end
HH.initNetFiles()
HH.net={online=0,total=0,users={},ok=false,okAt=0,last=nil,phase=nil,t0=0,pollAt=0,
fails=0,nextAt=os.clock()+10,allDone=false,cfgN=0,cfgs={},err='',rt=nil}
HH.lab={list={},at=0,t=nil}
HH.LAB_CFG={
maxDist=50,
height=0.30,
size=0.5,
}
HH.LAB_LIFT=true
HH.LAB_RING=true
function HH.initLabCfg()
local hl=ini.hhlabel
if type(hl)~='table'then hl={};ini.hhlabel=hl end
if hl.dv~=5 then
if hl.dv~=2 and hl.dv~=3 and hl.dv~=4 then hl.enabled=true end
hl.dv=5
hl.maxDist,hl.height,hl.size,hl.yOffset,hl.lift,hl.ring,hl.showSelf=nil,nil,nil,nil,nil,nil,nil
dirty=true
end
hl.enabled=hl.enabled==true
end
HH.initLabCfg()
HH.labOn=imgui.new.bool(ini.hhlabel.enabled)
function HH.urlenc(str)
return(tostring(str):gsub('[^%w%-_%.~]',function(c)return string.format('%%%02X',c:byte())end))
end
function HH.q(str)
return'"'..(tostring(str):gsub('"','\\"'))..'"'
end
function HH.jstr(s)
s=tostring(s):gsub('[%c"\\]',function(c)
if c=='"'then return'\\"'elseif c=='\\'then return'\\\\'end
return string.format('\\u%04x',c:byte())
end)
return'"'..s..'"'
end
function HH.curlQuote(s)
s=tostring(s):gsub('\\','\\\\'):gsub('"','\\"'):gsub('\r','\\r'):gsub('\n','\\n')
return'"'..s..'"'
end
function HH.toHex(s)return(s:gsub('.',function(c)return string.format('%02x',c:byte())end))end
function HH.fromHex(h)return(h:gsub('%x%x',function(x)return string.char(tonumber(x,16))end))end
pcall(HH.ffi.cdef,[[
typedef struct { uint32_t cbData; uint8_t* pbData; } HH_BLOB;
int __stdcall CryptProtectData(HH_BLOB* dataIn, const wchar_t* desc, HH_BLOB* entropy, void* reserved, void* prompt, uint32_t flags, HH_BLOB* dataOut);
int __stdcall CryptUnprotectData(HH_BLOB* dataIn, wchar_t** desc, HH_BLOB* entropy, void* reserved, void* prompt, uint32_t flags, HH_BLOB* dataOut);
]])
pcall(HH.ffi.cdef,'void* __stdcall LocalFree(void* hMem);')
function HH.dpapi(data,protect)
if type(data)~='string'or#data==0 then return nil end
local ffi=HH.ffi
local ok,res=pcall(function()
local crypt=ffi.load('crypt32')
local buf=ffi.new('uint8_t[?]',#data)
ffi.copy(buf,data,#data)
local inb=ffi.new('HH_BLOB')
inb.cbData,inb.pbData=#data,buf
local outb=ffi.new('HH_BLOB')
local r
if protect then r=crypt.CryptProtectData(inb,nil,nil,nil,nil,0,outb)
else r=crypt.CryptUnprotectData(inb,nil,nil,nil,nil,0,outb)end
if r==0 then return nil end
local s=ffi.string(outb.pbData,outb.cbData)
pcall(function()ffi.C.LocalFree(outb.pbData)end)
return s
end)
return ok and res or nil
end
function HH.rtSave(rt)
if type(rt)~='string'or rt==''then os.remove(HH.NET_F.rt);return end
local enc=HH.dpapi(rt,true)
local f=io.open(HH.NET_F.rt,'wb')
if not f then return end
f:write(enc and('D:'..HH.toHex(enc))or('P:'..HH.toHex(rt)))
f:close()
end
function HH.rtLoad()
local raw=readFile(HH.NET_F.rt)
if raw and raw~=''then
local kind,hex=raw:match('^(%a):(%x+)')
if kind=='D'then
local v=HH.dpapi(HH.fromHex(hex),false)
if v and#v>10 then return v end
elseif kind=='P'then
local v=HH.fromHex(hex)
if#v>10 then return v end
end
end
local old=ini.hhlabel.rt
if type(old)=='string'and#old>10 then
HH.rtSave(old)
ini.hhlabel.rt=nil
dirty=true
return old
end
ini.hhlabel.rt=nil
return nil
end
HH.net.rt=HH.rtLoad()
function HH.netCurl()
local path=(os.getenv('SystemRoot')or'C:\\Windows')..'\\System32\\curl.exe'
local f=io.open(path,'rb')
if not f then return nil end
f:close()
return path
end
function HH.netCfgClean()
local N=HH.net
for i=#N.cfgs,1,-1 do os.remove(N.cfgs[i]);N.cfgs[i]=nil end
end
function HH.netRun(spec)
local curl=HH.netCurl()
if not curl then return false end
local N=HH.net
N.cfgN=N.cfgN+1
local path=HH.NET_F.cfg..(N.cfgN%16)..'.cfg'
local L={}
if spec.method then L[#L+1]='request = '..HH.curlQuote(spec.method)end
for _,h in ipairs(spec.headers or{})do L[#L+1]='header = '..HH.curlQuote(h)end
if spec.data then L[#L+1]='data = '..HH.curlQuote(spec.data)end
if spec.out then L[#L+1]='output = '..HH.curlQuote(spec.out)end
L[#L+1]='url = '..HH.curlQuote(spec.url)
local f=io.open(path,'wb')
if not f then return false end
f:write(table.concat(L,'\n'),'\n')
f:close()
N.cfgs[#N.cfgs+1]=path
local ffi=require('ffi')
pcall(ffi.cdef,'unsigned int WinExec(const char* lpCmdLine, unsigned int uCmdShow);')
local line=HH.q(curl)..' -s -m 12 -K '..HH.q(path)
local ok,r=pcall(function()return ffi.C.WinExec(line,0)end)
return ok and tonumber(r)~=nil and tonumber(r)>31
end
function HH.netParse(txt)
if not txt or txt==''then return nil end
local tr=txt:match('^%s*(.-)%s*$')
if tr=='null'then return{}end
local ok,data=pcall(decodeJson,tr)
if ok and type(data)=='table'then return data end
return nil
end
function HH.netFail(soft)
local N=HH.net
N.phase=nil
N.fails=N.fails+1
HH.netCfgClean()
if soft then
N.nextAt=os.clock()+60
else
N.nextAt=os.clock()+math.min(90,20*N.fails)
end
end
function HH.netErr(d)
local e=d.error
if type(e)=='table'then e=e.message or e.status or'error'end
return tostring(e)
end
function HH.netKick()
local N=HH.net
if N.phase then return end
local at=math.max(os.clock()+4,(N.putAt or-100)+25)
if at<N.nextAt then N.nextAt=at end
end
function HH.netStartPut()
local N=HH.net
local body='{"n":'..HH.jstr(N.nick)..',"s":'..HH.jstr(N.srv)..',"v":'..HH.jstr(VERSION)
..',"t":{".sv":"timestamp"}}'
os.remove(HH.NET_F.put)
local t=os.clock()
if N.putAt and t-N.putAt>3600 then N.allDone=false end
N.putAt=t
N.phase,N.t0,N.pollAt='put',t,t+0.5
local auth='?auth='..HH.urlenc(N.token)
local ok=HH.netRun({method='PUT',data=body,out=HH.NET_F.put,
url=HH.FB_URL..'/users/'..N.uid..'.json'..auth})
if ok and not N.allDone then
N.allDone=HH.netRun({method='PUT',data='true',out='NUL',
url=HH.FB_URL..'/all/'..N.uid..'.json'..auth})
end
if not ok then HH.netFail()end
end
function HH.netStartAuth()
local N=HH.net
os.remove(HH.NET_F.auth)
local t=os.clock()
N.phase,N.t0,N.pollAt='auth',t,t+0.5
local rt=N.rt
local ok
if type(rt)=='string'and#rt>10 then
N.usedRefresh=true
ok=HH.netRun({method='POST',headers={'Content-Type: application/x-www-form-urlencoded'},
data='grant_type=refresh_token&refresh_token='..HH.urlenc(rt),out=HH.NET_F.auth,
url='https://securetoken.googleapis.com/v1/token?key='..HH.urlenc(HH.FB_KEY)})
else
N.usedRefresh=false
ok=HH.netRun({method='POST',headers={'Content-Type: application/json'},
data='{"returnSecureToken":true}',out=HH.NET_F.auth,
url='https://identitytoolkit.googleapis.com/v1/accounts:signUp?key='..HH.urlenc(HH.FB_KEY)})
end
if not ok then HH.netFail()end
end
HH.NET_TTL_MS=86400000
HH.purge={phase=nil,t0=0,pollAt=0,nextAt=0,before=0}
function HH.purgeStart(srvNow)
local N,C=HH.net,HH.purge
local t=os.clock()
if C.phase or t<C.nextAt then return end
C.nextAt=t+600
C.before=srvNow-HH.NET_TTL_MS-60000
os.remove(HH.NET_F.old)
local url=HH.FB_URL..'/users.json?orderBy=%22t%22&startAt=0&endAt='..string.format('%.0f',C.before)
..'&limitToLast=50&auth='..HH.urlenc(N.token)
if HH.netRun({out=HH.NET_F.old,url=url})then C.phase,C.t0,C.pollAt='find',t,t+0.5 end
end
function HH.purgeTick()
local N,C=HH.net,HH.purge
local t=os.clock()
if not C.phase then return end
if t-C.t0>25 then C.phase=nil;return end
if t<C.pollAt then return end
C.pollAt=t+0.3
local file=C.phase=='find'and HH.NET_F.old or HH.NET_F.del
local d=HH.netParse(readFile(file))
if not d then return end
os.remove(file)
local phase=C.phase
C.phase=nil
if d.error then
C.nextAt=t+3600
print('[HirotoHelper] счётчик: очистка старых записей отклонена: '..HH.netErr(d)..' (проверьте правила базы)')
return
end
if phase~='find'or not N.token then return end
local L={}
for uid,v in pairs(d)do
local seen=type(v)=='table'and tonumber(v.t)
if seen and seen<C.before and uid~=N.uid and uid:match('^[%w_%-]+$')then
L[#L+1]='"users/'..uid..'":null,"all/'..uid..'":null'
end
end
if#L==0 then return end
os.remove(HH.NET_F.del)
if HH.netRun({method='PATCH',data='{'..table.concat(L,',')..'}',out=HH.NET_F.del,
url=HH.FB_URL..'/.json?auth='..HH.urlenc(N.token)})then
C.phase,C.t0,C.pollAt='del',t,t+0.5
end
end
HH.NET_WINDOW_MS=300000
function HH.netTick()
local N=HH.net
local t=os.clock()
HH.purgeTick()
if N.phase then
if t-N.t0>25 then HH.netFail(N.phase=='get');return end
if t<N.pollAt then return end
N.pollAt=t+0.3
if N.phase=='auth'then
local d=HH.netParse(readFile(HH.NET_F.auth))
if not d then return end
os.remove(HH.NET_F.auth)
local tok,uid,rt=d.idToken or d.id_token,d.localId or d.user_id,d.refreshToken or d.refresh_token
if tok and uid then
N.token,N.uid,N.tokenExp=tok,uid,os.clock()+3000
if rt and rt~=N.rt then N.rt=rt;HH.rtSave(rt)end
HH.netCfgClean()
HH.netStartPut()
else
N.err=HH.netErr(d)
print('[HirotoHelper] счётчик: ошибка входа: '..N.err..' (проверьте API-ключ и включён ли анонимный вход)')
local em=N.err:upper()
if N.usedRefresh and(em:find('TOKEN',1,true)or em:find('INVALID',1,true)or em:find('USER_NOT_FOUND',1,true))then
N.rt=nil;HH.rtSave(nil)
end
HH.netFail()
end
elseif N.phase=='put'then
local d=HH.netParse(readFile(HH.NET_F.put))
if not d then return end
if d.error then
N.err=HH.netErr(d)
print('[HirotoHelper] счётчик: база ответила ошибкой: '..N.err..' (проверьте правила базы)')
local el=N.err:lower()
if el:find('auth',1,true)or el:find('denied',1,true)then N.token=nil end
HH.netFail()
elseif tonumber(d.t)then
HH.netCfgClean()
N.srvNow=tonumber(d.t)
local from=string.format('%.0f',tonumber(d.t)-HH.NET_WINDOW_MS)
local tk=HH.urlenc(N.token)
os.remove(HH.NET_F.usr);os.remove(HH.NET_F.all)
local u=HH.FB_URL..'/users.json?orderBy=%22t%22&startAt='..from..'&limitToLast=300&auth='..tk
local a=HH.FB_URL..'/all.json?shallow=true&auth='..tk
local ok1=HH.netRun({out=HH.NET_F.usr,url=u})
local ok2=HH.netRun({out=HH.NET_F.all,url=a})
if ok1 and ok2 then N.phase='get'else HH.netFail(true)end
end
elseif N.phase=='get'then
local u=HH.netParse(readFile(HH.NET_F.usr))
local a=HH.netParse(readFile(HH.NET_F.all))
if u and a then
os.remove(HH.NET_F.put);os.remove(HH.NET_F.usr);os.remove(HH.NET_F.all)
if u.error or a.error then
N.err=HH.netErr(u.error and u or a)
print('[HirotoHelper] счётчик: база ответила ошибкой: '..N.err..' (проверьте правила и индекс)')
HH.netFail(true)
return
end
local set,online,total={},0,0
for _,v in pairs(u)do
if type(v)=='table'and v.n then
local key=tostring(v.n):lower()
if not set[key]then online=online+1;set[key]=true end
end
end
for _ in pairs(a)do total=total+1 end
set[N.nick:lower()]=true
N.users=set
N.online,N.total=math.max(online,1),math.max(total,1)
N.ok,N.okAt,N.fails,N.phase,N.err=true,os.clock(),0,nil,''
N.last=os.date('%H:%M:%S')
N.nextAt=os.clock()+60
HH.netCfgClean()
HH.purgeStart(N.srvNow)
end
end
return
end
if t<N.nextAt then return end
if not HH.netCurl()then
N.err='нет curl.exe'
print('[HirotoHelper] счётчик: не найден curl.exe (нужна Windows 10 или новее)')
N.nextAt=t+3600
return
end
if not sampIsLocalPlayerSpawned()then return end
local okId,id=sampGetPlayerIdByCharHandle(PLAYER_PED)
if not okId then return end
local nick=sampGetPlayerNickname(id)
if not nick or nick==''then return end
local okA,ip,port=pcall(sampGetCurrentServerAddress)
local srv=okA and(tostring(ip)..':'..tostring(port))or'unknown'
if not srv:match('^%d+%.%d+%.%d+%.%d+:%d+$')then srv='unknown'end
if#nick<3 or#nick>24 or not nick:match('^[%w_%.=@%(%)%$%[%]]+$')then
N.err='ник не подходит под правила базы'
N.nextAt=t+300
return
end
if nick:match('^%d+$')then
N.nextAt=t+15
return
end
N.nick,N.srv=nick,srv
if not N.token or t>(N.tokenExp or 0)then HH.netStartAuth()else HH.netStartPut()end
end
function HH.labActive()
if not HH.labOn[0]then return false end
local N=HH.net
if not N.ok or os.clock()-N.okAt>HH.NET_WINDOW_MS/1000 or next(N.users)==nil then return false end
return not isPauseMenuActive()
end
function HH.labRefresh()
local old={}
for _,e in ipairs(HH.lab.list)do old[e.ped]=e end
local list={}
for _,ped in ipairs(getAllChars())do
local ok,id=sampGetPlayerIdByCharHandle(ped)
if ok and ped~=PLAYER_PED then
local nick=sampGetPlayerNickname(id)
if nick and HH.net.users[nick:lower()]then
local e=old[ped]or{ped=ped,fade=0,vis=false,visAt=0,hid=0}
e.id=id
list[#list+1]=e
end
end
end
HH.lab.list=list
end
pcall(HH.ffi.cdef,'typedef struct { float x, y, z; } HH_V3;')
HH.labBoneV=HH.ffi.new('HH_V3')
HH.labBoneFn=(function()
local ok,fn=pcall(HH.ffi.cast,'void (__thiscall*)(void*, HH_V3*, int, bool)',0x5E4280)
return ok and fn or nil
end)()
function HH.labHead(ped)
local x,y,z=getCharCoordinates(ped)
local fn=HH.labBoneFn
if fn then
local v=HH.labBoneV
local ok=pcall(function()
local p=getCharPointer(ped)
if not p or p==0 then error('no ped')end
fn(HH.ffi.cast('void*',p),v,8,true)
end)
if ok and v.x==v.x and v.z==v.z then
local dx,dy,dz=v.x-x,v.y-y,v.z-z
if dx*dx+dy*dy+dz*dz<4 then return v.x,v.y,v.z+0.13 end
end
end
return x,y,z+0.85
end
HH.LAB={TOP=0.16,BOT=0.27,RAD=0.115,SIDES=6,RING=0.22,RSEG=32}
HH.labW={x={},y={},z={},sx={},sy={}}
HH.labR={x={},y={},z={},sx={},sy={},back={}}
HH.labFaces=(function()
local faces={}
for i=1,HH.LAB.SIDES do
local j=i%HH.LAB.SIDES+1
faces[#faces+1]={7,i,j,false,i}
faces[#faces+1]={8,j,i,true,i}
end
return faces
end)()
HH.labQ={V2(0,0),V2(0,0),V2(0,0),V2(0,0),V2(0,0),V2(0,0)}
HH.labOrder={}
function HH.labPack(r,g,b,a)
return b8(r)+b8(g)*256+b8(b)*65536+b8(a)*16777216
end
function HH.labLos(e,t,cx,cy,cz,hx,hy,hz)
if t-e.visAt<0.1 then return end
e.visAt=t
local function blocked(z)
local okL,hit=pcall(processLineOfSight,cx,cy,cz,hx,hy,z,
true,false,false,true,false,false,true,false)
return okL and hit
end
if blocked(hz-0.05)and blocked(hz-0.55)then
e.hid=(e.hid or 0)+1
if e.hid>=2 then e.vis=false end
else
e.hid=0
e.vis=true
end
end
function HH.labDraw()
local t=os.clock()
local L=HH.lab
local dt=math.min(0.1,t-(L.t or t))
L.t=t
if t-L.at>0.5 then L.at=t;HH.labRefresh()end
local list=L.list
if#list==0 then return end
if sampIsScoreboardOpen()then return end
local cfg=HH.LAB_CFG
local maxD=cfg.maxDist
local cx,cy,cz=getActiveCameraCoordinates()
local lx,ly,lz=getActiveCameraPointAt()
local fx,fy,fz=lx-cx,ly-cy,lz-cz
local fl=math.sqrt(fx*fx+fy*fy+fz*fz)
if fl<1e-6 then return end
fx,fy,fz=fx/fl,fy/fl,fz/fl
local sqrt,min=math.sqrt,math.min
local fade=min(1,dt*10)
local order,n=HH.labOrder,0
for _,e in ipairs(list)do
local target=0
if doesCharExist(e.ped)and not isCharDead(e.ped)then
local hx,hy,hz=HH.labHead(e.ped)
e.hx,e.hy,e.hz=hx,hy,hz
local dx,dy,dz=e.hx-cx,e.hy-cy,e.hz-cz
e.dist=sqrt(dx*dx+dy*dy+dz*dz)
if e.dist<=maxD and e.dist>1.2 and dx*fx+dy*fy+dz*fz>0.5 then
HH.labLos(e,t,cx,cy,cz,hx,hy,hz)
if e.vis then target=1 end
end
e.fade=e.fade+(target-e.fade)*fade
if e.fade>0.02 then n=n+1;order[n]=e end
else
e.fade=0
end
end
for i=n+1,#order do order[i]=nil end
if n==0 then return end
table.sort(order,function(a,b)return a.dist>b.dist end)
local dl=imgui.GetBackgroundDrawList()
for i=1,n do HH.labOne(dl,order[i],t,cx,cy,cz,fx,fy,fz,cfg)end
end
(function()
local function labMix(a,b,k)return a+(b-a)*k end
function HH.labOne(dl,e,t,cx,cy,cz,fx,fy,fz,cfg)
local G,W,R,Q=HH.LAB,HH.labW,HH.labR,HH.labQ
local sin,cos,min,max,sqrt=math.sin,math.cos,math.min,math.max,math.sqrt
local pack=HH.labPack
local hx,hy,hz=e.hx,e.hy,e.hz
local rx,ry=fy,-fx
local rl=sqrt(rx*rx+ry*ry)
if rl<1e-3 then rx,ry=1,0 else rx,ry=rx/rl,ry/rl end
local sx0,sy0=wplineWorldToScreen(hx,hy,hz)
local sx1,sy1=wplineWorldToScreen(hx+rx,hy+ry,hz)
if not(sx0 and sy0 and sx1 and sy1)then return end
local ppm=sqrt((sx1-sx0)^2+(sy1-sy0)^2)
if ppm<0.5 then return end
local sc=cfg.size/(G.TOP+G.BOT)
local hpx=(G.TOP+G.BOT)*sc*ppm
local minPx,maxPx=22*S,90*S
if hpx<minPx then sc=sc*minPx/hpx elseif hpx>maxPx then sc=sc*maxPx/hpx end
hpx=(G.TOP+G.BOT)*sc*ppm
local gap=cfg.height+(HH.LAB_LIFT and e.dist*0.035 or 0)
if gap*ppm<6*S then gap=6*S/ppm end
local ox,oy,oz=hx,hy,hz+gap+G.BOT*sc
local a=max(0,min(1,(cfg.maxDist-e.dist)/(cfg.maxDist*0.2)))*e.fade
if a<0.02 then return end
local ang=t*1.1+e.id*0.7
local step=2*math.pi/G.SIDES
for i=1,G.SIDES do
local aa=ang+(i-1)*step
W.x[i],W.y[i],W.z[i]=ox+cos(aa)*G.RAD*sc,oy+sin(aa)*G.RAD*sc,oz
end
W.x[7],W.y[7],W.z[7]=ox,oy,oz+G.TOP*sc
W.x[8],W.y[8],W.z[8]=ox,oy,oz-G.BOT*sc
for i=1,8 do
if(W.x[i]-cx)*fx+(W.y[i]-cy)*fy+(W.z[i]-cz)*fz<0.3 then return end
local px,py=wplineWorldToScreen(W.x[i],W.y[i],W.z[i])
if not(px and py)then return end
W.sx[i],W.sy[i]=px,py
end
local sw,sh=getScreenResolution()
local scx,scy=(W.sx[7]+W.sx[8])*0.5,(W.sy[7]+W.sy[8])*0.5
if scx<-hpx or scx>sw+hpx or scy<-hpx or scy>sh+hpx then return end
local A1,A2=T.accent,T.accent2
local midR,midG,midB=labMix(A1[1],A2[1],0.5),labMix(A1[2],A2[2],0.5),labMix(A1[3],A2[3],0.5)
local c=Q[1]
c.x,c.y=scx,scy
for g=3,1,-1 do
dl:AddCircleFilled(c,hpx*(0.30+g*0.16),pack(midR,midG,midB,0.07*a),28)
end
local ringOn=HH.LAB_RING
local rth=max(1,min(2.2*S,hpx*0.035))
if ringOn then
local ra=-t*0.7+e.id
local depthC=(ox-cx)*fx+(oy-cy)*fy+(oz-cz)*fz
for k=0,G.RSEG do
local th=ra+k*2*math.pi/G.RSEG
local px,py,pz=ox+cos(th)*G.RING*sc,oy+sin(th)*G.RING*sc,oz-0.02*sc+sin(th)*0.07*sc
local sx,sy=wplineWorldToScreen(px,py,pz)
if not(sx and sy)then ringOn=false;break end
R.sx[k],R.sy[k]=sx,sy
R.back[k]=(px-cx)*fx+(py-cy)*fy+(pz-cz)*fz>depthC
end
end
local function ring(back)
local p1,p2=Q[4],Q[5]
local col=pack(labMix(A2[1],1,0.25),labMix(A2[2],1,0.25),labMix(A2[3],1,0.25),(back and 0.35 or 0.75)*a)
for k=1,G.RSEG do
if R.back[k]==back and R.back[k-1]==back then
p1.x,p1.y,p2.x,p2.y=R.sx[k-1],R.sy[k-1],R.sx[k],R.sy[k]
dl:AddLine(p1,p2,col,rth)
end
end
end
if ringOn then ring(true)end
local Lx,Ly,Lz=-fx*0.6,-fy*0.6,-fz*0.6+0.8
local ll=sqrt(Lx*Lx+Ly*Ly+Lz*Lz);Lx,Ly,Lz=Lx/ll,Ly/ll,Lz/ll
local Hx,Hy,Hz=Lx-fx,Ly-fy,Lz-fz
local hl=sqrt(Hx*Hx+Hy*Hy+Hz*Hz);Hx,Hy,Hz=Hx/hl,Hy/hl,Hz/hl
local edgeCol=pack(labMix(midR,1,0.7),labMix(midG,1,0.7),labMix(midB,1,0.7),0.40*a)
local q1,q2,q3=Q[1],Q[2],Q[3]
local vis=HH.labVis or{}
HH.labVis=vis
for fi,f in ipairs(HH.labFaces)do
local ia,ib,ic=f[1],f[2],f[3]
local ux,uy,uz=W.x[ib]-W.x[ia],W.y[ib]-W.y[ia],W.z[ib]-W.z[ia]
local vx,vy,vz=W.x[ic]-W.x[ia],W.y[ic]-W.y[ia],W.z[ic]-W.z[ia]
local nx,ny,nz=uy*vz-uz*vy,uz*vx-ux*vz,ux*vy-uy*vx
local gx=(W.x[ia]+W.x[ib]+W.x[ic])/3
local gy=(W.y[ia]+W.y[ib]+W.y[ic])/3
local gz=(W.z[ia]+W.z[ib]+W.z[ic])/3
if nx*(gx-ox)+ny*(gy-oy)+nz*(gz-oz)<0 then nx,ny,nz=-nx,-ny,-nz end
local visible=nx*(gx-cx)+ny*(gy-cy)+nz*(gz-cz)<0
vis[fi]=visible
if visible then
local nl=sqrt(nx*nx+ny*ny+nz*nz)
nx,ny,nz=nx/nl,ny/nl,nz/nl
local diff=max(0,nx*Lx+ny*Ly+nz*Lz)
local spec=max(0,nx*Hx+ny*Hy+nz*Hz)^24
local k0=f[4]and(0.78-(f[5]%2)*0.12)or(0.18+(f[5]%2)*0.12)
local br,bg,bb=labMix(A1[1],A2[1],k0),labMix(A1[2],A2[2],k0),labMix(A1[3],A2[3],k0)
local lk=0.35+0.65*diff
local r=labMix(br*0.40,labMix(br,1,0.35),lk)
local g=labMix(bg*0.40,labMix(bg,1,0.35),lk)
local b=labMix(bb*0.40,labMix(bb,1,0.35),lk)
r,g,b=labMix(r,1,spec*0.8),labMix(g,1,spec*0.8),labMix(b,1,spec*0.8)
local ax,ay,bx,by,ccx,ccy=W.sx[ia],W.sy[ia],W.sx[ib],W.sy[ib],W.sx[ic],W.sy[ic]
if(bx-ax)*(ccy-ay)-(by-ay)*(ccx-ax)<0 then bx,by,ccx,ccy=ccx,ccy,bx,by end
q1.x,q1.y,q2.x,q2.y,q3.x,q3.y=ax,ay,bx,by,ccx,ccy
dl:AddTriangleFilled(q1,q2,q3,pack(r,g,b,0.95*a))
end
end
for fi,f in ipairs(HH.labFaces)do
if vis[fi]then
for s=1,3 do
local i1,i2=f[s],f[s%3+1]
q1.x,q1.y,q2.x,q2.y=W.sx[i1],W.sy[i1],W.sx[i2],W.sy[i2]
dl:AddLine(q1,q2,edgeCol,max(1,0.9*S))
end
end
end
if ringOn then
ring(false)
local k=math.floor(((t*0.35+e.id*0.13)%1)*G.RSEG)
local sp=Q[6]
sp.x,sp.y=R.sx[k],R.sy[k]
if not R.back[k]then
dl:AddCircleFilled(sp,rth*1.8,pack(1,1,1,0.9*a),12)
end
end
local tw=0.6+0.4*sin(t*3.1+e.id*1.3)
local gr=max(3*S,min(9*S,hpx*0.16))*tw
local gx,gy=W.sx[7],W.sy[7]
local gc=pack(1,1,1,0.85*a*tw)
local v0,v1,v2,v3=Q[1],Q[2],Q[3],Q[4]
v0.x,v0.y,v1.x,v1.y=gx,gy-gr,gx+gr*0.22,gy
v2.x,v2.y,v3.x,v3.y=gx,gy+gr,gx-gr*0.22,gy
dl:AddQuadFilled(v0,v1,v2,v3,gc)
v0.x,v0.y,v1.x,v1.y=gx-gr,gy,gx,gy-gr*0.22
v2.x,v2.y,v3.x,v3.y=gx+gr,gy,gx,gy+gr*0.22
dl:AddQuadFilled(v0,v1,v2,v3,gc)
end
end)()
HH.overlay(
function()return HH.labActive()end,
function()
if not T.accent or not T.accent2 then return end
HH.safe(HH.labDraw)
end
)
HH.SK={}
function HH.SK.setup()
local SK,ffi,memory=HH.SK,HH.ffi,HH.memory
local C=SK.cfg
local floor,abs,max,min,sqrt,cos,sin=math.floor,math.abs,math.max,math.min,math.sqrt,math.cos,math.sin
local band=bit.band
pcall(ffi.cdef,'int __stdcall ReadProcessMemory(void*, const void*, void*, unsigned long, unsigned long*);')
local MODELS,EXT_OFFSET=0xA9B0C8,0xB4E9E0
local me,one=ffi.cast('void*',-1),ffi.new('uint32_t[1]')
local function ptr(v)return v>=0x10000 and v<0xFFFF0000 end
local function peek(addr,buf,n)
return ptr(addr)and ffi.C.ReadProcessMemory(me,ffi.cast('const void*',addr),buf,n,nil)~=0
end
local function u32at(addr)return peek(addr,one,4)and tonumber(one[0])or 0 end
local calls
local function game()
if calls then return calls end
calls={
hier=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x734A40),
hier2=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x734B10),
skin=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x7C7550),
bones=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x7C77E0),
weights=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x7C77F0),
indices=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x7C7800),
matrices=ffi.cast('uint32_t(__cdecl*)(uint32_t)',0x7C7810),
}
return calls
end
local T_REF,refs=ffi.typeof('unsigned long(__stdcall*)(uint32_t)'),{}
local function ref(tex,method)
local addr=u32at(u32at(tex)+method*4)
if not ptr(addr)then return false end
refs[addr]=refs[addr]or ffi.cast(T_REF,addr)
refs[addr](tex)
return true
end
local NAMES=[[0 Сиджей|1 Правда|2 Маккер|3 Андре|4 Биг Бэр худой|5 Биг Бэр толстый|6 Эммет|7 Таксист|8 Уборщик|10 Старушка|11 Крупье|12 Богатая дама|13 Уличная девушка|15 Мистер Уиттакер|16 Рабочий аэропорта|17 Бизнесмен|18 Пляжник|19 Диджей|20 Богатый парень|23 BMX|24 Охранник Мэдд Догга|25 Охранник Мэдд Догга|26 Турист с рюкзаком|27 Строитель|28 Наркодилер|29 Наркодилер|30 Наркодилер|31 Сельская жительница|32 Сельский житель|33 Сельский житель|34 Сельский житель|35 Садовник|36 Гольфист|37 Гольфист|42 Джетро|45 Пляжник|49 Змееголов|50 Механик|51 Велосипедист|52 Велосипедист|57 Азиат|58 Азиат|61 Пилот|62 Полковник Фурбергер|63 Проститутка|64 Проститутка|65 Кендл|66 Бильярдист|67 Бильярдист|68 Священник|70 Учёный|71 Охранник|72 Хиппи|73 Хиппи|75 Проститутка|76 Стюардесса|77 Бездомная|78 Бездомный|79 Бездомный|80 Боксёр|81 Боксёр|82 Чёрный Элвис|83 Белый Элвис|84 Синий Элвис|85 Проститутка|86 Райдер в маске|87 Стриптизёрша|90 Бегунья|91 Богатая дама|92 Роллерша|96 Бегун|97 Спасатель|99 Роллер|100 Байкер|102 Баллас|103 Баллас|104 Баллас|105 Грув|106 Грув|107 Грув|108 Вагос|109 Вагос|110 Вагос|111 Русская мафия|112 Русская мафия|113 Босс русской мафии|114 Ацтек|115 Ацтек|116 Ацтек|117 Триада|118 Триада|119 Джонни Синдакко|120 Триада|121 Вьетнамская банда|122 Вьетнамская банда|123 Вьетнамская банда|124 Мафия|125 Мафия|126 Мафия|127 Мафия|128 Фермер|134 Бездомный|135 Бездомный|136 Бездомный|137 Бездомный|138 Пляжница|139 Пляжница|140 Пляжница|141 Бизнес-леди|142 Таксист|143 Варщик|144 Варщик|145 Варщица|146 Варщик|147 Бизнесмен|148 Бизнес-леди|149 Биг Смоук в броне|150 Бизнес-леди|152 Проститутка|153 Прораб|154 Пляжник|155 Работник пиццерии|156 Парикмахер|157 Деревенская|158 Фермер|159 Деревенский|160 Деревенский|161 Фермер|162 Деревенский|163 Вышибала|164 Вышибала|165 Люди в чёрном|166 Люди в чёрном|167 Работник Cluckin Bell|168 Продавец хот-догов|171 Дилер блэкджека|172 Крупье|173 Рифа|174 Рифа|175 Рифа|176 Парикмахер|177 Парикмахер|178 Проститутка|179 Продавец оружия|180 Татуировщик|181 Панк|182 Таксист|187 Бизнесмен|189 Парковщик|190 Барбара|191 Хелена|192 Мишель|193 Кэти|194 Милли|195 Дениз|196 Сельская жительница|197 Сельская жительница|198 Сельская жительница|199 Сельская жительница|200 Деревенский|201 Сельская жительница|202 Деревенский|203 Каратист|204 Каратист|205 Кассир Burger Shot|206 Таксист|207 Проститутка|208 Сюзи|209 Продавец лапши|210 Инструктор лодочной школы|211 Продавщица одежды|212 Бездомный|213 Странный старик|214 Официантка|217 Продавец одежды|219 Богатая дама|220 Таксист|227 Бизнесмен азиат|228 Бизнесмен азиат|230 Бездомный|237 Проститутка|238 Проститутка|239 Бездомный|240 Прокурор|243 Проститутка|244 Стриптизёрша|245 Проститутка|246 Стриптизёрша|247 Байкер|248 Байкер|249 Сутенёр|251 Спасательница|252 Голый парковщик|253 Водитель автобуса|254 Байкер дилер|255 Шофёр лимузина|256 Стриптизёрша|257 Стриптизёрша|258 Хеклер|259 Хеклер|260 Строитель|261 Таксист|262 Таксист|264 Клоун|265 Офицер Тенпенни|266 Офицер Пуласки|267 Офицер Эрнандес|268 Дуэйн|269 Биг Смоук|270 Свит|271 Райдер|272 Босс мафии|273 Ти-Боун|274 Медик|275 Медик|276 Медик|277 Пожарный|278 Пожарный|279 Пожарный|280 Полиция LS|281 Полиция SF|282 Полиция LV|283 Шериф|284 Полиция мотоциклист|285 Спецназ SWAT|286 ФБР|287 Армия|288 Шериф пустыни|289 Зеро|290 Кен Розенберг|291 Кент Пол|292 Сезар|293 Оу Джи Лок|294 Вузи|295 Торено|296 Джиззи|297 Мэдд Догг|298 Каталина|299 Клод|300 Полиция LS|301 Полиция SF|302 Полиция LV|303 Полиция LS без формы|304 Полиция SF без формы|305 Полиция LV без формы|306 Полиция LS девушка|307 Полиция SF девушка|308 Медик девушка|309 Полиция LV девушка|310 Шериф|311 Шериф пустыни]]
local TYPES={[4]='мужчина',[5]='женщина',[6]='полиция',[17]='дилер',[18]='медик',[19]='пожарный',
[20]='преступник',[21]='бездомный',[22]='проститутка'}
for i=7,16 do TYPES[i]='банда'end
local GIRLS={[306]=true,[307]=true,[308]=true,[309]=true}
local function lower(s)
s=s:gsub('[A-Z]',function(c)return string.char(c:byte()+32)end):gsub('\208([\144-\175])',function(c)
local b=c:byte()
return b<160 and'\208'..string.char(b+32)or'\209'..string.char(b-32)
end)
return(s:gsub('\208\129','\209\145'):gsub('\209\145','\208\181'))
end
local OWN=[[Альберт|Амиран|Bathory|Brulyov|Егор Крид|Delorenzy|Edward Bil|Элджей|Eva Elfie|Feduk|Kovalevkiy|Литвин|Maras Shakur|MORGENSHTERN|Хабиб Нурмагомедов|Oxxxymiron|DANTE|ravyazan|ROMERO|Sam Mason|Диана Шурыгина|Farmer|Баста|Ольга Бузова|Дзюба|Иван Ургант|Хованский|Лукашенко|Мэдисон|Нойс МС|Паша Техник|Ресторатор|Ричи|Саша Грей|Юрий Дудь|Снеговик-смерть|Эльф|Farmer Новый Год|Дед мороз|Йода|Леший|Дед Мороз 2|Олень|Пингвин|Снегурочка|Футба|Эльф 2|Джентельмен|Джентельмен|Джентельмен|Джентельмен|Джентельмен|Джентельмен|Майнкрафт|Майнкрафт|Майнкрафт|Майнкрафт|Майнкрафт|Майнкрафт|Майнкрафт|Майнкрафт|Майнкрафт|Майнкрафт|Навальный|Путин|Железный человек|Человек-Паук|Веном|Капитан Америка|Бэтмен|Анонимус|Кролик 1|Кролик 2|Кролик 3|Кролик 4|Кролик 5|Кролик Farmer|Аль Пачино|Брэд Питт|Леонардо Ди Каприо|Вин Дизель|Киану Ривз|Илон Маск|Роберт Дауни-младший|Арнольд Шварценеггер|Джейсон Стейтем|Квентин Тарантино|Сильвестр Сталлоне|Томас Шелби|Том Харди|Майк Тайсон|Канье Уэст|Конор Макгрегор|Джон Траволта|Джордж Клуни|Марк Цукерберг|Дуэйн Джонсон|Николас Кейдж|Уилл Смит|Аарон Пол|Брэдли Купер|Уиллем Дефо|Крис Эванс|Райан Гослинг|Чарли Ханнэм|Праздничный костюм №1|Праздничный костюм №2|Праздничный костюм №3|Праздничный костюм №4|Праздничный костюм №5|Праздничный костюм №6|Праздничный костюм №7|Праздничный костюм №8|Праздничный костюм №9|Праздничный костюм №10|Джэки Чан|Мэттью Макконахи|Мэтт Деймон|Морган Фримен|Ченнинг Татум|Пол Уокер (Офицер года)|Элайджа Вуд|Halloween #1|Halloween #2|Halloween #3|Halloween #4|Halloween #5|Halloween #6|Halloween #7|Хасбулла|Человек-Тыква|Маскхалат(Ж)|Маскхалат(М)|PUBG (Кролик)|PUBG (Camo multicolored)|PUBG (Кимано)|PUBG (Camo yellow)|PUBG (Doom slayer)|PUBG (Huntsman)|PUBG (Ninja)|PUBG (Captain)|Новогодний бомж #1|Новогодний бомж #2|Новогодний бомж #3|Новогодний бомж #4|Новогодний бомж #5|Помощник Санты|Гринч|Маленький Билл|Санта|Новогодние ролики #1|Новогодние ролики #2|Новогодние ролики #3|Новогодние ролики #4|Король Автобазара #1|Король Автобазара #2|Король Кладов|Король Фермы ресурсов|Король Рынка|Король Шахты|Джакс|Лю Кенг|Нуб Сайбот|Соня Блейд|Шанг Цунг|Рейден|Скорпион|Саб Зиро|Мужчина|Мужчина|Мужчина|Мужчина|Мужчина|Парень|Парень|Парень|Мужчина|Парень KeyPOP|Мужчина|Мужчина|Мужчина|Старик|Женщина|Женщина|Женщина|Женщина|Женщина|Женщина|Ловец авто|Ловец домов|Бездомный #1|Бездомный #2|Бездомный #3|Коби Брайант|Цыпленок|Кристиано|Месси|Овечкин|Усик|Зеленский|Normal Ped|Normal Ped|Normal Ped|Normal Ped|Normal Ped|Normal Ped|Oriental Ped|Oriental Ped|Oriental Ped|Oriental Ped|Oriental Ped|Oriental Ped|Drug Dealer|Drug Dealer|Drug Dealer|Drug Dealer|Drug Dealer|Drug Dealer|Homeless|Homeless|Homeless|Homeless|Homeless|Homeless|Hillbilly|Hillbilly|Hillbilly|Hillbilly|Hillbilly|Hillbilly|VC - Таксист 1|VC - Таксист 2|VC - Pierre La Ponce|VC - Alex Shrub|VC - Avery Carrington|VC - Street Girl|VC - Cougar|VC - Biker|VC - Hotdog/Chilli Dog Vendor|VC - Stephen Scott|VC - Diaz|VC - Beach Visitor|VC - Lance Vance|VC - Candy Suxxx|VC - Dick|VC - Jezz Torrent|VC - Ken Rosenberg|VC - Mercedes Cortez|VC - Psycho Killer|VC - Tommy Vercetti|VC - Worker|VC - Construction Worker|VC - Construction Worker|VC - Stripper|VC - Normal Ped|VC - Normal Ped|VC - Beach Visitor|Билли Херрингтон|Бездомный|Бездомный|Гражданский|Деревенщина|Classic Normal Ped|Classic Homeless|Classic Homeless|Classic Hillbilly|Classic Hillbilly|Гражданский|Ночная бабочка|Bagwell|Илья Васильев|Ирина|Hasdasok|Franzesco|Conor|Косовский|Truth Tidex|Sindacco Tidex|The Mafia Tidex|Эльфийка|Zombie Dwayn|Zombie Valet|Zombie Ped|Зомби Хасбулла|Зомби Томас Шелби|Кукла Билли|The Pig|The Pig 2|Оборотень|Орк|Zombie Sindacco|Zombie Jethro|Zombie Wu Zi Mu|Zombie Clown|Суккуб|Zombie Ped|Палпатин|Призрак|Бигфут|Твисти|Фредди|Джейсон Вурхиз|Мумия|Zombie Girl|Zombie Man 1|Zombie Man 2|Zombie Man 3|Zombie Man 4|Gimpy Diffuse|Кожаное лицо|Пещерный червь|Свиное рыло|Человек-Ящерица|Человек-Ящерица|Тревор|Тёмный эльф|Леший|Светлый эльф|Курица|Снеговик|Снеговик|Снеговик|Люси|Ребекка|Дэвид Мартинез|Дора (Офицер года)|Мейби Бейби|Ведьма|Уэенсдей Аддамс [1991]|Харли Квин|Крик|Алиса Лидделл|Геральт|Цири|Джинкс|Уэенсдей Аддамс [2022]|Админ-1 [Ж]|Админ-2 [Ж]|Админ-1 [М]|Админ-2 [М]|Админ-3 [М]|Админ-4 [М]|Админ-5 [М]|Админ-6 [М]|Охрана-1|Охрана-2|Охрана-3|Охрана-4|Вилли Вонка|Снегурочка|Северус Снегг|Рон Уизли|Люцифер|Гермиона Грейнджер|Гарри Поттер|Хагрид|Драко Малфой|Арагорн|Патрик Бэйтман|Гэндальф|Дмитрий Гордон|Генсель|Джонни|Купидон|Леголас|Синий Робот|Красный Робот|Белый Робот|Иосиф Сталин|Дерек|Тайлер Дёрден|Саша Белый|Данила Багров|Егор Летов|Сергей Мавроди|Скала|Виктор Цой|Mihanika69|Оби-Ван Кеноби|Дарт Вейдер|Умпа-лумп|Йеннифэр|Левая|Правая|Гробовщик|Крис Джерико|Triple H|Халк Хоган|Шон Майклз|Шалтай-Болтай|Джон Сина|Кот в сапогах|Доктор Браун|Хикки|Belleniko|Рома Дит|Слава Дворецков|Эрнесто Шоу|Горшок|Норо|Quincy Ney|Kevin Seagers|Артём Усатенко|Артур Морган|Big Baby Tape|Нико Беллик|Браток|Конор|Дейенерис|Билли Айлиш|Рик Граймс|Джоэл|Кратос|Леви|Алекс Мерсер|Mia|Рэйзор|Джонни Сильверхенд|Джон Сноу|Трисс Меригольд|Витя АК|Бандит|Майор Дегтярёв|Череп (Долговец)|Карл Гейзенберг|Стрелок (Меченый)|Наташа (НА-Т256)|Пенёк|Сидорович|Вова (ВОВ-А6)|Странник|Уолтер Уайт|Хранитель|Advance Girl|Diamond Girl|Advance Man|Diamond Man|Элли|Собака Катсу|Джо Байден|Бамблби|Демогоргон|Оптимус Прайм|Пророк Санбой|Шэгги|Шуфутинский|Велма|Большой Зомби|Скуби-Ду|Скуби-Ду Хэллоуин|Оборотень|SWAT (Ж)|Homeless|Homeless|Homeless|Homeless|Homeless|Homeless|Бет Смит|Большой Огр|Гном|Гоблин 1|Гоблин 2|Гоблин 3|Гринч|LMIKE|Морти|Рождественский олень|Осёл|Рик|Maras Rofls|Йети|Фиона (Огр)|Фиона|Шрек (Огр)|Шрек|Серый Волк|Адидас|Лорд Фаркуад|Секс-робот|Джизли|Марат|Пальто|Птичь|Саммер|Аура|Аза|Крэкшот|Карась|Годжо Сатору|Мидас|Сотрудник налоговой 1|Сотрудник налоговой 2|Ниндзя|Пили|Каменный голем|Дикая Кошка|Ирина|Тоф Бейфонг|Аанг|Зуко|[PUBG] Женщина 1|[PUBG] Мужчина 1|Пурпурный Кибернетик|Розовая Загадка|Аска Лэнгли|Аянами Рей|Mellstroy|Anti-Cuddle Sarah|Аркейн Ви|Castor|CRZ-8|Doggo|Fallen Love Ranger|Кролик 1|Кролик 2|Кролик 3|Чужой|Маршмеллоу|Малфой|Гига Кот|Саша Белый|Пчела|Фил|Космос|Давидыч|Академик|Мистер Бист|Влад A4|Гуль|Люси|Хоумлендер|Гослинг Шейх|Девушка в хиджабе|Бокстонский бомж|Калифорниский бомж|Манекен|Гена Букин|Фенни Лирст|Франклин Клинтон|Гоуст|Ися|Катсу|Sam Mason Военный|Майкл Де Санта|Коннор Военный|Обезьяна Филл|Томми Версетти|Павел Дуров|Хиток|Судья|Коннор|Сыендук|Большой бомж 1|Большой бомж 2|Большой бомж 3|Арабский Шейх|Антоха|Аквамен|Битлджус|Спецназовец|Джек Воробей скелет|Денджи|Дэдпул|Дворецкий|Фостер|Бомж охотник|Сиджей охотник|Пончик охотник|Стэндз охотник|Хайд|Датишного (Еврея)|Колян|Михаил Круг|Культист|Лего-человечек|Леший|Джек Воробей|Шериф|Слендермен|Вован|Росомаха|Энит|Лариса|Макима|Уэнсдэй в форме|Пауэр|Дерил Диксон|Шито|Санта Клаус|Крыто|Корыто|Джек рождественский|Джек|Салли|Мумми|Бугимен|Анти-маг|Войд|Фантом Лансер|Пудж|Ринг мастер|Инвокер|Леорик|Анти-маг Вэй|Ланая|Марси|Рилай|Тракса аркана|Джокер|Супермен|Бегемот|Убитый ребенок|Мэр|Харли Квин|Хикки Истока|Рабочий|Рабочая|Фермер Истока|Наряд Хикки 1|Наряд Хикки 2|Наряд Хикки 3|Наряд Хикки 4|Наряд Хикки 5|Бабка цветочек|Бабка матрена|Бульвар Депо|Дива|Парадийный Трамп|Фейс|Грибы 1|Грибы 2|Бледный из Пошлой Молли|Нагиев|Николай Василенко|Девочка зайка|Славик|Фараон|Марси|Новый Ник|Зайка Джуди|Школьница|Школьник|Ларин|Армейский пончик|Призрачный гонщик|Квадратный футболист|Квадратный фермер|Квадратный житель|Квадратная курица|Квадратная курица большая|Джек Роллер|Оксана Чемпионка|ЛП Кошкоробо-девочка|ЛП Девушка кибер|ЛП парень в бомбере|ЛП девушка в панаме|ЛП Панк|Байкер в прошлом|ЛП Хот-догер|ЛП кошкодевочка|ЛП парень в маске|ЛП парень в панаме|ЛП Робо-кошка|ЛП Робо-питомец|Военный бомж 1|Военный бомж 2|Анимешная-эмо девочка|Толстый зловещий зомби|Худой зловещий зомби|Дейви Джонс|Пиратка с красной банданой|Пират в красном плаще|Пират с крюком|Пиратка в черном платье|Пиратка в сапогах|Демонический босс|Айс Куб|THE NOTORIOUS B.I.G|Тупак|Лок Дог|Асап Роки|Дон Корлеоне|XXXTentacion|Мачете|Снуп Дог|Альтушка|Карлик грув|Карлик вагос|Голем|Уоткин|Йоланди|Скуф|Сахур|Шпиониро Голубино|Умный человек в очках|Грогу (Малыш Йода)|Космодесантник|Кот из Stray|Космо Farmer|Грут|Думгай|Космонавт Pray|Звёздный офицер Хикка|Бомж Космонавт 1|Бомж Космонавт 2|Человек-муравей|Человек-муравей уменьшенная версия|Mary|Пришелец босс|Мелкий пришелец|Райден|Суидни Суини|Космо Farmer уменьш|Кровавый Ангел|Бомж Космонавт 3|Космическая хикка|Человек-муравей увеличенная версия|Мальчик на лодке|Трон|Оборотень|Арагорн|Гатс|Гимли|Галадреель|Фродо|Гендальф|Голум|Секретарша|Видеоблогер|Оборотень-человек|Охотник на вампиров|Play Boi Carti|Зомби 1(без головы)|Зомби 2(без головы)|Зомби 3(без головы)|Скелет с тыквенной головой|Монтгомери|Скелет|Доктор Франкенштейн|Влад Дракула|Франкенштейн|Ван Хельсинг|Воинственная нежить|Петух Ван Хельсинга|Сабрина|Безумный Дракула [Истинная форма]|Призрак|Воинственная нежить|Франкенштейн|Зомби 1|Зомби 2|Зомби 3|T-60 Power Armor Base|T-60 Black Ops|T-60 Red Rocket|Глент|Фрирен|Молодой лесоруб|Григорий|Новогодний Филип|Верка Сердючка|БоДжек Редкость 6|Викинг|Чубрик|Дед Мороз|Эльф|Алекс из Сампа|Арнольд из Сампа|Наследник Дома|Заблокированный Роблокс|Алекс из Сампа Police|Арнольд из Сампа Police|Каноне|Старк|БоДжек Редкость 5|БоДжек Редкость 4|БоДжек Редкость 3|БоДжек Редкость 2|БоДжек Редкость 1|Пятерка|Пол Уокер (На дежурстве)|Хэнк Арбалет|Хэнк Арбалет (большой)|Дора (На дежурстве)|Новая Джуди|Полли из Бирмингема|Шелби личной Персоной|BIG HUSLER|Shadow Moon|Маска|Неподражаемый Клерк|Иллюминат Кардинал|Иллюминат Архитектор|CEO|Вайфу|Goose Man Black|Goose Man White|Goose Girl Pink|Goose Girl Black|Зек 1 (мужской)|Зек 2 (мужской)|Зек 3 (мужской)|Зек 1 (женский)|Чед|Стейси|Спортик|Punk Boy|Punk Girl|Мёртвый Шериф|Гоблин|Cash|Stalker Green|Зомби Банкир|Табакошка|Shawn Blue|Snowman|Snowgirl]]
local KNOWN='312 313 314 315 316 317 318 319 329 332 340 382 383 398 399 795 796 797 798 799 907 908 1206 1326 1573 1699 2883 2884 3136 3137 3138 3139 3140 3141 3142 3143 3144 3145 3146 3147 3148 3149 3150 3151 3152 3153 3154 3159 3160 3161 3162 3163 3164 3165 3166 3176 3177 3179 3180 3181 3182 3183 3184 3185 3186 3188 3189 3190 3191 3192 3225 3226 3227 3228 3229 3230 3231'
local FIXED={[17484]=357,[18131]=358,[18132]=358+1,[18133]=358+2,[18134]=358+3,[18135]=358+4,[18136]=358+5}
do
local n=0
for id in KNOWN:gmatch('%d+')do n=n+1;FIXED[tonumber(id)]=n end
end
local LAT={}
do
local r={'а','a','б','b','в','v','г','g','д','d','е','e','ё','e','ж','j','з','z','и','i','й','i','к','k','л','l','м','m',
'н','n','о','o','п','p','р','r','с','s','т','t','у','u','ф','f','х','h','ц','ts','ч','ch','ш','sh','щ','sh','ъ','',
'ы','i','ь','','э','e','ю','iu','я','ia'}
for i=1,#r,2 do LAT[r[i]]=r[i+1]end
end
local SAME={'dj','j','zh','j','kh','h','tsh','c','tch','c','ch','C','sch','S','sh','S','ck','k','ph','f','th','t','x','ks','w','v','y','i','q','k','c','k','z','s'}
local function sound(s)
s=lower(s):gsub('[\208\209][\128-\191]',LAT):gsub('[^a-z0-9]','')
for i=1,#SAME,2 do s=s:gsub(SAME[i],SAME[i+1])end
s=s:gsub('(.)%1+','%1')
return s,s:sub(1,1)..s:sub(2):gsub('[aeiou]','')
end
local function pretty(s)
s=s:gsub('[_%-]+',' '):gsub('(%a)(%d)','%1 %2')
return(s:gsub('(%a)(%a*)',function(a,b)return a:upper()..b end))
end
local function modelFiles()
local out,dir,files={},getGameDirectory and getGameDirectory()or'.',{}
local function add(p)files[#files+1]=p end
for _,d in ipairs({'\\SAMP\\','\\data\\','\\models\\','\\arizona\\'})do
pcall(function()
local h,name=findFirstFile(dir..d..'*.ide')
while h and name do
add(dir..d..name)
name=findNextFile(h)
end
if h then findClose(h)end
end)
end
if#files==0 then add(dir..'\\SAMP\\SAMP.ide');add(dir..'\\SAMP\\peds_2.ide');add(dir..'\\data\\peds.ide')end
for _,p in ipairs(files)do
local f=io.open(p,'rb')
local s=f and f:read('*a')
if f then f:close()end
if s then
local peds=false
for line in s:gmatch('[^\r\n]+')do
local word=line:match('^%s*(%a+)%s*$')
if word then peds=word:lower()=='peds'
elseif peds then
local id,name=line:match('^%s*(%d+)%s*,%s*([%w_%-]+)')
if id then out[tonumber(id)]=name end
end
end
end
coroutine.yield()
end
return out
end
local function nameOwn(own)
local file=modelFiles()
local ru={}
for s in OWN:gmatch('[^|]+')do
local full,bones=sound(s)
local w={}
for t in s:gsub('%b[]',''):gsub('%b()',''):gmatch('[^%s%-#№]+')do
local _,b=sound(t)
if#b>=4 then w[#w+1]=b end
end
ru[#ru+1]={name=s,full=full,bones=bones,words=w,num=s:match('%d+')}
end
local pairs_={}
for i,it in ipairs(own)do
it.file=file[it.id]
local fix=FIXED[it.id]
if fix then pairs_[#pairs_+1]={i,fix,1000}
elseif it.file then
local full,bones=sound(it.file)
for k,r in ipairs(ru)do
local v=0
if#full>=3 and full==r.full then v=#full*2+6
elseif#bones>=4 and bones==r.bones then v=#bones*2+2
elseif#r.bones>=4 and bones:find(r.bones,1,true)then v=#r.bones
elseif#bones>=4 and r.bones:find(bones,1,true)then v=#bones
else for _,t in ipairs(r.words)do if bones:find(t,1,true)then v=max(v,#t)end end end
local d=it.file:match('%d+')
if v>0 and d and r.num and tonumber(d)~=tonumber(r.num)then v=0 end
if v>0 then pairs_[#pairs_+1]={i,k,v}end
end
end
if i%8==0 then coroutine.yield()end
end
local last
for q,p in ipairs(pairs_)do
p.sum=p[3]
for z=1,q-1 do
local o=pairs_[z]
if o[1]<p[1]and o[2]<p[2]then
local gap=abs(p[1]-o[1]-p[2]+o[2])
local s=o.sum+p[3]+(gap==0 and 3 or-1-min(8,gap/8))
if s>p.sum then p.sum,p.prev=s,o end
end
end
if not last or p.sum>last.sum then last=p end
if q%64==0 then coroutine.yield()end
end
local n,used,next_=0,{},nil
local function give(i,k,how)
own[i].ru,own[i].how=ru[k].name,how
used[k]=true;n=n+1
end
while last do
give(last[1],last[2],last[3]>=1000 and'номер'or'имя')
if next_ and next_[1]-last[1]==next_[2]-last[2]then
for q=1,next_[1]-last[1]-1 do give(last[1]+q,last[2]+q,'порядок')end
end
next_,last=last,last.prev
end
for i,it in ipairs(own)do
if it.file and not it.ru then
local full,bones=sound(it.file)
for k,r in ipairs(ru)do if not used[k]and(#full>=4 and full==r.full or#bones>=5 and bones==r.bones)then give(i,k,'имя');break end end
end
end
end
SK.list,SK.byId={},{}
local array
local function findArray()
local code=ffi.new('uint8_t[96]')
for _,f in ipairs({0x4C59F0,0x4C59B0,0x4C5940})do
if peek(f,code,96)then
for i=0,88 do
if code[i]==0x8B and band(code[i+1],0xC7)==0x04 and band(code[i+2],0xC7)==0x85 then
local a=code[i+3]+code[i+4]*256+code[i+5]*65536+code[i+6]*16777216
if ptr(a)and ptr(u32at(u32at(a+7*4)))then return a end
end
end
end
end
return MODELS
end
local function info(id)
array=array or findArray()
return u32at(array+id*4)
end
local function scan()
local ped=u32at(info(7))
if not ptr(ped)then return end
local names={}
for id,name in NAMES:gmatch('(%d+) ([^|]+)')do names[tonumber(id)]=name end
local N=1024
local block,mi,seen=ffi.new('uint32_t[?]',N),ffi.new('uint32_t[17]'),{}
local found={}
for from=0,64512,N do
if not peek(array+from*4,block,N*4)then
if from>=20480 then break end
for i=0,N-1 do block[i]=u32at(array+(from+i)*4)end
end
for i=0,N-1 do
local p,id=tonumber(block[i]),from+i
if ptr(p)and not seen[p]and id~=74 and u32at(p)==ped and peek(p,mi,68)and(id==0 or not isModelInCdimage or isModelInCdimage(id))then
seen[p]=true
local t=tonumber(mi[10])
local it={id=id,type=t,girl=t==5 or t==22 or GIRLS[id]or false,own=id>311}
it.key=u32at(p+4)
found[#found+1]=it
end
if i%64==63 then coroutine.yield()end
end
end
local own={}
for _,it in ipairs(found)do if it.own then own[#own+1]=it end end
local ok,err=pcall(nameOwn,own)
if not ok then print('[HirotoHelper] названия скинов: '..tostring(err))end
for _,it in ipairs(found)do
it.name=names[it.id]or it.ru or it.file and pretty(it.file)or it.own and(it.girl and'Arizona, девушка'or'Arizona')or it.girl and'Девушка'or'Мужчина'
it.hay=lower(it.id..' '..it.name..' '..(it.file or'')..' '..(TYPES[it.type]or'')..(it.own and' arizona аризона'or''))
SK.byId[it.id]=it
end
SK.list=found
SK.rev=(SK.rev or 0)+1
SK.ready=true
end
local function inv(m,o)
local x,y,z=m[o+12],m[o+13],m[o+14]
return-(x*m[o]+y*m[o+1]+z*m[o+2]),-(x*m[o+4]+y*m[o+5]+z*m[o+6]),-(x*m[o+8]+y*m[o+9]+z*m[o+10])
end
local function norm(x,y,z)
local l=sqrt(x*x+y*y+z*z)
if l<1e-6 then return 0,0,0,0 end
return x/l,y/l,z/l,l
end
local function turn(ax,ay,az,bx,by,bz)
local vx,vy,vz=ay*bz-az*by,az*bx-ax*bz,ax*by-ay*bx
local c=ax*bx+ay*by+az*bz
if c<-0.999 then return nil end
local k=1/(1+c)
return{vx*vx*k+c,vx*vy*k-vz,vx*vz*k+vy,vy*vx*k+vz,vy*vy*k+c,vy*vz*k-vx,
vz*vx*k-vy,vz*vy*k+vx,vz*vz*k+c}
end
local function readGeometry(geo,M)
local g=ffi.new('uint32_t[24]')
if not peek(geo,g,96)then return'geometry'end
local nt,nv,mats,nm=tonumber(g[4]),tonumber(g[5]),tonumber(g[8]),tonumber(g[9])
if band(g[2],0x01000000)~=0 or nt<1 or nt>60000 or nv<3 or nv>60000 or nm<1 or nm>256 then return'size'end
local mt=ffi.new('uint32_t[7]')
if not peek(tonumber(g[23]),mt,28)then return'morph'end
local v,n,uv=ffi.new('float[?]',nv*3),ffi.new('float[?]',nv*3),ffi.new('float[?]',nv*2)
if not peek(tonumber(mt[5]),v,nv*12)then return'vertices'end
local hasN=peek(tonumber(mt[6]),n,nv*12)
local hasUV=g[7]>0 and peek(tonumber(g[13]),uv,nv*8)
local ext,seen=u32at(EXT_OFFSET),{}
local function paint(m)
if seen[m]then return seen[m]end
local d=ffi.new('uint32_t[2]')
local ok=peek(m,d,8)
local t=ok and hasUV and tonumber(d[0])or 0
local raster=ptr(t)and u32at(t)or 0
local d3d=ptr(raster)and ext>0 and u32at(raster+ext)or 0
local at
if ptr(d3d)then
local fa=u32at(t+0x50)
local au,av=band(bit.rshift(fa,8),15),band(bit.rshift(fa,12),15)
if au<1 or au>4 then au=1 end
if av<1 or av>4 then av=au end
for k,have in ipairs(M.tex)do if have==d3d and M.edge[k][1]==au and M.edge[k][2]==av then at=k end end
if not at and ref(d3d,1)then at=#M.tex+1;M.tex[at],M.edge[at]=d3d,{au,av}end
end
if not at then
local c=ok and tonumber(d[1])or 0xFFFFFFFF
at=#M.tex+1
M.edge[at]={3,3}
M.tex[at],M.col[at]=false,{band(c,255),band(bit.rshift(c,8),255),band(bit.rshift(c,16),255)}
end
seen[m]=at
return at
end
local function pieces()
local h=ffi.new('uint32_t[4]')
local at=tonumber(g[21])
if not peek(at,h,16)then return end
local cnt,strip=band(tonumber(h[1]),0xFFFF),band(tonumber(h[0]),1)~=0
if cnt<1 or cnt>256 or h[2]<3 or h[2]>200000 or h[3]>65536 then return end
local ms=ffi.new('uint32_t[?]',cnt*3)
if not peek(at+16+tonumber(h[3]),ms,cnt*12)then return end
local total=0
for i=0,cnt-1 do
local n=tonumber(ms[i*3+1])
if n>200000 then return end
total=total+n
end
local out,mat,k=ffi.new('uint16_t[?]',total*4+4),{},0
for i=0,cnt-1 do
local n=tonumber(ms[i*3+1])
if n>=3 then
local ix=ffi.new('uint16_t[?]',n)
if not peek(tonumber(ms[i*3]),ix,n*2)then return end
for q=0,n-3,strip and 1 or 3 do
local a,b,c=ix[q],ix[q+1],ix[q+2]
if strip and q%2==1 then b,c=c,b end
if a>=nv or b>=nv or c>=nv then return end
if a~=b and b~=c and a~=c then
out[k*4],out[k*4+1],out[k*4+2],out[k*4+3]=a,b,c,i
k=k+1
end
end
end
mat[i]=tonumber(ms[i*3+2])
end
if k==0 then return end
return out,k,mat
end
local tr,cnt,mat=pieces()
if not tr then
tr,cnt,mat=ffi.new('uint16_t[?]',nt*4),nt,{}
local list=ffi.new('uint32_t[?]',nm)
if not peek(tonumber(g[11]),tr,nt*8)or not peek(mats,list,nm*4)then return'triangles'end
for i=0,nm-1 do mat[i]=tonumber(list[i])end
end
nt=cnt
local tex={}
for i,m in pairs(mat)do tex[i]=paint(m)end
return nil,{nt=nt,nv=nv,v=v,n=n,hasN=hasN,uv=uv,tr=tr,tex=tex,geo=geo}
end
local function readSkin(clump,G,M)
local f=game()
local skin=f.skin(G.geo)
if skin==0 then return false end
local hier=f.hier(clump)
if hier==0 then hier=f.hier2(clump)end
if hier==0 then return false end
local h=ffi.new('uint32_t[5]')
if not peek(hier,h,20)then return false end
local nb=f.bones(skin)
if nb<8 or nb>128 or h[1]~=nb then return false end
local nodes,mat=ffi.new('int32_t[?]',nb*4),ffi.new('float[?]',nb*16)
G.w,G.b=ffi.new('float[?]',G.nv*4),ffi.new('uint8_t[?]',G.nv*4)
if not(peek(tonumber(h[4]),nodes,nb*16)and peek(f.matrices(skin),mat,nb*64)
and peek(f.weights(skin),G.w,G.nv*16)and peek(f.indices(skin),G.b,G.nv*4))then return false end
local at={}
for i=0,nb-1 do at[nodes[i*4]]=i end
local function joint(tag)if at[tag]then return inv(mat,at[tag]*16)end end
local px,py,pz=joint(1)
local hx,hy,hz=joint(5)
local lx,ly,lz=joint(32)
local rx,ry,rz=joint(22)
if not(px and hx and lx and rx)then return false end
local ux,uy,uz,ul=norm(hx-px,hy-py,hz-pz)
local sx,sy,sz=lx-rx,ly-ry,lz-rz
local k=sx*ux+sy*uy+sz*uz
local sl
sx,sy,sz,sl=norm(sx-ux*k,sy-uy*k,sz-uz*k)
if ul<0.05 or sl<0.02 then return false end
local fx,fy,fz=sy*uz-sz*uy,sz*ux-sx*uz,sx*uy-sy*ux
local ax,ay,az=joint(43)
local bx,by,bz=joint(44)
if ax and bx and(bx-ax)*fx+(by-ay)*fy+(bz-az)*fz<-0.005 then fx,fy,fz=-fx,-fy,-fz end
M.axes={sx,sy,sz,ux,uy,uz,fx,fy,fz}
M.rig={at=at,mat=mat}
G.arm={}
for side=1,2 do
local base,out=side==1 and 22 or 32,side==1 and-1 or 1
local jx,jy,jz=joint(base)
local ex,ey,ez=joint(base+1)
if ex then
local dx,dy,dz,dl=norm(ex-jx,ey-jy,ez-jz)
local a=0.20
local tx,ty,tz=norm(-ux*cos(a)+sx*out*sin(a),-uy*cos(a)+sy*out*sin(a),-uz*cos(a)+sz*out*sin(a))
local R=dl>0 and turn(dx,dy,dz,tx,ty,tz)
if R then
for t=base,base+4 do if at[t]then G.arm[at[t]]={R,jx,jy,jz}end end
end
end
end
M.rig.arm=G.arm
return true
end
local TAG={3,5,32,22,34,24,41,51,43,53,52,42,33,23,31,21,4,8}
local function bone(M,n)
local i=M.rig and M.rig.at[TAG[n]or-1]
if not i then return end
M.bone=M.bone or{}
if M.bone[n]then return M.bone[n]end
local m,o,S,arm=M.rig.mat,i*16,M.axes,M.rig.arm[i]
local out={}
local px,py,pz=inv(m,o)
local R=arm and arm[1]
if R then
local x,y,z=px-arm[2],py-arm[3],pz-arm[4]
px,py,pz=R[1]*x+R[2]*y+R[3]*z+arm[2],R[4]*x+R[5]*y+R[6]*z+arm[3],R[7]*x+R[8]*y+R[9]*z+arm[4]
end
for r=0,2 do
local x,y,z=m[o+r],m[o+4+r],m[o+8+r]
if R then x,y,z=R[1]*x+R[2]*y+R[3]*z,R[4]*x+R[5]*y+R[6]*z,R[7]*x+R[8]*y+R[9]*z end
for q=0,2 do out[r*3+q+1]=x*S[q*3+1]+y*S[q*3+2]+z*S[q*3+3]end
end
for q=0,2 do out[10+q]=px*S[q*3+1]+py*S[q*3+2]+pz*S[q*3+3]end
M.bone[n]=out
return out
end
local function wrap(M)
local E,uv,tr,mt=0.004,M.uv,M.tr,M.mt
local any=false
for t=0,M.nt*3-1 do
local i=tr[t]*2
local a,b=uv[i],uv[i+1]
if a<-E or a>1+E or b<-E or b>1+E then any=true;break end
end
if not any then return end
local vcap,tcap=M.nv*2+256,M.nt*2+256
local V,T,K=ffi.new('float[?]',vcap*8),ffi.new('uint16_t[?]',tcap*3),ffi.new('uint8_t[?]',tcap)
local nv,nt,same=0,0,{}
local function point(x,y,z,nx,ny,nz,a,b)
if nv>=vcap then
local big=ffi.new('float[?]',vcap*16)
ffi.copy(big,V,vcap*32);V,vcap=big,vcap*2
end
local o=nv*8
V[o],V[o+1],V[o+2],V[o+3],V[o+4],V[o+5],V[o+6],V[o+7]=x,y,z,nx,ny,nz,a,b
nv=nv+1
return nv-1
end
local function face(a,b,c,m)
if nt>=tcap then
local t2,k2=ffi.new('uint16_t[?]',tcap*6),ffi.new('uint8_t[?]',tcap*2)
ffi.copy(t2,T,tcap*6);ffi.copy(k2,K,tcap);T,K,tcap=t2,k2,tcap*2
end
T[nt*3],T[nt*3+1],T[nt*3+2],K[nt]=a,b,c,m
nt=nt+1
end
local function inside(v,k,mode)
if mode>=3 then return min(1,max(0,v))end
v=min(1,max(0,v-k))
if mode==2 and k%2==1 then v=1-v end
return v
end
local function range(a,b,c,mode)
local lo,hi=floor(min(a,b,c)+E),math.ceil(max(a,b,c)-E)
if mode>=3 then lo,hi=min(1,max(-1,lo)),max(0,min(2,hi))end
hi=max(hi,lo+1)
if hi-lo>24 then hi=lo+1 end
return lo,hi
end
local function slice(P,f,at,s)
local out,n={},#P
for i=1,n do
local a,b=P[i],P[i%n+1]
local da,db=(a[f]-at)*s,(b[f]-at)*s
if da>=0 then out[#out+1]=a end
if da>0 and db<0 or da<0 and db>0 then
local k,c=da/(da-db),{}
for q=1,8 do c[q]=a[q]+(b[q]-a[q])*k end
out[#out+1]=c
end
end
return out
end
local total=M.nv
local function whole(i,a,b,m,mu,mv)
local key=i+total*((a+4096)+8192*((b+4096)+8192*m))
local at=same[key]
if not at then
local o=i*3
at=point(M.p[o],M.p[o+1],M.p[o+2],M.n[o],M.n[o+1],M.n[o+2],inside(uv[i*2],a,mu),inside(uv[i*2+1],b,mv))
same[key]=at
end
return at
end
local function corner(i)
return{M.p[i*3],M.p[i*3+1],M.p[i*3+2],M.n[i*3],M.n[i*3+1],M.n[i*3+2],uv[i*2],uv[i*2+1],i}
end
for t=0,M.nt-1 do
local i,j,k,m=tr[t*3],tr[t*3+1],tr[t*3+2],mt[t]
local e=M.tex[m]and M.edge[m]
local u0,u1,v0,v1,mu,mv=0,1,0,1,3,3
if e then
mu,mv=e[1],e[2]
u0,u1=range(uv[i*2],uv[j*2],uv[k*2],mu)
v0,v1=range(uv[i*2+1],uv[j*2+1],uv[k*2+1],mv)
end
if u1-u0==1 and v1-v0==1 then
face(whole(i,u0,v0,m,mu,mv),whole(j,u0,v0,m,mu,mv),whole(k,u0,v0,m,mu,mv),m)
else
local function keep(c,a,b)
local i=c[9]
if not i then return point(c[1],c[2],c[3],c[4],c[5],c[6],inside(c[7],a,mu),inside(c[8],b,mv))end
return whole(i,a,b,m,mu,mv)
end
local A={corner(i),corner(j),corner(k)}
for a=u0,u1-1 do
local P=A
if a>u0 then P=slice(P,7,a,1)end
if a<u1-1 and#P>2 then P=slice(P,7,a+1,-1)end
if#P>2 then
for b=v0,v1-1 do
local Q=P
if b>v0 then Q=slice(Q,8,b,1)end
if b<v1-1 and#Q>2 then Q=slice(Q,8,b+1,-1)end
if#Q>2 then
local f,g=keep(Q[1],a,b),keep(Q[2],a,b)
for q=3,#Q do
local h=keep(Q[q],a,b)
face(f,g,h,m);g=h
end
end
end
end
end
end
if nv>60000 then return end
end
M.nv,M.nt,M.tr,M.mt=nv,nt,T,K
M.p,M.n,M.uv=ffi.new('float[?]',nv*3),ffi.new('float[?]',nv*3),ffi.new('float[?]',nv*2)
for i=0,nv-1 do
local o=i*8
for q=0,2 do M.p[i*3+q],M.n[i*3+q]=V[o+q],V[o+3+q]end
M.uv[i*2],M.uv[i*2+1]=V[o+6],V[o+7]
end
end
local function build(id)
local mi=info(id)
local clump=ptr(mi)and u32at(mi+0x1C)or 0
if not ptr(clump)or band(u32at(clump),255)~=2 then return nil,'clump'end
local M={tex={},col={},edge={},id=id}
local parts,link,guard={},u32at(clump+8),0
while ptr(link)and link~=clump+8 and guard<16 do
local geo=u32at(link-0x40+0x18)
if ptr(geo)then
local err,G=readGeometry(geo,M)
if G then
local ok,r=pcall(readSkin,clump,G,M)
if not ok or not r then G.w=nil end
parts[#parts+1]=G
elseif err then M.err=err end
end
link,guard=u32at(link),guard+1
end
if#parts==0 then SK.drop(M);return nil,M.err or'empty'end
local A=M.axes or{1,0,0,0,0,1,0,-1,0}
local nv,nt=0,0
for _,G in ipairs(parts)do nv,nt=nv+G.nv,nt+G.nt end
if nv>60000 then SK.drop(M);return nil,'big'end
M.nv,M.nt=nv,nt
M.p,M.n,M.uv=ffi.new('float[?]',nv*3),ffi.new('float[?]',nv*3),ffi.new('float[?]',nv*2)
M.tr,M.mt=ffi.new('uint16_t[?]',nt*3),ffi.new('uint8_t[?]',nt)
local bv,bt,lo,hi=0,0,math.huge,-math.huge
for _,G in ipairs(parts)do
local v,n,w,b,arm=G.v,G.n,G.w,G.b,G.arm
for i=0,G.nv-1 do
local x,y,z=v[i*3],v[i*3+1],v[i*3+2]
local nx,ny,nz=n[i*3],n[i*3+1],n[i*3+2]
if w then
local ox,oy,oz,mx,my,mz,hit=0,0,0,0,0,0,false
for k=0,3 do
local q=w[i*4+k]
if q>0 then
local a=arm[b[i*4+k]]
if a then
local R,dx,dy,dz=a[1],x-a[2],y-a[3],z-a[4]
ox=ox+q*(R[1]*dx+R[2]*dy+R[3]*dz+a[2])
oy=oy+q*(R[4]*dx+R[5]*dy+R[6]*dz+a[3])
oz=oz+q*(R[7]*dx+R[8]*dy+R[9]*dz+a[4])
mx=mx+q*(R[1]*nx+R[2]*ny+R[3]*nz)
my=my+q*(R[4]*nx+R[5]*ny+R[6]*nz)
mz=mz+q*(R[7]*nx+R[8]*ny+R[9]*nz)
hit=true
else
ox,oy,oz,mx,my,mz=ox+q*x,oy+q*y,oz+q*z,mx+q*nx,my+q*ny,mz+q*nz
end
end
end
if hit then x,y,z,nx,ny,nz=ox,oy,oz,mx,my,mz end
end
local o=(bv+i)*3
M.p[o]=x*A[1]+y*A[2]+z*A[3]
M.p[o+1]=x*A[4]+y*A[5]+z*A[6]
M.p[o+2]=x*A[7]+y*A[8]+z*A[9]
M.n[o]=nx*A[1]+ny*A[2]+nz*A[3]
M.n[o+1]=nx*A[4]+ny*A[5]+nz*A[6]
M.n[o+2]=nx*A[7]+ny*A[8]+nz*A[9]
M.uv[(bv+i)*2],M.uv[(bv+i)*2+1]=G.uv[i*2],G.uv[i*2+1]
lo,hi=min(lo,M.p[o+1]),max(hi,M.p[o+1])
end
for i=0,G.nt-1 do
local a,c,d,m=G.tr[i*4],G.tr[i*4+1],G.tr[i*4+2],G.tr[i*4+3]
if a<G.nv and c<G.nv and d<G.nv then
M.tr[bt*3],M.tr[bt*3+1],M.tr[bt*3+2]=a+bv,c+bv,d+bv
M.mt[bt]=min(31,G.tex[m]or 0)
bt=bt+1
end
end
bv=bv+G.nv
end
M.nt=bt
if not(hi-lo>0.2 and hi-lo<20)then SK.drop(M);return nil,'height'end
M.lo,M.hi=lo,hi
local sum,cnt,sumz=0,0,0
for i=0,nv-1 do
if M.p[i*3+1]>hi-(hi-lo)*0.12 then sum,cnt,sumz=sum+M.p[i*3],cnt+1,sumz+M.p[i*3+2]end
end
M.cx,M.cz=cnt>0 and sum/cnt or 0,cnt>0 and sumz/cnt or 0
local vote=0
for i=0,bt-1 do
local a,c,d=M.tr[i*3]*3,M.tr[i*3+1]*3,M.tr[i*3+2]*3
local area=(M.p[c]-M.p[a])*(M.p[d+1]-M.p[a+1])-(M.p[d]-M.p[a])*(M.p[c+1]-M.p[a+1])
vote=vote+(area>0 and 1 or-1)*(M.n[a+2]+M.n[c+2]+M.n[d+2])
end
M.front=vote>=0 and 1 or-1
wrap(M)
return M
end
function SK.drop(M)
for _,tex in ipairs(M.tex)do if tex then pcall(ref,tex,2)end end
M.tex={}
end
local SLABS,BUCKETS=28,1024
local head,nxt,depthAt=ffi.new('int32_t[?]',BUCKETS*1),nil,nil
local function bake(M,yaw,top,size,wide,out)
local cy,sy=cos(yaw),sin(yaw)
out=out or{}
if not out.x or out.cap<M.nv or out.capt<M.nt then
out.cap,out.capt=M.nv,M.nt
out.x,out.y,out.z=ffi.new('float[?]',M.nv),ffi.new('float[?]',M.nv),ffi.new('float[?]',M.nv)
out.s,out.map=ffi.new('uint8_t[?]',M.nv),ffi.new('int32_t[?]',M.nv)
out.vx,out.vy,out.vu,out.vv=ffi.new('float[?]',M.nv),ffi.new('float[?]',M.nv),ffi.new('float[?]',M.nv),ffi.new('float[?]',M.nv)
out.vc,out.idx=ffi.new('uint32_t[?]',M.nv),ffi.new('uint16_t[?]',M.nt*3)
end
local X,Y,Z,S,p,n=out.x,out.y,out.z,out.s,M.p,M.n
local zlo,zhi=math.huge,-math.huge
for i=0,M.nv-1 do
local o=i*3
local x,z=p[o]-M.cx,p[o+2]-M.cz
X[i],Y[i],Z[i]=x*cy+z*sy,top-p[o+1],z*cy-x*sy
local nx,ny,nz=n[o]*cy+n[o+2]*sy,n[o+1],n[o+2]*cy-n[o]*sy
local l=nx*-0.36+ny*0.48+nz*0.80
S[i]=min(255,140+max(0,l)*125)
zlo,zhi=min(zlo,Z[i]),max(zhi,Z[i])
end
if not nxt or depthAt<M.nt then nxt,depthAt=ffi.new('int32_t[?]',M.nt),M.nt end
local rings=SLABS*32
if rings>BUCKETS then rings=BUCKETS end
for i=0,rings-1 do head[i]=-1 end
local tr,mt,k,half=M.tr,M.mt,SLABS/max(0.001,zhi-zlo+0.06),wide/2
for t=0,M.nt-1 do
local a,b,c=tr[t*3],tr[t*3+1],tr[t*3+2]
local xa,xb,xc,ya,yb,yc=X[a],X[b],X[c],Y[a],Y[b],Y[c]
if not(ya>size and yb>size and yc>size)and not(xa>half and xb>half and xc>half)and not(xa<-half and xb<-half and xc<-half)then
local area=((xb-xa)*(yc-ya)-(xc-xa)*(yb-ya))*-M.front
local z=(Z[a]+Z[b]+Z[c])/3
if area<=0 then z=z-0.05 end
local slab=min(SLABS-1,max(0,floor((z-zlo+0.05)*k)))
local r=slab*32+min(31,mt[t])
nxt[t]=head[r];head[r]=t
end
end
local map,nv,ni,runs,cur=out.map,0,0,{},nil
for i=0,M.nv-1 do map[i]=-1 end
for r=0,rings-1 do
local t=head[r]
if t>=0 then
local m=r%32
if not cur or cur.m~=m then cur={m=m,at=ni,n=0};runs[#runs+1]=cur end
while t>=0 do
for q=0,2 do
local i=tr[t*3+q]
local j=map[i]
if j<0 then
j=nv;map[i]=nv;nv=nv+1
out.vx[j],out.vy[j],out.vu[j],out.vv[j]=X[i]/size,Y[i]/size,M.uv[i*2],M.uv[i*2+1]
local c=M.col[m]
if M.tex[m]then out.vc[j]=S[i]*0x10101
elseif c then out.vc[j]=16777216+floor(S[i]*c[1]/255)+floor(S[i]*c[2]/255)*256+floor(S[i]*c[3]/255)*65536
else out.vc[j]=16777216+S[i]*0x10101 end
end
out.idx[ni]=j;ni=ni+1
end
t=nxt[t]
end
cur.n=ni-cur.at
end
end
out.nv,out.ni,out.runs=nv,ni,runs
return out
end
local function draw(dl,M,F,x,y,h,alpha)
if F.ni==0 or dl._VtxCurrentIdx+F.nv>65000 then return end
local white=imgui.GetFontTexUvWhitePixel()
local first=true
local base
for _,r in ipairs(F.runs)do
local tex=M.tex[r.m]
if tex then dl:PushTextureID(ffi.cast('void*',tex))end
dl:PrimReserve(r.n,first and F.nv or 0)
if first then
base=dl._VtxCurrentIdx
local vp,vx,vy,vu,vv,vc,top=dl._VtxWritePtr,F.vx,F.vy,F.vu,F.vv,F.vc,alpha*16777216
for i=0,F.nv-1 do
local v,c=vp[i],vc[i]
v.pos.x,v.pos.y=x+vx[i]*h,y+vy[i]*h
if c>=16777216 then v.uv.x,v.uv.y,c=white.x,white.y,c-16777216 else v.uv.x,v.uv.y=vu[i],vv[i]end
v.col=c+top
end
dl._VtxWritePtr=vp+F.nv
dl._VtxCurrentIdx=base+F.nv
first=false
end
local ip,idx,at=dl._IdxWritePtr,F.idx,r.at
for i=0,r.n-1 do ip[i]=base+idx[at+i]end
dl._IdxWritePtr=ip+r.n
if tex then dl:PopTextureID()end
end
end
local GPU,alive,pool={fails=0},{},{}
SK.gpu=GPU
local comType,comFn={},{}
local function com(obj,idx,sig)
local a=u32at(u32at(obj)+idx*4)
if not ptr(a)then error('нет метода '..idx)end
if not comFn[a]then
comType[sig]=comType[sig]or ffi.typeof('long(__stdcall*)(uint32_t'..sig..')')
comFn[a]=ffi.cast(comType[sig],a)
end
return comFn[a]
end
local out1=ffi.new('uint32_t[1]')
local function made(hr,what)
local v=tonumber(out1[0])
if tonumber(hr)~=0 or v==0 then error(what..' '..bit.tohex(tonumber(hr)))end
return v
end
local function unref(v)if v and v~=0 then pcall(ref,v,2)end end
local function killRt(rt)
if rt.tex then unref(rt.surf);unref(rt.tex)end
rt.tex,rt.surf=nil,nil
alive[rt]=nil
end
function GPU.release()
HH.UI.force=true
for rt in pairs(alive)do killRt(rt)end
pool={}
unref(GPU.depth);GPU.depth,GPU.dw,GPU.dh=nil,nil,nil
end
pcall(addEventHandler,'onD3DDeviceLost',function()GPU.release()end)
local function giveBack(rt)
if not rt or not rt.tex then return end
HH.UI.force=true
if#pool<12 then pool[#pool+1]=rt else killRt(rt)end
end
local function newRt(d,w,h)
for i,rt in ipairs(pool)do if rt.w==w and rt.h==h and rt.tex then table.remove(pool,i);return rt end end
local rt={w=w,h=h}
out1[0]=0
rt.tex=made(com(d,23,', uint32_t, uint32_t, uint32_t, uint32_t, uint32_t, uint32_t, uint32_t*, uint32_t')(d,w,h,1,1,21,0,out1,0),'CreateTexture')
alive[rt]=true
out1[0]=0
rt.surf=made(com(rt.tex,18,', uint32_t, uint32_t*')(rt.tex,0,out1),'GetSurfaceLevel')
return rt
end
local function needDepth(d,w,h)
if GPU.depth and GPU.dw>=w and GPU.dh>=h then return end
unref(GPU.depth);GPU.depth=nil
w,h=max(w,GPU.dw or 0),max(h,GPU.dh or 0)
local f=com(d,29,', uint32_t, uint32_t, uint32_t, uint32_t, uint32_t, uint32_t, uint32_t*, uint32_t')
for _,fmt in ipairs({75,77,80})do
out1[0]=0
if tonumber(f(d,w,h,fmt,0,0,0,out1,0))==0 and out1[0]~=0 then
GPU.depth,GPU.dw,GPU.dh=tonumber(out1[0]),w,h
return
end
end
error('CreateDepthStencilSurface')
end
local vbuf,vint,vcap
local function sharedBuf(a,b)vbuf,vint=a,b end
local function group(M)
local cnt,at,parts={},{},{}
for t=0,M.nt-1 do local m=M.mt[t];cnt[m]=(cnt[m]or 0)+1 end
local n=0
for m=0,31 do if cnt[m]then parts[#parts+1]={m=m,at=n,n=cnt[m]};at[m]=n;n=n+cnt[m]end end
local ix=ffi.new('uint16_t[?]',M.nt*3)
for t=0,M.nt-1 do
local m=M.mt[t]
local o=at[m]*3
ix[o],ix[o+1],ix[o+2]=M.tr[t*3],M.tr[t*3+1],M.tr[t*3+2]
at[m]=at[m]+1
end
M.ix,M.parts=ix,parts
end
local function deepOf(M)
if not M.deep then
local r,p=0,M.p
for i=0,M.nv-1 do
local x,z=p[i*3]-M.cx,p[i*3+2]-M.cz
r=max(r,x*x+z*z)
end
M.deep=sqrt(r)+0.01
end
return M.deep
end
local function project(M,yaw,top,size,W,H,more)
local vbuf,vint=vbuf,vint
if more then
if not M.vb then M.vb=ffi.new('float[?]',M.nv*7);M.vi=ffi.cast('uint32_t*',M.vb)end
vbuf,vint=M.vb,M.vi
elseif not vbuf or vcap<M.nv then
vcap=max(M.nv,8192)
vbuf=ffi.new('float[?]',vcap*7)
vint=ffi.cast('uint32_t*',vbuf)
sharedBuf(vbuf,vint)
end
local cy,sy,k,p,n,uv=cos(yaw),sin(yaw),H/size,M.p,M.n,M.uv
local kz,hw=0.49/(more or deepOf(M)),W/2-0.5
for i=0,M.nv-1 do
local o,q=i*3,i*7
local x,z=p[o]-M.cx,p[o+2]-M.cz
local nx,ny,nz=n[o]*cy+n[o+2]*sy,n[o+1],n[o+2]*cy-n[o]*sy
local l=nx*-0.36+ny*0.48+nz*0.80
vbuf[q],vbuf[q+1]=hw+(x*cy+z*sy)*k,(top-p[o+1])*k-0.5
vbuf[q+2],vbuf[q+3]=0.5-(z*cy-x*sy)*kz,1
vint[q+4]=0xFF000000+floor(min(255,140+max(0,l)*125))*0x10101
vbuf[q+5],vbuf[q+6]=uv[i*2],uv[i*2+1]
end
return vbuf
end
local RS={{7,1},{14,1},{23,4},{8,3},{9,2},{22,1},{28,0},{52,0},{136,1},{137,0},{168,15},{171,1},
{174,0},{194,0},{195,0},{19,5},{20,6},{206,1},{207,2},{208,6},{209,1},{152,0},{128,0},{175,0}}
local TS={{0,1,4},{0,3,0},{0,4,4},{0,6,0},{0,11,0},{0,24,0},{0,28,1},{1,1,1},{1,4,1}}
local SS={{5,2},{6,2},{7,2},{8,0},{9,0},{11,0}}
local function paintAll(d,list)
local rs,ss=com(d,57,', uint32_t, uint32_t'),com(d,69,', uint32_t, uint32_t, uint32_t')
local ts,st=com(d,67,', uint32_t, uint32_t, uint32_t'),com(d,65,', uint32_t, uint32_t')
local prim=com(d,84,', uint32_t, uint32_t, uint32_t, uint32_t, const void*, uint32_t, const void*, uint32_t')
com(d,92,', uint32_t')(d,0)
com(d,107,', uint32_t')(d,0)
com(d,89,', uint32_t')(d,0x144)
for _,s in ipairs(RS)do rs(d,s[1],s[2])end
for _,s in ipairs(TS)do ts(d,s[1],s[2],s[3])end
for _,s in ipairs(SS)do ss(d,0,s[1],s[2])end
com(d,43,', uint32_t, const void*, uint32_t, uint32_t, float, uint32_t')(d,0,nil,3,0x00201840,1,0)
for pass=1,2 do
rs(d,15,1)
rs(d,24,pass==1 and 200 or 8)
rs(d,25,7)
rs(d,27,pass-1)
rs(d,14,2-pass)
rs(d,23,pass==1 and 4 or 2)
for _,l in ipairs(list)do local M,vbuf=l[1],l[2]for _,r in ipairs(M.parts)do
local tex,e,c,t=M.tex[r.m],M.edge[r.m],M.col[r.m],M.tint and M.tint[r.m]
if tex or pass==1 then
st(d,0,tex or 0)
ts(d,0,2,tex and 2 or 3);ts(d,0,5,tex and 2 or 3)
if not tex then
local a,b,g=c and c[1]or 255,c and c[2]or 255,c and c[3]or 255
if t then a,b,g=floor(a*t[1]/255),floor(b*t[2]/255),floor(g*t[3]/255)end
rs(d,60,0xFF000000+a*65536+b*256+g)
elseif t then rs(d,60,0xFF000000+t[1]*65536+t[2]*256+t[3])end
if tex and t then for _,q in ipairs({{1,4},{2,1},{3,3},{4,2},{5,1}})do ts(d,1,q[1],q[2])end
else ts(d,1,1,1);ts(d,1,4,1)end
ss(d,0,1,e and min(3,e[1])or 1);ss(d,0,2,e and min(3,e[2])or 1)
for at=0,r.n-1,20000 do
prim(d,4,0,M.nv,min(20000,r.n-at),M.ix+(r.at+at)*3,101,vbuf,28)
end
end
end end
end
st(d,0,0)
end
local view=ffi.new('uint32_t[6]')
local function render(M,yaw,top,size,w,h,rt,with)
local d=u32at(0xC97C28)
if not ptr(d)or tonumber(com(d,3,'')(d))~=0 then return rt end
if rt and(not rt.tex or rt.w~=w or rt.h~=h)then giveBack(rt);rt=nil end
rt=rt or newRt(d,w,h)
needDepth(d,w,h)
if not M.parts then group(M)end
local list={}
if with then
local deep=deepOf(M)
for _,I in ipairs(with)do deep=max(deep,I.deep)end
list[1]={M,project(M,yaw,top,size,w,h,deep)}
for _,I in ipairs(with)do
list[#list+1]={I,project(I,yaw,top,size,w,h,deep)}
end
else list[1]={M,project(M,yaw,top,size,w,h)}end
out1[0]=0
local block=made(com(d,59,', uint32_t, uint32_t*')(d,1,out1),'CreateStateBlock')
out1[0]=0
com(d,38,', uint32_t, uint32_t*')(d,0,out1);local oldT=tonumber(out1[0])
out1[0]=0
com(d,40,', uint32_t*')(d,out1);local oldD=tonumber(out1[0])
local setT,setD=com(d,37,', uint32_t, uint32_t'),com(d,39,', uint32_t')
local setV=com(d,47,', const void*')
local hadV=tonumber(com(d,48,', void*')(d,view))==0
local old={tonumber(view[0]),tonumber(view[1]),tonumber(view[2]),tonumber(view[3]),tonumber(view[4]),tonumber(view[5])}
local began=tonumber(com(d,41,'')(d))==0
local ok,err=pcall(function()
if tonumber(setT(d,0,rt.surf))~=0 then error('SetRenderTarget')end
setD(d,GPU.depth)
paintAll(d,list)
end)
if oldT~=0 then setT(d,0,oldT)end
setD(d,oldD)
if began then com(d,42,'')(d)end
if hadV then
for i=1,6 do view[i-1]=old[i]end
setV(d,view)
end
com(block,5,'')(block)
unref(block);unref(oldT);unref(oldD)
if not ok then error(err,0)end
rt.done=true
return rt
end
local function shot(M,yaw,top,size,w,h,rt,with)
if GPU.off then return nil end
w,h=min(2048,math.ceil(w)),min(2048,math.ceil(h))
local ok,r=pcall(render,M,yaw,top,size,w,h,rt,with)
if ok then return r end
GPU.fails=GPU.fails+1
if GPU.fails==1 then print('[HirotoHelper] скины, видеокарта: '..tostring(r))end
if GPU.fails>5 then GPU.off=true;GPU.release()end
return nil
end
local function picture(dl,rt,x,y,h,alpha)
local w=h*rt.w/rt.h
dl:AddImage(ffi.cast('void*',rt.tex),V2(x-w/2,y),V2(x+w/2,y+h),V2(0,0),V2(1,1),0xFFFFFF+alpha*16777216)
end
local function modelPool(o)
local P={}
local function free(id,m)
if m.M then SK.drop(m.M)end
giveBack(m.rt);m.rt=nil
if m.asked then pcall(o.done,id)end
P[id]=nil
end
local function load()
local now,busy,next_=os.clock(),0,nil
for id,m in pairs(P)do
if now-m.seen>(m.asked and 2 or 0.3)then free(id,m)
elseif m.asked and not m.M and not m.bad then
if o.loaded(id)then
local ok,M,err=pcall(o.build,id)
if ok and M then
m.M,m.born=M,now
else
m.bad=tostring(ok and err or M)
print('[HirotoHelper] '..o.what..' '..id..': '..m.bad)
end
return
elseif now-m.asked>8 then m.bad='не загрузилась'else busy=busy+1 end
elseif not m.asked and not m.bad and(not next_ or m.seen>next_.seen or m.seen==next_.seen and id<next_.id)then next_=m end
end
if next_ and busy<3 then next_.asked=now;o.ask(next_.id)end
end
return{list=P,want=function(id)
local m=P[id]
if not m then m={id=id};P[id]=m end
m.seen=os.clock()
return m
end,tick=function(open)
if open then load()elseif next(P)then
for id,m in pairs(P)do free(id,m)end
GPU.release()
end
end}
end
local P=modelPool({build=build,ask=requestModel,loaded=hasModelLoaded,done=markModelAsNoLongerNeeded,what='скин'})
SK.loaded=P.list
function SK.want(id)
local m=P.want(id)
if id==0 then m.bad='собирается из одежды'end
return m
end
local A={}
SK.state=A
local ANIM,STAT=0x24,0x2C
local function swap(id,anim,stat)
local mi=info(id)
if not ptr(mi)then return nil end
local old={mi,u32at(mi+ANIM),u32at(mi+STAT)}
memory.setuint32(mi+ANIM,anim)
memory.setuint32(mi+STAT,stat)
return old
end
local function restore()
local r=A.patch
if not r then return end
A.patch=nil
memory.setuint32(r[1]+ANIM,r[2])
memory.setuint32(r[1]+STAT,r[3])
end
local function send(id)
local ok,me_=sampGetPlayerIdByCharHandle(PLAYER_PED)
if not ok then return false end
local bs=raknetNewBitStream()
raknetBitStreamWriteInt32(bs,me_)
raknetBitStreamWriteInt32(bs,id)
A.sending=true
local sent,err=pcall(raknetEmulRpcReceiveBitStream,153,bs)
A.sending=nil
raknetDeleteBitStream(bs)
if not sent then error(err,0)end
return true
end
local function apply(id,base)
restore()
if id~=base then
local b=info(base)
if not ptr(b)then return false end
A.patch=swap(id,u32at(b+ANIM),u32at(b+STAT))
if not A.patch then return false end
A.patchAt=os.clock()
end
if not send(id)then restore();return false end
if getCharModel(PLAYER_PED)==id then restore()end
return true
end
local reapply
local function keepGait(cur)
if A.patch or not A.worn or cur~=A.worn or not A.base or A.base==cur then return end
local b,w,ped=info(A.base),info(cur),getCharPointer(PLAYER_PED)
if not(ptr(b)and ptr(w)and ptr(ped))then return end
local want,own=u32at(b+ANIM),u32at(w+ANIM)
if want~=own and u32at(ped+0x4D4)==own and ptr(u32at(ped+0x18))then
memory.setuint32(ped+0x4D4,want)
reapply=reapply or ffi.cast('void(__thiscall*)(uint32_t)',0x609650)
reapply(ped)
end
want,own=u32at(b+STAT),u32at(w+STAT)
local stats=u32at(0xC0BBEC)
if want~=own and ptr(stats)and u32at(ped+0x59C)==stats+own*0x34 then
memory.setuint32(ped+0x59C,stats+want*0x34)
memory.setuint32(ped+0x560,u32at(stats+want*0x34+0x20))
end
end
pcall(addEventHandler,'onReceiveRpc',function(id,bs)
if id~=153 or not bs or A.sending or not A.worn then return end
local ok,pid,skin=pcall(function()return raknetBitStreamReadInt32(bs),raknetBitStreamReadInt32(bs)end)
pcall(raknetBitStreamResetReadPointer,bs)
if not ok or skin~=A.worn then return end
local okp,found,mine=pcall(sampGetPlayerIdByCharHandle,PLAYER_PED)
if okp and found and mine==pid then A.base,A.worn=skin,nil end
end)
function SK.wear(id)
C.skin=id~=A.base and id or-1
A.tries,A.at,A.given=0,0,nil
SK.save()
end
function SK.reset()
C.skin=-1
SK.save()
A.tries,A.at,A.given=0,0,nil
end
local function unask()
if A.ask then pcall(markModelAsNoLongerNeeded,A.ask);A.ask=nil end
end
local function wardrobe()
if not doesCharExist(PLAYER_PED)or not sampIsLocalPlayerSpawned()then return end
local cur,now=getCharModel(PLAYER_PED),os.clock()
if A.patch and(cur==A.worn or now-A.patchAt>1)then restore()end
if cur~=A.worn and cur~=A.base and cur~=A.prev then
if A.base then A.at=now+1.5 end
A.base,A.worn,A.tries,A.given,A.prev=cur,nil,0,nil,nil
end
local want=C.skin>=0 and C.skin or A.base
if want==A.base and not A.worn then unask();return end
if SK.rival and SK.rival()then return end
if not isCharDead(PLAYER_PED)then keepGait(cur)end
if cur==want then
A.tries,A.prev=0,nil
if want==A.base then A.worn=nil end
return
end
if A.given or now<(A.at or 0)or isCharDead(PLAYER_PED)or isCharInAnyCar(PLAYER_PED)then return end
if not SK.byId[want]then
if SK.ready then A.given=true;SK.say('Такого скина в игре нет: '..want)end
return
end
if want~=0 and not hasModelLoaded(want)then
if A.ask~=want then unask();A.ask,A.askAt=want,now;requestModel(want)
elseif now-A.askAt>8 then unask();A.given=true;SK.say('Скин не загрузился: '..want)end
return
end
A.tries=(A.tries or 0)+1
if A.tries>4 then A.given=true;SK.say('Скин не применился: '..want);return end
A.at,A.prev,A.worn=now+0.7,cur,want
if not apply(want,A.base)then A.worn=cur~=A.base and cur or nil end
unask()
end
local job
function SK.tick(open)
if not SK.ready and not SK.err and(open or C.skin>=0)then
job=job or coroutine.create(scan)
local clock=HH.hpc or os.clock
local till=clock()+0.001
while clock()<till do
local ok,err=coroutine.resume(job)
if not ok then SK.err=tostring(err);print('[HirotoHelper] список скинов: '..SK.err);break end
if coroutine.status(job)=='dead'then
if not SK.ready then SK.err='скины не найдены'end
break
end
end
end
P.tick(open)
wardrobe()
end
function SK.off()
P.tick(false)
if A.worn and A.base and doesCharExist(PLAYER_PED)and getCharModel(PLAYER_PED)==A.worn then apply(A.base,A.base)end
restore()
unask()
A.worn=nil
end
local fav={}
for id in tostring(C.fav):gmatch('%d+')do fav[tonumber(id)]=true end
function SK.favToggle(id)
fav[id]=not fav[id]or nil
local o={}
for k in pairs(fav)do o[#o+1]=k end
table.sort(o)
C.fav=table.concat(o,' ')
SK.rev=(SK.rev or 0)+1
SK.save()
end
local U={tab=1,q='',sel=nil}
SK.ui=U
function SK.isFav(id)return fav[id]==true end
function SK.rows()
local key=U.tab..'|'..U.q..'|'..(SK.rev or 0)
if U.key==key then return U.rows end
local words,out={},{}
for w in lower(U.q):gmatch('%S+')do words[#words+1]=w end
for _,it in ipairs(SK.list)do
local ok=U.tab==1 or U.tab==2 and not it.girl or U.tab==3 and it.girl or U.tab==4 and it.own or U.tab==5 and fav[it.id]
for _,w in ipairs(words)do ok=ok and it.hay:find(w,1,true)end
if ok then out[#out+1]=it end
end
local n=tonumber(U.q)
if n then table.sort(out,function(a,b)if(a.id==n)~=(b.id==n)then return a.id==n end return a.id<b.id end)end
U.key,U.rows,U.top=key,out,true
return out
end
local function shine(dl,a,b,h,r,k,col)
local q1,q2=col or T.accent,col or T.accent2
local c1,c2,n1,n2=u32(q1,k),u32(q2,k),u32(q1,0),u32(q2,0)
dl:AddRectFilledMultiColor(V2(a.x+r,a.y),V2(b.x-r,a.y+h),c1,c2,n2,n1)
dl:AddRectFilledMultiColor(V2(a.x,a.y),V2(a.x+r,a.y+h),n1,c1,n1,n1)
dl:AddRectFilledMultiColor(V2(b.x-r,a.y),V2(b.x,a.y+h),c2,n2,n2,n2)
end
local function star(dl,x,y,r,col,full)
local px,py={},{}
for i=0,9 do
local a,q=-math.pi/2+i*math.pi/5,i%2==0 and r or r*0.45
px[i],py[i]=x+cos(a)*q,y+sin(a)*q
end
for i=0,9 do
local j=(i+1)%10
if full then dl:AddTriangleFilled(V2(x,y),V2(px[i],py[i]),V2(px[j],py[j]),col)else dl:AddLine(V2(px[i],py[i]),V2(px[j],py[j]),col,1.3)end
end
end
local function wheel(dl,x,y,r)
local t=os.clock()*5
for i=0,9 do
local a,b=t+i*0.45,t+(i+1)*0.45
dl:AddLine(V2(x+cos(a)*r,y+sin(a)*r),V2(x+cos(b)*r,y+sin(b)*r),u32(lerpColor(T.accent,T.accent2,i/9),(i+1)/10),D(2.4))
end
end
local function fit(s,w)
if imgui.CalcTextSize(s).x<=w then return s end
while#s>0 and imgui.CalcTextSize(s..'...').x>w do s=s:gsub('[%z\1-\127\194-\244][\128-\191]*$','')end
return s..'...'
end
SK.lib={ptr=ptr,peek=peek,u32at=u32at,lower=lower,info=info,norm=norm,readGeometry=readGeometry,wrap=wrap,drop=SK.drop,bone=bone,
group=group,shot=shot,picture=picture,giveBack=giveBack,bake=bake,draw=draw,pool=modelPool,shine=shine,star=star,wheel=wheel,fit=fit}
end
HH.SK.cfg=HH.sect('skins',{skin=-1,fav=''})
HH.clamp(ini.skins,'skin',-1,65535)
ini.skins.skin=math.floor(ini.skins.skin)
function HH.SK.say(s)HH.toast('Скинченджер',s,'warn',6)end
function HH.SK.save()dirty=true end
function HH.loaded(want)
local ok,list=pcall(function()return script.list()end)
if ok and type(list)=='table'then
for _,o in ipairs(list)do
local okn,name,dead=pcall(function()return o.name,o.dead end)
if okn and not dead and name==want then return true end
end
end
return false
end
function HH.SK.rival()
local SK=HH.SK
if os.clock()<(SK.rivalAt or 0)then return SK.rivalOn end
SK.rivalAt,SK.rivalOn=os.clock()+2,HH.loaded('SkinChanger')
return SK.rivalOn
end
HH.SK.setup()
HH.AC={}
function HH.AC.setup()
local AC,ffi,L=HH.AC,HH.ffi,HH.SK.lib
local floor,abs,max,min,sqrt,cos,sin=math.floor,math.abs,math.max,math.min,math.sqrt,math.cos,math.sin
local ptr,u32at,lower,info=L.ptr,L.u32at,L.lower,L.info
local NEW,TW=1000000,5000000
AC.NEW=NEW
local VB=10000000
local function real(key)return key%VB>=TW and key-TW or key end
local function base(key)return real(key)%VB end
local function raw(key)key=base(key);return key>=NEW and key-NEW or key end
local C=HH.sect('acs',{hide=false,auto=true,exact=true,sort=1,cat=0,slots=10,cap=16,try=-1,worn='',fav='',sets='',pos='',color=''})
local cfg={worn={},fav={},sets={},pos={},color={}}
AC.ini,AC.cfg=C,cfg
local function ids(s)
local o={}
for n in tostring(s):gmatch('%d+')do o[#o+1]=tonumber(n)end
return o
end
local function nums(s)
local o={}
for n in tostring(s):gmatch('%S+')do o[#o+1]=tonumber(n)end
return o
end
function AC.setName(s)return(s:gsub('[%c:;=|]',' '):match('^%s*(.-)%s*$'))end
local function unpackCfg()
cfg.worn=ids(C.worn)
for _,id in ipairs(ids(C.fav))do cfg.fav[id]=true end
for name,l in C.sets:gmatch('([^:;]+):([%d ]+)')do cfg.sets[#cfg.sets+1]={name=name,ids=ids(l)}end
for one in C.pos:gmatch('[^;]+')do
local t=nums(one)
if#t==13 then cfg.pos[table.remove(t,1)]=t end
end
for one in C.color:gmatch('[^;]+')do
local t=nums(one)
if#t==3 then cfg.color[t[1]]={t[2],t[3]}end
end
end
function AC.pack()
if not AC.changed then return end
AC.changed=nil
local fav,sets,pos,keys={},{},{},{}
for id in pairs(cfg.fav)do fav[#fav+1]=id end
table.sort(fav)
for _,s in ipairs(cfg.sets)do sets[#sets+1]=s.name..':'..table.concat(s.ids,' ')end
for id in pairs(cfg.pos)do keys[#keys+1]=id end
table.sort(keys)
for _,id in ipairs(keys)do pos[#pos+1]=string.format('%d %d %.3f %.3f %.3f %.1f %.1f %.1f %.3f %.3f %.3f %.0f %.0f',id,unpack(cfg.pos[id],1,12))end
local col={}
for id,c in pairs(cfg.color)do col[#col+1]=string.format('%d %d %d',id,c[1],c[2])end
table.sort(col)
C.color=table.concat(col,';')
C.worn,C.fav,C.sets,C.pos=table.concat(cfg.worn,' '),table.concat(fav,' '),table.concat(sets,';'),table.concat(pos,';')
end
function AC.touch()AC.changed,dirty=true,true end
unpackCfg()
do
local old=getWorkingDirectory()..'\\config\\VisualAccessories'
local text=readFile(old..'.txt')
if text and#cfg.worn==0 and#cfg.sets==0 and not next(cfg.fav)then
local ver=tonumber(text:match('ver=(%d+)'))or 0
for k,v in text:gmatch('(%a+)=([^\r\n]*)')do
if k=='worn'then cfg.worn=ids(v)
elseif k=='fav'then for _,id in ipairs(ids(v))do cfg.fav[id]=true end
elseif k=='hide'or k=='auto'then C[k]=v=='1'
elseif k=='set'then
local n,l=v:match('^(.-)\t(.*)$')
if n then cfg.sets[#cfg.sets+1]={name=AC.setName(n),ids=ids(l)}end
elseif k=='pos'and ver>=7 then
local t=nums(v)
if#t==13 then cfg.pos[table.remove(t,1)]=t end
end
end
AC.touch()
end
if text then for _,n in ipairs({'.txt','_catalog.txt','_places.txt','_places2.txt','_places3.txt','_report.txt','_base.txt','_models.bin','_download.json'})do os.remove(old..n)end end
end
local api
local function launcher()
if api~=nil then return api end
api=false
pcall(ffi.cdef,'bool is_simple_model_exists(int modelId); bool request_simple_model_load(int modelId); void* get_simple_model(int modelId);')
local ok,lib=pcall(ffi.load,'vorbisFile.dll')
if not ok then return api end
local t={}
for k,name in pairs({has='is_simple_model_exists',ask='request_simple_model_load',get='get_simple_model'})do
local okf,f=pcall(function()return lib[name]end)
if okf and f then t[k]=f end
end
if t.has and t.ask and t.get then api=t;AC.lib=lib end
return api
end
local function isNew(id)
local a=launcher()
return a and id>=0 and id<NEW and a.has(id)==true
end
local function desc(key)
key=base(key)
if key<NEW then return info(key)end
local a=launcher()
return a and isNew(key-NEW)and tonumber(ffi.cast('uintptr_t',a.get(key-NEW)))or 0
end
local function ask(key)key=base(key);if key<NEW then requestModel(key)elseif launcher()then api.ask(key-NEW)end end
local function loaded(key)
key=base(key)
if key<NEW then return hasModelLoaded(key)end
local p=desc(key)
return ptr(p)and ptr(u32at(p+0x1C))
end
local function done(key)key=base(key);if key<NEW then markModelAsNoLongerNeeded(key)end end
local TAB={hat=2,helmet=2,hair=2,phones=2,horns=2,band=2,halo=2,glasses=3,mask=3,back=4,vest=5,scarf=5,badge=5,pet=5,
neck=5,waist=5,hip=5,pad=5,foot=5,watch=6,arm=6,glove=6,bag=6,hand=6}
local RUS={{'нимб','halo'},{'на плечо','pet'},{'наплеч','pad'},{'на спин','back'},{'на груд','badge'},{'на пояс','hip'},{'наушник','phones'},{'очки','glasses'},{'монокл','glasses'},
{'маск','mask'},{'бород','mask'},{'усы','mask'},{'шлем','helmet'},{'каск','helmet'},{'шляп','hat'},{'шапк','hat'},{'кепк','hat'},{'корон','hat'},{'берет','hat'},{'панам','hat'},
{'цилиндр','hat'},{'голова','helmet'},{'рога','horns'},{'уши','horns'},{'рюкзак','back'},{'крыл','back'},{'плащ','back'},{'часы','watch'},{'наруч','arm'},{'перчат','glove'},
{'шарф','scarf'},{'чокер','neck'},{'чекер','neck'},{'цепь','neck'},{'ожерел','neck'},{'кулон','neck'},{'медал','badge'},{'бронеж','vest'},{'жилет','vest'},{'пояс','waist'},{'ремень','waist'},
{'юбк','waist'},{'чемодан','bag'},{'сумк','bag'},{'клатч','bag'},{'кейс','bag'},{'портфел','bag'},{'ботин','foot'},{'сапог','foot'},{'обувь','foot'},{'туфл','foot'},{'берцы','foot'},{'кроссов','foot'},{'бандан','mask'}}
local SLOT={[0]='hat',[1]='mask',[2]='glove',[3]='badge',[4]='pet',[5]='back',[6]='foot',[7]='foot',[8]='hand',[9]='vest',[10]='bag'}
local CAT,RAW,SHIFT=HH.DIR..'acs_catalog.txt',HH.DIR..'acs_download.json',25000
local function loadCat()
local data,cur={},nil
for line in(readFile(CAT)or''):gmatch('[^\n]+')do
local k=line:match('^== (%w+)$')
if k then cur={};data[k]=cur elseif cur then cur[#cur+1]=line end
end
return data
end
local function writeFile(p,s)
local f=io.open(p..'.new','wb')
if not f then return end
local ok=f:write(s)
f:close()
if ok then os.remove(p);os.rename(p..'.new',p)end
end
local function unescape(v)
v=v:gsub('\\u(%x%x%x%x)',function(h)
local c=tonumber(h,16)
if c<128 then return string.char(c)end
if c>=0xD800 and c<0xE000 then return''end
if c<2048 then return string.char(192+floor(c/64),128+c%64)end
return string.char(224+floor(c/4096),128+floor(c/64)%64,128+c%64)
end):gsub('\\(.)','%1'):gsub('<[^>]*>',''):gsub('{%x%x%x%x%x%x}',''):gsub('&quot;','"'):gsub('&amp;','&'):gsub('%c',' ')
return v:match('^%s*(.-)%s*$')
end
local QUALITY={}
for w in('Хлам Обычн Необычн Редк Эпическ Легендарн'):gmatch('%S+')do
for e in(w=='Хлам'and'-'or'ый ий ая ое ые ие'):gmatch('%S+')do QUALITY[#QUALITY+1]='%s*%('..w..(e=='-'and''or e)..'%)'end
end
local function plain(v)
if not v:find('(',1,true)then return v end
for _,q in ipairs(QUALITY)do v=v:gsub(q,'')end
return v
end
local function convert()
local text,o,n=readFile(RAW)or'',{},0
local at=text:find('"id":',1,true)
while at do
local nxt=text:find('"id":',at+5,true)
local e=text:sub(at,(nxt or#text+1)-1)
local name,model,how,slot=e:match('"item_name":"(.-)","'),tonumber(e:match('"model_id":"?(%-?%d+)')),e:match('"is_custom":"([%u_]+)"'),tonumber(e:match('"slot_id":"?(%-?%d+)'))
if name and model and slot and slot>=0 and model>0 and how~='CUSTOM_SKIN'and how~='CUSTOM_VEHICLE'then
o[#o+1]=string.format('%d\t%s\t%d\t%d\t%s',model,tostring(how):sub(8,8),slot,tonumber(e:match('^"id":"?(%d+)'))or 0,unescape(name))
end
at,n=nxt,n+1
if n%40==0 then coroutine.yield()end
end
return o
end
local function convertPlaces()
local ok,data=pcall(decodeJson,readFile(RAW)or'')
local o={}
if not ok or type(data)~='table'then return o end
for n,x in ipairs(data)do
local a,b,c=x.position,x.rotation,x.scale
if type(a)=='table'and type(b)=='table'and type(c)=='table'and tonumber(x.model)and tonumber(x.bone)and tonumber(c[3])and tonumber(b[3])and tonumber(a[3])then
local new=false
for _,t in pairs(type(x.tags)=='table'and x.tags or{})do new=new or t=='arizona'or t=='arizona-launcher'end
o[#o+1]=string.format('%d %d %d %.4f %.4f %.4f %.2f %.2f %.2f %.5f %.5f %.5f\t%s',x.model,new and 1 or 0,x.bone,a[1],a[2],a[3],b[1],b[2],b[3],c[1],c[2],c[3],(tostring(x.name):gsub('%c',' ')))
end
if n%100==0 then coroutine.yield()end
end
return o
end
local GH='https://raw.githubusercontent.com/'
local JOBS={{'names','https://items.shinoa.tech/items.php',convert},{'p1',GH..'vAcs-reborn/info/refs/heads/main/items.json',convertPlaces},
{'p2',GH..'chaposcripts/vACS/main/v5/latest_items.json',convertPlaces},{'p3',GH..'chaposcripts/vACS/main/v3_list.json',convertPlaces}}
AC.BUILT=[[
6822 1 -0.064 -0.196 0.115 0.0 30.0 0.0 1.00
12750 6 0.000 0.000 0.000 0.0 0.0 0.0 1.00
12751 1 -0.287 -0.147 0.101 0.0 30.0 0.0 1.00
12752 1 -0.067 -0.179 -0.014 0.0 30.0 0.0 1.00
12753 6 0.000 0.000 0.000 0.0 0.0 0.0 1.00
12770 1 0.175 -0.284 -0.027 0.0 0.0 0.0 0.35
12775 1 0.169 0.072 0.002 0.0 90.0 0.0 1.00
12797 2 0.358 -0.132 0.302 0.0 90.0 0.0 0.04
14015 1 0.095 -0.141 0.033 0.0 30.0 0.0 1.00
14090 1 -0.001 -0.431 -0.083 -180.0 90.0 0.0 0.25
14105 1 0.120 -0.126 -0.010 -180.0 0.0 0.0 1.00
14947 1 0.085 -0.226 0.001 90.0 0.0 -105.0 1.00
14948 1 0.085 -0.226 0.001 90.0 0.0 -105.0 1.00
15294 6 0.000 0.000 0.000 0.0 0.0 0.0 1.00
15647 1 0.555 -0.365 -0.291 0.0 -60.0 -180.0 1.00
15648 6 0.000 0.000 0.000 0.0 0.0 0.0 1.00
15649 6 0.000 0.000 0.000 0.0 0.0 0.0 1.00
19773 2 0.007 0.124 0.001 0.0 0.0 0.0 0.50
1000105 1 0.098 0.042 -0.010 0.0 90.0 0.0 1.00
1000531 1 -0.222 0.013 0.200 0.0 0.0 25.0 1.00
1000566 1 0.139 -0.414 -0.004 0.0 0.0 0.0 1.00
1000691 1 0.113 0.046 -0.008 0.0 0.0 0.0 1.00
1001050 1 0.100 -0.299 -0.010 -180.0 0.0 0.0 1.00
1001069 1 0.481 0.010 0.320 0.0 0.0 0.0 1.00
1002938 6 0.024 0.019 0.475 0.0 -90.0 0.0 1.00
1002975 1 0.498 0.000 0.351 0.0 0.0 0.0 1.00
1002998 1 0.080 -0.222 -0.010 -180.0 0.0 0.0 1.00
1003205 1 0.032 -0.032 0.008 -180.0 70.0 90.0 1.00
1003206 2 0.070 0.030 -0.000 0.0 0.0 0.0 1.00
1003207 1 0.270 0.020 0.000 0.0 0.0 0.0 1.00
1003208 1 0.070 0.040 -0.010 0.0 0.0 0.0 1.00
1003209 2 0.094 0.077 -0.001 0.0 0.0 0.0 1.00
1003210 1 0.100 -0.186 -0.010 -180.0 0.0 0.0 1.00
1003212 2 0.020 0.060 0.000 0.0 0.0 0.0 1.00
1003213 1 0.100 0.240 0.000 0.0 0.0 0.0 1.00
1003215 10 -0.028 0.087 0.001 -180.0 0.2 176.4 1.00
1003216 10 0.029 0.114 0.000 -180.0 0.2 176.4 1.00
1003219 6 0.060 0.020 0.464 0.0 -90.0 0.0 1.00
1003224 1 0.502 -0.005 -0.253 0.0 0.0 0.0 1.00
1003225 2 0.260 0.000 0.000 0.0 0.0 0.0 1.00
1003226 2 0.260 -0.007 0.003 0.0 0.0 0.0 1.00
1003227 5 0.297 0.020 0.000 0.0 0.0 -180.0 1.00
1003228 2 0.420 0.000 0.000 0.0 0.0 0.0 1.00
1003229 1 0.120 -0.080 0.000 -180.0 0.0 0.0 1.00
1003231 1 0.120 -0.287 -0.010 0.0 0.0 -90.0 1.00
1003233 1 0.101 -0.129 -0.012 0.0 0.0 0.0 1.00
1003234 1 0.500 0.000 0.350 0.0 0.0 0.0 1.00
1003235 1 0.075 -0.299 -0.010 -180.0 0.0 0.0 1.00
1003236 1 0.080 -0.239 -0.010 0.0 0.0 0.0 1.00
1003284 2 0.050 0.084 0.003 0.0 0.0 0.0 1.00
1003285 2 0.080 0.020 0.000 0.0 0.0 0.0 1.00
1003288 6 0.060 0.020 0.179 0.0 -90.0 0.0 1.00
1003291 1 -0.008 -0.158 -0.008 0.0 30.0 -180.0 1.00
1003294 3 0.113 -0.005 0.021 -0.1 48.3 177.5 1.00
1003297 9 -0.044 0.137 -0.001 -180.0 0.2 176.4 1.00
1003300 17 -0.040 0.060 0.000 0.0 0.0 0.0 1.00
1003303 13 0.130 0.000 0.000 -90.0 0.0 -180.0 1.00
1003306 2 0.090 0.020 0.000 0.0 0.0 0.0 1.00
1003310 1 -0.100 -0.126 -0.010 -180.0 0.0 0.0 1.00
1003313 1 0.040 0.040 -0.010 0.0 0.0 0.0 1.00
1003316 1 0.322 -0.021 -0.189 0.0 0.0 0.0 1.00
1003319 14 0.120 0.000 0.000 0.0 0.0 -180.0 1.00
1003322 9 -0.114 0.082 0.001 -180.0 0.2 176.4 1.00
1003325 6 0.046 0.020 0.202 0.0 -90.0 0.0 1.00
1003328 1 0.107 -0.242 -0.010 0.0 0.0 0.0 1.00
1003331 5 0.261 0.020 0.000 0.0 0.0 -180.0 1.00
1003334 2 0.280 0.030 0.000 0.0 0.0 0.0 1.00
1003337 1 -0.220 0.036 0.069 0.0 0.0 0.0 1.00
1003340 17 -0.040 0.077 0.000 0.0 0.0 0.0 1.00
1003341 1 0.100 -0.196 -0.010 -180.0 0.0 0.0 1.00
1003342 1 0.100 -0.248 -0.010 -180.0 0.0 0.0 1.00
1003345 1 0.080 0.040 -0.010 0.0 0.0 0.0 1.00
1003346 1 0.080 0.040 -0.010 0.0 0.0 0.0 1.00
1003407 10 -0.080 0.093 0.000 -180.0 0.2 176.4 1.00
1003408 1 0.110 -0.223 -0.010 0.0 0.0 0.0 1.00
1003409 14 0.200 0.000 0.000 90.0 0.0 -180.0 1.00
1003410 2 0.080 0.000 0.000 0.0 0.0 0.0 1.00
1003411 6 0.060 0.020 0.235 0.0 -90.0 0.0 1.00
1003412 1 0.050 -0.202 -0.010 0.0 0.0 0.0 1.00
1003416 6 0.025 0.020 0.000 0.0 -90.0 0.0 1.00
1003417 1 0.107 -0.293 -0.010 -180.0 0.0 0.0 1.00
1003419 2 0.520 0.000 0.000 0.0 0.0 0.0 1.00
1003422 2 0.280 -0.000 0.003 0.0 0.0 0.0 1.00
1003481 1 0.550 -0.020 0.420 0.0 0.0 0.0 1.00
1003484 1 0.200 0.170 0.070 0.0 0.0 0.0 1.00
1003487 6 -0.000 0.006 0.008 0.0 -90.0 0.0 1.00
1003490 13 0.220 0.000 0.000 -90.0 0.0 -180.0 1.00
1003493 6 0.058 0.017 0.149 0.0 -90.0 0.0 1.00
1003496 9 -0.096 0.118 -0.000 -180.0 0.2 176.4 1.00
1003499 1 0.104 -0.119 -0.048 0.0 30.0 0.0 1.00
1003502 9 -0.072 0.020 0.001 -180.0 0.2 176.4 1.00
1003505 5 0.502 -0.042 0.000 0.0 0.0 -148.0 0.75
1003508 2 0.230 -0.000 0.000 0.0 0.0 0.0 1.00
1003513 17 -0.010 0.060 0.000 0.0 0.0 0.0 1.00
1003516 1 0.278 0.020 -0.012 0.0 0.0 0.0 1.00
1003519 1 0.120 0.040 -0.010 0.0 0.0 0.0 1.00
1003522 2 0.150 0.020 -0.000 0.0 0.0 0.0 1.00
1003528 1 -0.011 -0.241 -0.031 0.0 0.0 0.0 1.00
1003531 5 0.134 0.020 0.000 0.0 0.0 -180.0 1.00
1003534 6 0.284 0.010 0.014 0.0 0.0 -180.0 1.00
1003540 1 0.120 -0.107 -0.010 0.0 0.0 0.0 1.00
1003542 2 0.215 -0.001 0.012 0.0 0.0 0.0 1.00
1003544 2 0.340 0.000 0.000 0.0 0.0 0.0 1.00
1003623 17 -0.049 0.091 0.000 0.0 0.0 0.0 1.00
1003624 2 0.080 0.020 0.000 0.0 0.0 0.0 1.00
1003625 2 0.150 0.000 0.000 0.0 0.0 0.0 1.00
1003626 1 0.100 -0.201 -0.010 0.0 0.0 0.0 1.00
1003627 2 1.620 0.000 0.000 0.0 0.0 0.0 1.00
1003630 9 -0.047 0.103 -0.002 -180.0 0.2 176.4 1.00
1003633 1 0.160 0.145 -0.010 0.0 0.0 0.0 1.00
1003636 4 0.067 0.001 -0.068 1.5 -12.2 178.1 1.00
1003639 2 0.092 0.030 0.000 0.0 0.0 0.0 1.00
1003642 1 -0.100 0.050 0.000 -180.0 0.0 0.0 1.00
1003645 14 0.159 -0.017 0.089 -0.4 -48.0 176.9 1.00
1003650 1 -0.270 -0.030 0.000 -180.0 0.0 0.0 1.00
1003653 17 -0.058 0.043 0.000 0.0 0.0 0.0 1.00
1003656 6 0.060 0.007 0.031 0.0 -90.0 0.0 1.00
1003665 6 0.018 -0.008 0.192 0.0 -90.0 0.0 1.00
1003668 6 0.059 0.020 0.152 0.0 -90.0 0.0 1.00
1003671 1 0.100 -0.198 -0.010 0.0 0.0 0.0 1.00
1003674 9 -0.065 0.093 0.001 -180.0 0.2 176.4 1.00
1003677 2 0.150 0.010 0.000 0.0 0.0 0.0 1.00
1003680 17 -0.048 0.091 -0.000 0.0 0.0 0.0 1.00
1003682 17 -0.090 0.050 0.000 0.0 0.0 0.0 1.00
1003683 5 0.412 0.020 0.000 -90.0 0.0 -180.0 1.00
1003684 1 0.050 -0.318 -0.010 0.0 0.0 0.0 1.00
1003685 1 0.000 -0.380 -0.010 0.0 0.0 0.0 1.00
1003686 2 0.113 0.004 -0.000 0.0 0.0 0.0 1.00
1003689 2 0.100 0.000 0.000 0.0 0.0 0.0 1.00
1003691 1 0.050 -0.307 -0.010 0.0 0.0 0.0 1.00
1003692 1 0.080 -0.299 -0.010 0.0 0.0 0.0 1.00
1003703 1 0.120 0.420 0.000 0.0 0.0 0.0 1.00
1003704 2 0.360 0.000 0.000 0.0 0.0 0.0 1.00
1003705 2 0.310 0.000 0.000 0.0 0.0 0.0 1.00
1003706 5 0.268 -0.061 -0.000 0.0 0.0 -180.0 1.00
1003709 1 0.432 0.049 0.399 0.0 0.0 0.0 1.00
1003710 1 0.500 0.000 0.350 0.0 0.0 0.0 1.00
1003711 1 0.500 0.000 0.350 0.0 0.0 0.0 1.00
1003712 1 0.500 0.000 0.350 0.0 0.0 0.0 1.00
1003743 17 -0.031 0.132 0.000 0.0 0.0 0.0 1.00
1003748 9 -0.049 0.104 0.001 -180.0 0.2 176.4 1.00
1003751 2 0.242 -0.016 0.000 0.0 0.0 0.0 1.00
1003754 1 -0.150 -0.200 0.000 0.0 0.0 0.0 1.00
1003757 1 0.280 0.020 0.000 0.0 0.0 0.0 1.00
1003760 14 0.130 0.000 0.000 0.0 0.0 -180.0 1.00
1003764 1 -0.220 -0.080 0.000 0.0 0.0 0.0 1.00
1003767 1 0.064 0.038 -0.016 0.0 0.0 0.0 1.00
1003770 1 -0.170 0.020 -0.010 0.0 0.0 0.0 1.00
1003773 1 0.050 0.050 0.000 0.0 0.0 -180.0 1.00
1003776 1 0.080 0.040 0.000 0.0 0.0 0.0 1.00
1003779 1 0.060 0.040 -0.010 0.0 0.0 -180.0 1.00
1003782 2 0.110 0.020 0.000 0.0 0.0 0.0 1.00
1003785 9 -0.025 0.122 -0.002 -180.0 0.2 176.4 1.00
1003788 1 -0.100 -0.150 -0.010 -180.0 0.0 0.0 1.00
1003791 6 0.000 0.000 0.000 0.0 0.0 0.0 1.00
1003794 9 -0.023 0.126 -0.000 -180.0 0.2 176.4 1.00
1003797 1 0.220 -0.224 -0.010 -180.0 0.0 -180.0 1.00
1003800 4 0.034 0.005 -0.083 1.5 -12.2 178.1 1.00
1003803 13 0.130 -0.000 0.065 0.0 0.0 -180.0 1.00
1003806 6 0.053 0.020 0.147 0.0 -90.0 0.0 1.00
1003809 1 -0.004 0.237 -0.001 0.0 0.0 0.0 1.00
1003812 1 0.060 0.040 -0.010 0.0 0.0 -180.0 1.00
1003815 2 0.094 0.028 0.000 0.0 0.0 0.0 1.00
1003819 5 0.245 -0.004 -0.010 0.0 0.0 -180.0 1.00
1003822 2 0.260 0.000 0.000 0.0 0.0 0.0 1.00
1003823 6 0.060 0.021 0.305 0.0 -90.0 0.0 1.00
1003826 2 0.280 0.000 -0.006 0.0 0.0 0.0 1.00
1003829 2 0.204 0.000 -0.000 0.0 0.0 0.0 1.00
1003832 1 -0.110 0.040 0.205 0.0 0.0 0.0 1.00
1003833 5 0.070 0.007 0.000 0.0 0.0 0.0 1.00
1003837 2 0.200 0.000 0.000 0.0 0.0 0.0 1.00
1003838 2 0.200 0.000 0.000 0.0 0.0 0.0 1.00
1003839 2 0.200 0.000 0.000 0.0 0.0 0.0 1.00
1003842 1 -0.200 0.030 0.200 0.0 0.0 0.0 1.00
1003955 2 0.050 0.110 0.000 0.0 0.0 0.0 1.00
1003956 6 0.062 0.020 0.335 -90.0 0.0 -180.0 1.00
1003957 17 -0.040 0.044 0.000 0.0 0.0 0.0 1.00
1003958 4 -0.007 0.006 -0.066 1.5 -12.2 178.1 1.00
1003959 3 -0.007 0.006 0.066 -1.6 12.3 178.3 1.00
1003960 1 0.103 -0.244 -0.010 -180.0 0.0 0.0 1.00
1003961 1 -0.143 0.030 -0.010 0.0 0.0 0.0 1.00
1003962 1 0.089 0.026 -0.008 0.0 0.0 0.0 1.00
1003963 9 -0.053 0.121 0.002 -180.0 0.2 176.4 1.00
1003966 3 0.018 0.007 0.090 -1.6 12.3 178.3 1.00
1003969 1 0.080 0.040 -0.010 0.0 0.0 0.0 1.00
1003972 9 0.067 0.052 0.000 -180.0 0.2 176.4 1.00
1003977 1 -0.200 0.020 0.220 0.0 0.0 0.0 1.00
1003980 8 0.022 -0.006 0.138 -180.0 0.0 -90.0 1.00
1003983 17 -0.175 0.084 0.000 0.0 0.0 0.0 1.00
1003986 6 0.078 0.014 0.234 0.0 -90.0 0.0 1.00
1003990 2 0.078 0.078 0.000 0.0 0.0 0.0 1.00
1004021 2 0.260 0.000 0.000 0.0 0.0 0.0 1.00
1004024 1 0.200 -0.100 0.000 0.0 0.0 0.0 1.00
1004025 2 0.107 -0.000 0.000 0.0 0.0 0.0 1.00
1004027 2 0.300 0.000 0.000 0.0 0.0 0.0 1.00
1004194 1 0.345 -0.017 0.201 0.0 0.0 0.0 1.00
1004195 1 0.019 -0.245 -0.010 0.0 0.0 0.0 1.00
1004215 1 0.334 -0.014 0.218 0.0 0.0 0.0 1.00
1004216 1 0.052 0.063 -0.010 0.0 0.0 0.0 1.00
1004490 2 0.143 0.004 0.000 0.0 0.0 0.0 1.00
1004493 14 0.157 -0.006 -0.006 0.0 0.0 -180.0 1.00
1004498 1 0.212 0.020 0.000 0.0 0.0 0.0 1.00
1004505 1 0.121 0.036 -0.010 0.0 0.0 0.0 1.00
1004511 9 -0.033 0.064 0.029 -180.0 0.2 176.4 1.00
1004514 2 0.280 0.000 0.000 0.0 0.0 0.0 1.00
1004515 17 0.046 0.048 0.000 0.0 0.0 0.0 1.00
1004516 1 0.318 0.049 0.001 0.0 0.0 0.0 1.00
1004517 1 -0.288 0.013 -0.024 0.0 0.0 0.0 1.00
1004522 2 0.135 0.008 -0.002 0.0 0.0 0.0 1.00
1004525 14 0.120 0.000 -0.006 0.0 0.0 -180.0 1.00
1004528 17 0.008 0.031 0.000 0.0 0.0 0.0 1.00
1004531 3 0.013 0.006 0.023 -0.1 48.3 177.5 1.00
1004534 1 0.110 -0.201 -0.010 0.0 0.0 0.0 1.00
1004537 5 0.253 0.020 0.000 0.0 0.0 -180.0 1.00
1004540 1 0.055 0.041 -0.010 0.0 0.0 0.0 1.00
1004543 6 0.060 0.020 0.410 0.0 -90.0 0.0 1.00
1004546 9 -0.056 0.125 -0.002 -180.0 0.2 176.4 1.00
1004551 2 0.121 0.017 0.014 0.0 0.0 0.0 1.00
1004554 14 0.120 0.000 -0.006 0.0 0.0 -180.0 1.00
1004557 17 0.001 0.031 0.000 0.0 0.0 0.0 1.00
1004560 3 0.013 0.006 0.023 -0.1 48.3 177.5 1.00
1004563 1 0.110 -0.202 -0.010 0.0 0.0 0.0 1.00
1004566 5 0.253 0.020 0.000 0.0 0.0 -180.0 1.00
1004569 1 0.055 0.041 -0.010 0.0 0.0 0.0 1.00
1004572 6 0.060 0.020 0.410 0.0 -90.0 0.0 1.00
1004575 9 -0.056 0.125 -0.002 -180.0 0.2 176.4 1.00
1004577 2 0.270 0.000 0.000 0.0 0.0 0.0 1.00
1004579 2 0.270 0.000 0.000 0.0 0.0 0.0 1.00
1004580 1 0.080 -0.253 -0.010 -180.0 0.0 0.0 1.00
1004581 1 0.080 -0.253 -0.010 -180.0 0.0 0.0 1.00
1004582 1 0.080 -0.253 -0.010 -180.0 0.0 0.0 1.00
1004583 1 0.080 -0.253 -0.010 -180.0 0.0 0.0 1.00
1004584 1 0.080 -0.253 -0.010 -180.0 0.0 0.0 1.00
1004592 1 0.107 -0.154 -0.037 -180.0 -25.0 0.0 1.00
1004593 1 0.107 -0.154 -0.037 -180.0 -25.0 0.0 1.00
1004594 1 0.107 -0.154 -0.037 -180.0 -25.0 0.0 1.00
1004595 1 0.107 -0.154 -0.037 -180.0 -25.0 0.0 1.00
1004596 1 0.107 -0.154 -0.037 -180.0 -25.0 0.0 1.00
1004597 1 0.107 -0.154 -0.037 -180.0 -25.0 0.0 1.00
1004605 6 0.255 0.020 0.124 -90.0 0.0 -180.0 1.00
1004606 6 0.255 0.020 0.124 -90.0 0.0 -180.0 1.00
1004607 6 0.255 0.020 0.124 -90.0 0.0 -180.0 1.00
1004608 6 0.255 0.020 0.124 -90.0 0.0 -180.0 1.00
1004609 6 0.255 0.020 0.124 -90.0 0.0 -180.0 1.00
1004610 6 0.255 0.020 0.124 -90.0 0.0 -180.0 1.00
1004611 6 0.255 0.020 0.124 -90.0 0.0 -180.0 1.00
1004612 2 0.040 0.060 0.000 0.0 0.0 0.0 1.00
1004613 2 0.040 0.060 0.000 0.0 0.0 0.0 1.00
1004614 2 0.040 0.060 0.000 0.0 0.0 0.0 1.00
1004615 2 0.040 0.060 0.000 0.0 0.0 0.0 1.00
1004616 2 0.040 0.060 0.000 0.0 0.0 0.0 1.00
1004617 2 0.040 0.060 0.000 0.0 0.0 0.0 1.00
1004618 1 0.010 -0.160 -0.010 0.0 0.0 0.0 1.00
1004619 1 0.010 -0.160 -0.010 0.0 0.0 0.0 1.00
1004620 1 0.010 -0.160 -0.010 0.0 0.0 0.0 1.00
1004621 1 0.010 -0.160 -0.010 0.0 0.0 0.0 1.00
1004622 1 0.010 -0.160 -0.010 0.0 0.0 0.0 1.00
1004623 1 0.010 -0.160 -0.010 0.0 0.0 0.0 1.00
1004624 1 0.116 -0.251 -0.010 0.0 0.0 0.0 1.00
1004625 1 0.116 -0.251 -0.010 0.0 0.0 0.0 1.00
1004626 1 0.116 -0.251 -0.010 0.0 0.0 0.0 1.00
1004627 1 0.116 -0.251 -0.010 0.0 0.0 0.0 1.00
1004628 1 0.116 -0.251 -0.010 0.0 0.0 0.0 1.00
1004629 1 0.116 -0.251 -0.010 0.0 0.0 0.0 1.00
1004630 1 0.055 -0.317 -0.010 0.0 0.0 0.0 1.00
1004631 2 0.010 0.085 0.000 0.0 0.0 0.0 1.00
1004632 1 0.104 -0.191 -0.010 0.0 0.0 0.0 1.00
1004633 6 0.293 0.026 0.007 0.0 0.0 -180.0 1.00
1004634 1 0.100 -0.220 -0.010 0.0 0.0 0.0 1.00
1004635 2 0.080 0.030 0.000 0.0 0.0 0.0 1.00
1004636 2 0.063 0.082 0.000 0.0 0.0 0.0 1.00
1004643 1 0.099 -0.113 -0.001 0.0 0.0 0.0 1.00
1004644 1 0.099 -0.113 -0.001 0.0 0.0 0.0 1.00
1004645 1 0.099 -0.113 -0.001 0.0 0.0 0.0 1.00
1004646 1 0.099 -0.113 -0.001 0.0 0.0 0.0 1.00
1004647 1 0.099 -0.113 -0.001 0.0 0.0 0.0 1.00
1004648 1 0.099 -0.113 -0.001 0.0 0.0 0.0 1.00
1004649 1 0.099 -0.113 -0.001 0.0 0.0 0.0 1.00
1004688 14 0.196 0.020 0.005 0.0 0.0 -180.0 1.00
1004702 1 0.080 -0.253 -0.010 -180.0 0.0 0.0 1.00
1004745 2 0.030 0.120 0.000 0.0 0.0 0.0 1.00
1004746 2 0.030 0.120 0.000 0.0 0.0 0.0 1.00
]]
AC.SAMP=[[
18891 18905 band 2 0.121 -0.004 0.001 -89.5 -5.4 -90.3 1.05 1 0.96|Бандана на голову
18906 18910 band 2 0.09 0.019 -0.005 94 -171.8 86.1 1.31 1.25 1.31|Бандана
18911 18920 mask 2 0.052 0.015 -0.004 -87.5 2.2 -95.2 1.12 1 1.03|Бандана на лицо
18921 18925 hat 2 0.119 -0.006 -0.001 0.2 -5.7 -8.8 1.21 1.04 1.2|Берет
18926 18935 hat 2 0.117 0.002 -0.006 0.8 -3.2 2.4 1.02 1.05 1|Кепка
18936 18938 helmet -|Шлем
18939 18943 hat -|Кепка назад
18944 18946 hat -|Соломенная шляпа
18947 18951 hat 2 0.118 0.003 0 0 0 0 1 1 1|Котелок
18952 18952 helmet 2 0.067 0.015 -0.003 0 0 0 1.36 1.06 1.15|Боксёрский шлем
18953 18954 hat 2 0.098 0.016 0.004 2 2 -17.8 1 1.04 1.15|Тёплая шапка
18955 18959 hat 2 0.086 0.019 0.001 8.5 89.9 81.1 0.95 1.12 1|Кепка на глаза
18960 18960 hat -|Кепка с поднятым козырьком
18961 18961 hat -|Кепка дальнобойщика
18962 18962 hat -|Ковбойская шляпа чёрная
18963 18963 mask 2 0.049 0.021 -0.004 87.3 80.9 0 1.23 1.1 1.04|Маска CJ
18964 18966 hat 2 0.112 0.018 0 85.4 120.3 4.5 1.16 1.13 1|Шапка-подшлемник
18967 18969 hat 2 0.113 0.013 0.001 0 90 93.7 1 1 1|Панама
18970 18970 hat 2 0.088 0.027 0 0 90 91.8 1.04 1.09 1|Тигровая шляпа
18971 18973 hat 2 0.088 0.027 0 0 90 91.8 1.04 1.09 1|Модная шляпа
18974 18974 mask -|Маска Зорро
18975 18975 hair -|Волосы
18645 18645 helmet 2 0.07 0.01 0.001 88.6 91.1 0 1.03 1.02 1|Мотошлем 1
18976 18976 helmet 2 0.07 0.01 0.001 88.6 91.1 0 1.03 1.02 1|Мотошлем 2
18977 18977 helmet 2 0.07 0.01 0.001 88.6 91.1 0 1.03 1.02 1|Мотошлем 3
18978 18978 helmet 2 0.07 0.01 0.001 88.6 91.1 0 1.03 1.02 1|Мотошлем 4
18979 18979 helmet 2 0.07 0.01 0.001 88.6 91.1 0 1.03 1.02 1|Мотошлем 5
19006 19035 glasses -|Очки
19036 19038 mask 2 0.076 0.045 -0.004 0 87.5 91.6 1 1.13 1.13|Хоккейная маска
19039 19053 watch 6 -0.019 -0.011 -0.023 51.2 70.5 142.8 1.1 1.1 1|Часы
19054 19058 back 1 0.129 -0.22 -0.001 0 87.4 0 0.26 0.22 0.28|Подарок на спину
19064 19066 hat 2 0.122 0.003 0 91.5 96.9 2.7 0.89 1.17 1|Шапка Санты
19067 19069 hat 2 0.124 -0.001 0.002 0 90 95.9 1.14 1.09 1|Вязаная шапка
19085 19085 mask 2 0.055 0.025 -0.007 95.8 82.1 -8.9 1.04 1.14 1|Повязка на глаз
19090 19092 hat 2 0.3 -0.042 0.009 0 8.5 171.8 0.54 0.63 0.58|Шапка с помпоном
18638 18638 helmet 2 0.12 0.018 -0.009 5.3 -3.1 -3.2 1 1.08 1.02|Каска строителя 1
19093 19093 helmet 2 0.074 -0.008 0 0 0 0 1.05 1.15 1.24|Каска строителя 2
19160 19160 helmet 2 0.074 -0.008 0 0 0 0 1.05 1.15 1.24|Каска строителя 3
18639 18639 hat -|Чёрная шляпа
19094 19094 hat 2 0.105 0.003 0.001 11.6 -2.3 9.2 0.7 0.73 0.67|Шапка-бургер
19095 19098 hat 2 0.124 -0.008 -0.007 0 0.9 -9 1.02 1.18 1.13|Ковбойская шляпа
18636 18636 hat 2 0.131 0.028 0.006 -6.1 87.5 98 1.11 1.07 1.05|Кепка полицейского
19099 19100 hat 2 0.128 -0.01 -0.007 0 0 -11.1 1.05 1.18 1.07|Шляпа шерифа
19161 19162 hat 2 0.041 0.001 0.001 0 0 -20 1.08 1.17 1.22|Фуражка полиции
19520 19520 hat 2 0.146 -0.012 -0.003 0 0 0 1 1.17 1.15|Фуражка пилота
19521 19521 hat 2 0.146 -0.012 -0.003 0 0 0 1 1.17 1.15|Фуражка полицейского
19101 19112 helmet 2 0.122 -0.002 -0.003 -177.6 177.8 169.9 1.12 1.09 1.2|Армейская каска
19113 19115 helmet 2 0.122 -0.002 -0.003 -177.6 177.8 169.9 1.12 1.09 1.2|Смешная каска
19116 19120 helmet 2 0.122 -0.002 -0.003 -177.6 177.8 169.9 1.12 1.09 1.2|Каска
19141 19141 helmet 2 0.092 0.004 0 0 0 0 1.04 1.09 1.1|Шлем SWAT чёрный
19514 19514 helmet 2 0.092 0.004 0 0 0 0 1.04 1.09 1.1|Шлем SWAT серый
19200 19200 helmet 2 0.097 0.019 0 0 0 0 1 1 1|Шлем полиции
19136 19136 hat 2 0.082 0.003 -0.003 0 0 0 1.13 1.14 1.25|Шляпа с волосами
19137 19137 helmet 2 0.096 0.016 0.001 0 -2.1 7.7 1.06 1.19 1.24|Голова петуха
19138 19140 glasses -|Полицейские очки
19163 19163 mask -|Кожаная маска
18640 18640 mask 2 -0.043 0.083 -0.003 0 0 146.8 0.24 0.19 0.23|Борода 1
19077 19077 mask 18 0.064 0.034 -0.002 0 0 86.2 0.33 0.6 0.63|Борода 2
19517 19517 mask 18 0.064 0.034 -0.002 0 0 86.2 0.33 0.6 0.63|Борода 3
19519 19519 hair 2 0.057 -0.001 0.009 0 1.4 -8.7 1 0.95 0.94|Парик 1
19274 19274 hair 2 0.119 0 0 0 0 31.5 1 1 1|Парик 2
19314 19314 horns 2 0.087 0.001 -0.002 0 0 -83.2 0.71 0.6 0.32|Рога быка
19320 19320 helmet 2 0.157 -0.004 0 0 89.8 0 0.66 0.63 0.72|Тыква на голову
19330 19330 helmet 2 0.142 -0.032 0 0 0 0 0.83 0.81 0.86|Каска пожарного жёлтая
19331 19331 helmet 2 0.142 -0.032 0 0 0 0 0.83 0.81 0.86|Каска пожарного чёрная
19346 19346 hat 2 0.153 -0.027 0.003 95.7 68.8 -104.9 2.34 0.96 1.64|Хот-дог на голову
19349 19349 glasses 2 0.081 0.104 0.033 108 -2 -86.6 0.77 0.73 1|Монокль
19350 19350 mask 2 0.006 0.125 0.003 -179.6 -0.9 -79.8 1 1 1|Усы 1
19351 19351 mask 2 0.003 0.114 -0.003 -179.6 -0.9 -80.2 1 1 1|Усы 2
19352 19352 hat 2 0.11 -0.003 -0.004 -78.3 113.1 -13.8 1.04 1.1 1|Цилиндр 1
19487 19487 hat 2 0.11 -0.003 -0.004 -78.3 113.1 -13.8 1.04 1.1 1|Цилиндр 2
19421 19424 phones 2 0.057 0.004 0.002 -90.6 -175.3 92.6 1.02 1 1|Наушники
19469 19469 scarf 17 0.033 0.055 -0.029 -178.3 173.6 165.8 0.97 1.52 1.38|Шарф на шею
19472 19472 mask 2 -0.024 0.127 0.004 0 92.5 91.1 0.96 1.16 1.09|Противогаз
19528 19528 hat 2 0.141 -0.006 0.05 0 0 -9.8 1 1.09 1.08|Шляпа волшебника
19553 19553 hat 2 0.122 -0.014 0 0 -7.8 -32.6 1.13 1.28 1.18|Шляпа фермера
19554 19554 hat 2 0.115 -0.004 0.005 0.4 -3.7 -0.4 1.11 1.25 1.3|Шапка бини
19557 19557 mask 2 0.096 0.058 0 0 0 -11.7 1 0.6 0.96|Маска карнавальная
19558 19558 hat 2 0.134 0.028 -0.002 0 0 -6.6 1.02 1.01 1.02|Кепка пиццерии
11704 11704 mask 2 0.071 0.093 -0.005 90.6 75.5 87.2 0.34 0.71 0.43|Маска дьявола
19197 19197 halo 2 0.21 0 0 0 84.5 0 0.27 0.27 0|Нимб
19142 19142 vest 1 0.068 0.056 0.002 0 -2.2 -4.8 1.06 1.35 1.11|Бронежилет SWAT чёрный
19515 19515 vest 1 0.088 0.065 0.002 0 -2.6 -5.7 0.94 1.22 0.9|Бронежилет SWAT серый
19904 19904 vest 1 0.067 0.062 -0.011 2 89 177.5 1 1.15 1|Жилет рабочего
19347 19347 badge 1 0.175 0.145 0.079 -76 19.8 55.1 1 1 1.66|Значок шерифа
19776 19776 badge 1 0.089 0.182 0.097 -70.9 16.5 -92.2 1.52 1.49 1|Бейдж ФБР
11712 11712 badge 1 0.167 0.161 0 84.8 67.5 -176.8 1.29 0.95 0.61|Крест на грудь
19623 19623 badge 1 0.185 0.174 0 79.8 68.7 97.8 0.62 0.72 0.59|Фотоаппарат на грудь
19078 19078 pet 1 0.284 -0.061 0.144 11 0 0 0.58 0.65 0.62|Попугай на плечо 1
19079 19079 pet 1 0.284 -0.061 0.144 11 0 0 0.58 0.65 0.62|Попугай на плечо 2
19315 19315 pet 1 0.212 0.1 -0.163 87.7 81 1.9 1 1 1|Олень на плечо
19559 19559 back 1 0.172 -0.067 -0.009 0 89.3 0 0.97 0.96 0.84|Рюкзак туриста
18637 18637 back 1 0.121 -0.026 0.1 90.5 0 -99.2 0.79 0.75 1|Щит полиции на спину
19317 19317 back 1 0.047 -0.105 0.003 -0 52.4 1.4 0.74 1 0.82|Гитара красная на спину
19318 19318 back 1 0.047 -0.105 0.003 -0 52.4 1.4 0.74 1 0.82|Гитара белая на спину
19319 19319 back 1 0.047 -0.105 0.003 -0 52.4 1.4 0.74 1 0.82|Гитара чёрная на спину
18632 18632 back 1 0.365 -0.131 0.193 -176.1 126.3 2.2 1.08 1.56 0.65|Удочка на спину
18633 18633 back 1 -0.038 -0.123 0.007 2.2 18.1 -90 1 1 1|Балонный ключ на спину
18634 18634 back 1 -0.066 -0.113 0.055 -2 24.3 -91 1 1 1|Лом на спину
18635 18635 back 1 0.012 -0.167 0.189 0 126.1 0 1.67 1.34 1.52|Молоток на спину
18890 18890 back 1 -0.054 -0.026 0.06 0 -65.3 -176.8 0.98 1 0.47|Грабли на спину
19581 19581 back 1 0.318 -0.103 -0.158 -88.2 -2 -61.7 0.79 0.8 0.74|Сковорода на спину
19590 19590 back 1 0.283 -0.116 0.107 1.6 151.6 92.5 0.96 0.88 0.72|Меч на спину
19591 19591 back 1 0.002 -0.117 -0.065 0.4 70.8 -0.3 0.65 1 0.89|Веер на спину
19631 19631 back 1 0.067 -0.128 -0.005 -1.8 -28.2 91.3 1 0.8 1|Кувалда на спину
19878 19878 back 1 0.096 -0.141 -0.013 -90.7 -1.5 -158.2 0.76 0.76 0.76|Скейт на спину
19630 19630 back 1 0.092 -0.118 -0.041 0 149.4 0 1.92 3.26 1.61|Рыба на спину
19944 19944 back 1 -0.048 -0.097 -0.008 93.2 0 -54.5 0.73 0.74 0.76|Мешок на спину
19086 19086 back 1 0.356 -0.13 0.033 0 156.9 0 0.67 0.62 0.64|Пила на спину
19624 19624 bag 5 0.074 0.031 0.017 0 -90 0 1 1 1|Чемодан
19921 19921 bag 5 0.089 0.037 -0.016 65.7 2.7 -82.3 0.81 0.79 0.72|Ящик с инструментами
]]
local function sane(v)
if v[1]<1 or v[1]>18 then return false end
for i=2,10 do if v[i]~=v[i]or abs(v[i])>(i<5 and 10 or i<8 and 100000 or 100)then return false end end
local n=0
for i=8,10 do if v[i]<0 then return false elseif v[i]>0.001 then n=n+1 end end
return n>=2
end
local pedVt,carVt=0,0
local function valid(id)
id=base(id)
if id>=NEW then return isNew(id-NEW)end
local p=info(id)
local vt=ptr(p)and u32at(p)or 0
return ptr(vt)and vt~=pedVt and vt~=carVt and(AC.seen[id]~=nil or not isModelInCdimage or isModelInCdimage(id))
end
local db,places,fams,have,stock,multi,auto={},{},{},{},{},{},{}
local COLORS={{'черн',24,24,26},{'красн',255,45,45},{'синий',60,100,255},{'синяя',60,100,255},{'синее',60,100,255},{'голуб',110,200,255},{'зелен',60,210,80},{'желт',255,220,50},
{'оранж',255,145,35},{'фиолет',155,70,235},{'розов',255,120,200},{'бирюз',50,225,205},{'белый',255,255,255},{'белая',255,255,255},{'белое',255,255,255}}
function AC.rgb(r,g,b)return bit.tobit(0xFF000000+floor(b)*65536+floor(g)*256+floor(r))end
local function variant(key,low)
local k=7
for i=1,#low do k=(k*31+low:byte(i))%197 end
while db[(k+1)*VB+key]do k=(k+1)%197 end
return(k+1)*VB+key
end
local function loadDb()
local data,n=loadCat(),0
coroutine.yield()
db,places,fams,have,multi,auto={},{},{},{},{},{}
local items,vars,placed={},{},{}
for k,l in pairs(data)do have[k]=#l>100 end
for _,line in ipairs(data.names or{})do
local id,how,slot,born,name=line:match('^(%d+)\t(%a?)\t(%d+)\t(%d+)\t(.*)$')
id,slot=tonumber(id),tonumber(slot)
if id and not lower(name):find('для охранник',1,true)then
local key=id
if how=='A'then key=isNew(id-SHIFT)and NEW+id-SHIFT or nil end
local d,low=key and db[key],lower(plain(name))
items[low]=items[low]or{name=plain(name),slot=slot,born=tonumber(born),samp=how=='N'}
if key and not d then db[key]={name=name,slot=slot,born=tonumber(born),samp=how=='N'}
elseif d and d.name~=name then
if slot~=d.slot and(slot==6 or slot==7)and(d.slot==6 or d.slot==7)then d.twin=true end
if plain(d.name)==plain(name)then d.name,d.q=plain(name),true
else
d.more,d.alt=(d.more or'')..' '..name,d.alt or{}
d.alt[low]=items[low]
end
end
end
n=n+1
if n%100==0 then coroutine.yield()end
end
AC.noNames=not have.names
for line in AC.SAMP:gmatch('[^\n]+')do
local a,b,kind,pos,name=line:match('^(%d+) (%d+) (%a+) ([^|]+)|(.+)$')
if a then
a,b=tonumber(a),tonumber(b)
local v=pos~='-'and nums(pos)or nil
if v then v[11],v[12]=0,0 end
for id=a,b do
stock[id]=v
if not db[id]then db[id]={name=a<b and name..' '..id-a+1 or name,slot=0,born=0,kind=kind}
else db[id].more=(db[id].more or'')..' '..name end
db[id].samp=true
end
end
end
for key,d in pairs(db)do
d.plain=lower(plain(d.name))
if d.q or plain(d.name)~=d.name then
d.fam=d.slot..' '..d.plain
fams[d.fam]=fams[d.fam]or{}
table.insert(fams[d.fam],key)
end
end
for _,l in pairs(fams)do table.sort(l)end
coroutine.yield()
for _,part in ipairs({'p1','p2','p3'})do
for _,line in ipairs(data[part]or{})do
local list,name=line:match('^(.-)\t(.*)$')
local v=nums(list or'')
if#v==12 then
local id,new=table.remove(v,1),table.remove(v,1)
local key=new==1 and NEW+id or id
local low=lower(plain(name))
if part=='p1'and not db[key]and items[low]and valid(key)then
local q=items[low]
db[key]={name=q.name,slot=q.slot,born=q.born,samp=q.samp,plain=low}
end
local d=db[key]
if d and sane(v)then
v[11],v[12]=0,0
if part=='p1'then placed[low]=true end
if part=='p1'and low~=d.plain and items[low]then
vars[key]=vars[key]or{}
if not vars[key][low]then vars[key][low]=v end
end
local old,fits=places[key],low==d.plain and 3 or 1
if not old or fits>old.fits then places[key]={v=v,fits=fits}end
end
end
n=n+1
if n%100==0 then coroutine.yield()end
end
end
for _,d in pairs(db)do d.was=d.alt end
local keys={}
for key,d in pairs(db)do if vars[key]or d.was and not d.twin then keys[#keys+1]=key end end
table.sort(keys)
for _,key in ipairs(keys)do
local d,p,l=db[key],places[key],{}
for low,v in pairs(vars[key]or{})do l[#l+1]={low,v}end
for low in pairs(not d.twin and d.was or{})do
if not(vars[key]and vars[key][low])and not placed[low]then l[#l+1]={low}end
end
table.sort(l,function(a,b)
local x,y=items[a[1]].born,items[b[1]].born
if x~=y then return x<y end
return a[1]<b[1]
end)
if l[1]and l[1][2]and not(p and p.fits==3)and(d.kind or placed[d.plain])then
local q=items[l[1][1]]
db[key]={name=q.name,slot=q.slot,born=q.born,samp=d.samp or q.samp,plain=l[1][1],more=(d.more or'')..' '..d.name}
places[key]={v=l[1][2],fits=3}
table.remove(l,1)
end
local group={key}
for _,o in ipairs(l)do
local q,id=items[o[1]],variant(key,o[1])
db[id]={name=q.name,slot=q.slot,born=q.born,samp=d.samp or q.samp,plain=o[1]}
places[id]=o[2]and{v=o[2],fits=3}or places[key]and{v=places[key].v,fits=1}or nil
multi[key]=true
group[#group+1]=id
end
local found={}
for _,id in ipairs(group)do
for _,c in ipairs(db[id].plain:find('о%-')and{}or COLORS)do if db[id].plain:find(c[1],1,true)then found[#found+1]={id,AC.rgb(c[2],c[3],c[4])};break end end
end
local mixed
for _,f in ipairs(found)do mixed=mixed or f[2]~=found[1][2]end
if mixed then for _,f in ipairs(found)do auto[f[1]]={f[2],f[2]}end end
end
coroutine.yield()
for line in AC.BUILT:gmatch('[^\n]+')do
local v=nums(line)
local key=table.remove(v,1)
v[9],v[10],v[11],v[12]=v[9]or v[8],v[10]or v[8],0,0
if not places[key]then places[key]={v=v,built=true}end
end
end
local need
function AC.fetchNames()
if AC.fetching or not AC.ready then return end
if not need then
need={}
for _,j in ipairs(JOBS)do
j.empty=not have[j[1]]
if j.empty or os.time()-C.cat>7*86400 then need[#need+1]=j end
end
end
local q=table.remove(need,1)
if not q then return end
os.remove(RAW)
local ok=pcall(downloadUrlToFile,q[2],RAW,function(_,status)
if(status==dlstatus.STATUS_ENDDOWNLOADDATA or status==dlstatus.STATUSEX_ENDDOWNLOAD)and AC.job==q and AC.fetching==1 then AC.fetching=2 end
end)
AC.fetching,AC.job,AC.fetchTill=1,q,os.clock()+60
if not ok then AC.fetched(nil)end
end
function AC.fetched(lines)
local q=AC.job
AC.fetching,AC.conv=nil,nil
os.remove(RAW)
if lines and#lines>100 then
local data,o=loadCat(),{}
data[q[1]]=lines
for _,j in ipairs(JOBS)do if data[j[1]]then o[#o+1]='== '..j[1]..'\n'..table.concat(data[j[1]],'\n')end end
writeFile(CAT,table.concat(o,'\n')..'\n')
AC.got=true
elseif q.empty then AC.fetchBad=true else AC.fetchOld=true end
if#need==0 and not AC.fetchBad and not AC.fetchOld then C.cat=os.time();dirty=true end
if AC.got and(#need==0 or q==JOBS[1]and q.empty)then AC.ready,AC.scanJob,AC.got=nil,nil,nil end
end
local function fetchTick()
if AC.fetching==2 then
AC.conv=AC.conv or coroutine.create(AC.job[3])
for _=1,6 do
local ok,r=coroutine.resume(AC.conv)
if not ok then print('[HirotoHelper] список аксессуаров: '..tostring(r))end
if not ok or coroutine.status(AC.conv)=='dead'then AC.fetched(ok and r or nil);return end
end
elseif AC.fetching==1 and os.clock()>AC.fetchTill then AC.fetched(nil)end
end
local SEEN,LEARN=HH.DIR..'acs_seen.txt',8
local seen,sent,counted={},{},{}
AC.seen,AC.via,AC.near=seen,{},{}
local function same(a,b)
if a[1]~=b[1]or a[11]~=b[11]or a[12]~=b[12]then return false end
for i=2,4 do if abs(a[i]-b[i])>0.006 then return false end end
for i=5,7 do if abs((a[i]-b[i]+180)%360-180)>1.5 then return false end end
for i=8,10 do if abs(a[i]-b[i])>0.02 then return false end end
return true
end
local function learn(id,v,own,via,pid)
if raw(id)<300 and id<NEW or raw(id)>200000 or not sane(v)then return end
if sent[id]and same(sent[id],v)then return end
AC.via[id]=via
if id>=NEW then AC.newVia=via end
local list,hit=seen[id],nil
if not list then list={};seen[id]=list end
for _,o in ipairs(list)do if same(o,v)then hit=o end end
counted[pid]=counted[pid]or{}
if hit and counted[pid][id]==hit then return end
if not hit then
hit={unpack(v,1,12)}
hit[13],hit[14]=0,0
if#list>=LEARN then
local k=1
for i,o in ipairs(list)do if o[14]<list[k][14]or o[14]==list[k][14]and o[13]<list[k][13]then k=i end end
list[k]=hit
else list[#list+1]=hit end
end
counted[pid][id]=hit
if hit[13]<9999 then hit[13]=hit[13]+1 end
if own then for _,o in ipairs(list)do o[14]=o==hit and 1 or 0 end end
AC.seenDirty=AC.seenDirty or os.clock()
end
local function known(id)
local list=seen[id]
if not list then return end
local best
for _,o in ipairs(list)do
if o[14]==1 then return o,true end
if not best or o[13]>best[13]then best=o end
end
return best,best[13]>=2
end
local function loadSeen()
for line in(readFile(SEEN)or''):gmatch('[^\r\n]+')do
local v=nums(line)
if#v==16 then
local id=table.remove(v,1)
local via=table.remove(v,15)==1 and'box'or'rpc'
if sane(v)then
AC.via[id]=via
if id>=NEW then AC.newVia=via end
seen[id]=seen[id]or{}
if#seen[id]<LEARN then table.insert(seen[id],v)end
end
end
end
end
function AC.saveSeen()
AC.seenDirty=nil
local keys,o={},{}
for id in pairs(seen)do keys[#keys+1]=id end
table.sort(keys)
for _,id in ipairs(keys)do
for _,v in ipairs(seen[id])do
o[#o+1]=string.format('%d %d %.4f %.4f %.4f %.2f %.2f %.2f %.5f %.5f %.5f %.0f %.0f %d %d %d',id,v[1],v[2],v[3],v[4],v[5]%360,v[6]%360,v[7]%360,
v[8],v[9],v[10],v[11],v[12],v[13],v[14],AC.via[id]=='box'and 1 or 0)
end
end
writeFile(SEEN,table.concat(o,'\n')..'\n')
end
AC.list,AC.byId={},{}
local function describe(id)
local d=db[id]or{name='Аксессуар '..raw(id),slot=5,born=0}
local it={id=id,num=raw(id),name=d.name,born=d.born,pair=d.twin,samp=d.samp,kind=d.kind}
local low=lower(d.name)
if not it.kind then for _,w in ipairs(RUS)do if low:find(w[1],1,true)then it.kind=w[2];break end end end
it.kind=it.kind or id>=321 and id<=372 and'back'or SLOT[d.slot]or'back'
it.tab=TAB[it.kind]
if it.kind=='pad'or it.kind=='arm'or it.kind=='glove'or it.kind=='foot'then
it.side=(low:find('прав',1,true)or(low..' '):find(' r ',1,true))and 2 or(low:find('лев',1,true)or(low..' '):find(' l ',1,true))and 1
or(d.slot==3 or d.slot==4 or d.slot==7)and 2 or 1
end
if d.twin then
it.name=it.name:gsub(' [LR]$',''):gsub(' [LR] %(',' (')
end
it.hay=lower(it.num..' '..d.name..' '..(d.more or'')..(d.samp and' sa-mp samp самп'or''))
return it
end
local function scan()
pedVt,carVt=u32at(info(7)),u32at(info(400))
if not ptr(pedVt)then return end
loadDb()
coroutine.yield()
local list,n={},0
for id in pairs(db)do
if valid(id)then list[#list+1]=describe(id)end
n=n+1
if n%40==0 then coroutine.yield()end
end
AC.arrange(list)
AC.ready=true
end
function AC.arrange(list)
table.sort(list,function(a,b)
if C.sort==3 then
local x,y=a.low or lower(a.name),b.low or lower(b.name)
a.low,b.low=x,y
if x~=y then return x<y end
elseif a.born~=b.born then
if C.sort==2 then return a.born<b.born end
return a.born>b.born
end
return a.id>b.id
end)
AC.list,AC.byId=list,{}
for _,it in ipairs(list)do AC.byId[it.id]=it end
AC.rev=(AC.rev or 0)+1
end
function AC.item(id)return AC.byId[id]end
function AC.name(id)return AC.byId[id]and AC.byId[id].name or'Модель '..raw(id)end
local function matrix(rx,ry,rz)
local a,b,c=math.rad(rx),math.rad(ry),math.rad(rz)
local ca,sa,cb,sb,cc,sc=cos(a),sin(a),cos(b),sin(b),cos(c),sin(c)
return{cb*cc,-cb*sc,sb,
ca*sc+sa*sb*cc,ca*cc-sa*sb*sc,-sa*cb,
sa*sc-ca*sb*cc,sa*cc+ca*sb*sc,ca*cb}
end
AC.matrix=matrix
local TABLE={
{18645,18645,2,0.07,0,0,88,75,0},{18976,18979,2,0.07,0,0,88,75,0},
{19006,19035,2,0.09,0.04,0,88,75,0},{19138,19140,2,0.09,0.04,0,88,75,0},
{18911,18920,2,0.083,0.025,-0.002,-85.5,8.6,-92.8},
{18974,18974,2,0.085,0.034,-0.0015,90,90,0,1.1,1.2,1},{19036,19038,2,0.093,0.041,-0.007,90,90,0},
{19472,19472,2,0.009,0.138,-0.004,90,90,0,1,1.19,1},{18636,18636,2,0.131,0.039,-0.004,0,90,88,1.055,1.077,1},
{18944,18951,2,0.154,0.009,-0.009,0,0,0,1,1.18,1.12},{18962,18962,2,0.154,0.009,-0.009,0,0,0,1,1.18,1.12},
{18961,18961,2,0.12,0.024,-0.003,0,90,90,1.028,1.029,1},{19064,19066,2,0.112,0.023,-0.006,90,102.4,0,1.111,1.065,1},
{19101,19112,2,0.152,0,-0.006,0,0,0},{19200,19200,2,0.122,0.002,-0.007,0,0,0,1,1,1.17},
{19352,19352,2,0.12,0.008,-0.003,90,78.9,180,1.053,1,1},{19487,19487,2,0.101,0,0,5.5,84.6,83.7},
{19528,19528,2,0.137,0.003,0.003,1.9,-6.3,-12.1},{19559,19559,1,0.111,-0.006,0,2.9,89.7,0},
{19142,19142,1,0.085,0.05,0,0,0,0,1,1.18,1.08},{19515,19515,1,0.085,0.05,0,0,0,0,1,1.18,1.08},
{371,371,1,0.039,-0.089,-0.010,0,90,0},
}
local BODY={hat={2,0.118,0.003,0},helmet={2,0.081,0.020,0},mask={2,0.073,0.053,0},glasses={2,0.050,0.044,0},halo={2,0.250,0,0},
hair={2,0.081,0.010,0},horns={2,0.118,0.010,0},band={2,0.100,0.010,0},phones={2,0.057,0.004,0},neck={17,-0.006,0.070,0},scarf={17,-0.030,0.060,0},
back={1,0.114,-0.170,0},vest={1,0.058,0.025,0},waist={1,-0.152,0.048,0},hip={1,-0.2,0,-0.2},pet={1,0.378,-0.027,0.167},badge={1,0.185,0.130,0},
bag={5,0.25,0.02,0,0,0,180},hand={6,0.06,0.02,0.15,0,-90,0},watch={5,-0.01,0,0},pad={3,0,0,0,0,0,180},arm={13,0.13,0,0,0,0,180},glove={13,0.22,0,0,0,0,180},foot={9,0.05,0.05,0,0,180,0}}
local function family(id,built)
local f=db[id]and db[id].fam
if not f then return end
for pass=built and 4 or 1,built and 4 or 3 do
for _,k in ipairs(fams[f])do
if k~=id then
local p,v=places[k],nil
if pass==1 then v=cfg.pos[k]elseif pass==2 then v=p and not p.built and p.v elseif pass==4 then v=p and p.v
else
local w,sure=known(k)
v=sure and w
end
if v then return v end
end
end
end
end
function AC.placeOf(id)
if cfg.pos[id]then return cfg.pos[id],'own'end
local p=places[id]
local w,sure=known(id%VB)
if w and(id>=VB or multi[id])and not(p and p.v[1]==w[1])then w,sure=nil,nil end
if w and w[14]==1 then return w,'server'end
if stock[id]and not(p and p.fits==3)and db[id].kind then return stock[id],'list'end
if p and not p.built and not(db[id]and db[id].kind)then return p.v,'list'end
if sure then return w,'server'end
local v=family(id)
if v then return v,'list'end
v=p and p.v or family(id,true)
if v then return v,'calc'end
if w then return w,'server'end
if stock[id%VB]then return stock[id%VB],'list'end
for _,r in ipairs(TABLE)do
if id>=r[1]and id<=r[2]then return{r[3],r[4],r[5],r[6],r[7],r[8],r[9],r[10]or 1,r[11]or 1,r[12]or 1,0,0},'list'end
end
local it=AC.byId[id]
local b=BODY[it and it.kind or'back']
local side=it and it.side==2 and(b[1]==3 or b[1]==13 or b[1]==9)and 1 or 0
return{b[1]+side,b[2],b[3],b[4],b[5]or 0,b[6]or 0,b[7]or 0,1,1,1,0,0},'guess'
end
function AC.color(id)return cfg.color[id]or auto[id]end
function AC.place(id)
local v,how=AC.placeOf(id)
local c=AC.color(id)
if c then
v={unpack(v,1,12)}
v[11],v[12]=c[1],c[2]
end
return v,how
end
local function tint(M,v)
if not M.mat or v[11]==0 and v[12]==0 then return nil end
local t={}
for k=2,1,-1 do
local c,at=v[10+k],M.mat[k]
if at and c~=0 then t[at]={bit.band(c,255),bit.band(bit.rshift(c,8),255),bit.band(bit.rshift(c,16),255)}end
end
return t
end
function AC.repaint(id)
local m=AC.loaded[id]
if m and m.rt then L.giveBack(m.rt);m.rt=nil end
end
function AC.exact(id)return(select(2,AC.place(id)))~='guess'end
function AC.unit(u)
if u%VB<TW then return AC.place(u)end
local v=AC.place(u-TW)
if v[1]~=9 and v[1]~=10 then return end
v={unpack(v,1,12)}
v[1],v[4],v[5],v[6]=19-v[1],-v[4],-v[5],-v[6]
return v
end
function AC.units(list)
local o={}
for _,id in ipairs(list)do
o[#o+1]=id
if AC.byId[id]and AC.byId[id].pair then o[#o+1]=id+TW end
end
return o
end
local function geometry(id)
local mi=desc(id)
local obj=ptr(mi)and u32at(mi+0x1C)or 0
if not ptr(obj)then return end
local t=bit.band(u32at(obj),255)
if t==1 then return u32at(obj+0x18)end
local best,link,guard=nil,u32at(obj+8),0
while t==2 and ptr(link)and link~=obj+8 and guard<16 do
local g=u32at(link-0x40+0x18)
if ptr(g)and(not best or u32at(g+16)>u32at(best+16))then best=g end
link,guard=u32at(link),guard+1
end
return best
end
local function build(id)
local M={tex={},col={},edge={},id=id}
local geo=geometry(id)
if not geo then return nil,'модель не загружена'end
local err,G=L.readGeometry(geo,M)
if not G then L.drop(M);return nil,err end
M.mat={G.tex[0],G.tex[1]}
local it,v,how=AC.byId[id],AC.place(id)
local nv,nt=G.nv,0
M.nv=nv
M.p,M.n,M.uv=ffi.new('float[?]',nv*3),ffi.new('float[?]',nv*3),ffi.new('float[?]',nv*2)
M.tr,M.mt=ffi.new('uint16_t[?]',G.nt*3),ffi.new('uint8_t[?]',G.nt)
local A
local bone,R=v[1],matrix(v[5],v[6],v[7])
if bone>=9 and bone<=12 then A={-R[7],-R[8],-R[9],-R[1],-R[2],-R[3],R[4],R[5],R[6]}
elseif bone==1 or bone==2 or bone>=15 then A={R[7],R[8],R[9],R[1],R[2],R[3],R[4],R[5],R[6]}
else
A={1,0,0,0,0,1,0,-1,0}
if base(id)>=NEW and how=='calc'then
local a,b={math.huge,math.huge,math.huge},{-math.huge,-math.huge,-math.huge}
for i=0,nv-1 do for q=0,2 do local x=G.v[i*3+q];a[q+1],b[q+1]=min(a[q+1],x),max(b[q+1],x)end end
if b[1]-a[1]<1.9*max(b[2]-a[2],b[3]-a[3])then A={0,0,1,1,0,0,0,1,0}end
end
end
M.back,M.behind=A,it and it.tab==4 and bone==1
local sum,p,n=0,M.p,M.n
for i=0,nv-1 do
local o=i*3
local x,y,z=G.v[o],G.v[o+1],G.v[o+2]
p[o],p[o+1],p[o+2]=A[1]*x+A[2]*y+A[3]*z,A[4]*x+A[5]*y+A[6]*z,A[7]*x+A[8]*y+A[9]*z
if G.hasN then
x,y,z=G.n[o],G.n[o+1],G.n[o+2]
n[o],n[o+1],n[o+2]=A[1]*x+A[2]*y+A[3]*z,A[4]*x+A[5]*y+A[6]*z,A[7]*x+A[8]*y+A[9]*z
sum=sum+abs(x)+abs(y)+abs(z)
end
M.uv[i*2],M.uv[i*2+1]=G.uv[i*2],G.uv[i*2+1]
end
for i=0,G.nt-1 do
local a,c,d=G.tr[i*4],G.tr[i*4+1],G.tr[i*4+2]
if a<nv and c<nv and d<nv then
M.tr[nt*3],M.tr[nt*3+1],M.tr[nt*3+2],M.mt[nt]=a,c,d,min(31,G.tex[G.tr[i*4+3]]or 0)
nt=nt+1
end
end
M.nt=nt
if nt==0 then L.drop(M);return nil,'пустая модель'end
if not G.hasN or sum<nv*0.2 then
ffi.fill(n,nv*12)
for t=0,nt-1 do
local a,b,c=M.tr[t*3]*3,M.tr[t*3+1]*3,M.tr[t*3+2]*3
local ux,uy,uz,wx,wy,wz=p[b]-p[a],p[b+1]-p[a+1],p[b+2]-p[a+2],p[c]-p[a],p[c+1]-p[a+1],p[c+2]-p[a+2]
local x,y,z=uy*wz-uz*wy,uz*wx-ux*wz,ux*wy-uy*wx
n[a],n[a+1],n[a+2]=n[a]+x,n[a+1]+y,n[a+2]+z
n[b],n[b+1],n[b+2]=n[b]+x,n[b+1]+y,n[b+2]+z
n[c],n[c+1],n[c+2]=n[c]+x,n[c+1]+y,n[c+2]+z
end
for i=0,nv-1 do n[i*3],n[i*3+1],n[i*3+2]=L.norm(n[i*3],n[i*3+1],n[i*3+2])end
end
local lo,hi={},{}
for q=0,2 do lo[q],hi[q]=math.huge,-math.huge end
for t=0,nt*3-1 do
local o=M.tr[t]*3
for q=0,2 do lo[q],hi[q]=min(lo[q],p[o+q]),max(hi[q],p[o+q])end
end
M.lo,M.hi,M.cx,M.cz=lo[1],hi[1],(lo[0]+hi[0])/2,(lo[2]+hi[2])/2
if not(max(hi[0]-lo[0],hi[1]-lo[1],hi[2]-lo[2])>0.001)then L.drop(M);return nil,'размер'end
L.wrap(M)
return M
end
local function frame(M,yaw,w,h)
local half,c,s=0,cos(yaw),sin(yaw)
for i=0,M.nv-1 do half=max(half,abs((M.p[i*3]-M.cx)*c+(M.p[i*3+2]-M.cz)*s))end
local size=max(M.hi-M.lo,half*2*h/w)*1.16
return(M.hi+M.lo)/2+size/2,size
end
local P=L.pool({build=build,ask=ask,loaded=loaded,done=done,what='аксессуар'})
AC.loaded=P.list
pcall(ffi.cdef,'typedef struct { uint32_t size, load; uint64_t tp, ap, tf, af, tv, av, ax; } AC_MEMORY; int __stdcall GlobalMemoryStatusEx(AC_MEMORY*);')
local mem
function AC.tight()
if os.clock()<(AC.memAt or 0)then return AC.memLow end
AC.memAt=os.clock()+1
pcall(function()
mem=mem or ffi.new('AC_MEMORY')
mem.size=ffi.sizeof('AC_MEMORY')
if ffi.C.GlobalMemoryStatusEx(mem)~=0 then AC.memLow=tonumber(mem.av)<450*1048576 end
end)
return AC.memLow
end
function AC.want(id)
local m=P.list[id]or P.want(id)
if not m.M and not m.asked and not m.bad and base(id)>=NEW and not loaded(id)and AC.tight()then m.bad='мало памяти'end
m.seen=os.clock()
return m
end
local function shaped(M,id)
local v,A,K,L2=AC.place(id),M.back,{},{}
local s={v[8],v[9],v[10]}
local big=max(s[1],s[2],s[3])
for i=1,3 do s[i]=s[i]/big end
for i=0,2 do for j=0,2 do
local a,b=0,0
for q=1,3 do
local w=A[i*3+q]*A[j*3+q]
a,b=a+w*s[q],b+w/max(s[q],0.02)
end
K[i*3+j+1],L2[i*3+j+1]=a,b
end end
local nv,p,n=M.nv,ffi.new('float[?]',M.nv*3),ffi.new('float[?]',M.nv*3)
local lo,hi={math.huge,math.huge,math.huge},{-math.huge,-math.huge,-math.huge}
local function bounds()
for q=1,3 do lo[q],hi[q]=math.huge,-math.huge end
for t=0,M.nt*3-1 do
local o=M.tr[t]*3
for q=1,3 do lo[q],hi[q]=min(lo[q],p[o+q-1]),max(hi[q],p[o+q-1])end
end
end
for i=0,nv-1 do
local o=i*3
local x,y,z,a,b,c=M.p[o],M.p[o+1],M.p[o+2],M.n[o],M.n[o+1],M.n[o+2]
p[o],p[o+1],p[o+2]=K[1]*x+K[2]*y+K[3]*z,K[4]*x+K[5]*y+K[6]*z,K[7]*x+K[8]*y+K[9]*z
x,y,z=L2[1]*a+L2[2]*b+L2[3]*c,L2[4]*a+L2[5]*b+L2[6]*c,L2[7]*a+L2[8]*b+L2[9]*c
local l=max(sqrt(x*x+y*y+z*z),1e-6)
n[o],n[o+1],n[o+2]=x/l,y/l,z/l
end
bounds()
local tall,wide=hi[2]-lo[2],min(hi[1]-lo[1],hi[3]-lo[3])
if tall<wide*0.3 then
local c,e=cos(0.6),sin(0.6)
for i=0,nv-1 do
local o=i*3
local y,z=p[o+1],p[o+2]
p[o+1],p[o+2]=y*c-z*e,y*e+z*c
y,z=n[o+1],n[o+2]
n[o+1],n[o+2]=y*c-z*e,y*e+z*c
end
bounds()
end
if not M.parts then L.group(M)end
return{p=p,n=n,nv=nv,nt=M.nt,uv=M.uv,ix=M.ix,parts=M.parts,tex=M.tex,edge=M.edge,col=M.col,behind=M.behind,tint=tint(M,v),
lo=lo[2],hi=hi[2],cx=(lo[1]+hi[1])/2,cz=(lo[3]+hi[3])/2}
end
function AC.thumb(dl,id,x,y,w,h,zoom,alpha)
local m=AC.want(id)
if m.M then
local M=m.M
if not(m.rt and m.rt.tex)then
local yaw=(M.behind and math.pi or 0)-0.45
local V=shaped(M,id)
local top,size=frame(V,yaw,4,3)
m.rt=L.shot(V,yaw,top,size,D(152)*2,D(114)*2)
end
if m.rt and m.rt.tex then
local ih=min(h,w*0.75)*(zoom or 1)
L.picture(dl,m.rt,x+w/2,y+(h-ih)/2,ih,floor(255*min(1,(os.clock()-m.born)*5)*alpha))
end
elseif m.bad then
local s=w>D(80)and'нет картинки'or'-'
local ts=imgui.CalcTextSize(s)
dl:AddText(V2(x+(w-ts.x)/2,y+(h-ts.y)/2),u32(T.dim),s)
else L.wheel(dl,x+w/2,y+h/2,min(D(13),h*0.3))end
end
local worn3d={}
function AC.onBody(u,S)
local id=real(u)
local m,v=AC.want(id),AC.unit(u)
local I=m.M
if not I or not v then return nil,m.bad end
local c=worn3d[u]
if c and c.I==I and c.S==S then
local ok=true
for i=1,10 do if c.v[i]~=v[i]then ok=false;break end end
if ok then c.at,c.D.tint=os.clock(),tint(I,v);return c.D end
end
local B=L.bone(S,v[1])
if not B then return nil,'нет кости'end
local R,A=matrix(v[5],v[6],v[7]),I.back
local sx,sy,sz=v[8],v[9],v[10]
local Q,N={},{}
for q=1,3 do
local r1,r2,r3=B[q],B[3+q],B[6+q]
local a=(R[1]*r1+R[4]*r2+R[7]*r3)
local b=(R[2]*r1+R[5]*r2+R[8]*r3)
local e=(R[3]*r1+R[6]*r2+R[9]*r3)
for k=0,2 do
Q[(q-1)*3+k+1]=a*sx*A[k*3+1]+b*sy*A[k*3+2]+e*sz*A[k*3+3]
N[(q-1)*3+k+1]=a*A[k*3+1]+b*A[k*3+2]+e*A[k*3+3]
end
Q[9+q]=v[2]*r1+v[3]*r2+v[4]*r3+B[9+q]
end
if not I.parts then L.group(I)end
local nv=I.nv
local O=c and c.D.cap>=nv and c.D or{p=ffi.new('float[?]',nv*3),n=ffi.new('float[?]',nv*3),cap=nv}
local D3={p=O.p,n=O.n,cap=O.cap,nv=nv,nt=I.nt,uv=I.uv,ix=I.ix,parts=I.parts,tex=I.tex,edge=I.edge,col=I.col,tint=tint(I,v),cx=S.cx,cz=S.cz}
if c and c.D.nv==nv then D3.vb,D3.vi=c.D.vb,c.D.vi end
local p,n,ip,iq=D3.p,D3.n,I.p,I.n
local lo,hi,rr,zs=math.huge,-math.huge,0,0
for i=0,nv-1 do
local o=i*3
local x,y,z=ip[o],ip[o+1],ip[o+2]
local a,b,e=Q[1]*x+Q[2]*y+Q[3]*z+Q[10],Q[4]*x+Q[5]*y+Q[6]*z+Q[11],Q[7]*x+Q[8]*y+Q[9]*z+Q[12]
p[o],p[o+1],p[o+2]=a,b,e
x,y,z=iq[o],iq[o+1],iq[o+2]
n[o],n[o+1],n[o+2]=N[1]*x+N[2]*y+N[3]*z,N[4]*x+N[5]*y+N[6]*z,N[7]*x+N[8]*y+N[9]*z
lo,hi,zs=min(lo,b),max(hi,b),zs+e
rr=max(rr,(a-S.cx)^2+(e-S.cz)^2)
end
D3.lo,D3.hi,D3.deep,D3.z=lo,hi,sqrt(rr)+0.01,zs/nv-S.cz
worn3d[u]={I=I,S=S,v={unpack(v,1,10)},D=D3,at=os.clock()}
return D3
end
local function sweep()
for u,c in pairs(worn3d)do if os.clock()-c.at>3 then worn3d[u]=nil end end
end
local BOX=100
local function keyOf(via,slot)return via=='box'and slot+BOX or slot end
local all,box,mine={},{},{}
local st={resend={},fail={},over={}}
AC.state,AC.mine,AC.all=st,mine,all
if C.try>=0 then C.cap=max(10,min(C.cap,C.try));C.try=-1;HH.save()end
local function boxSlots()return max(10,min(16,floor(C.cap)))end
AC.boxSlots=boxSlots
local function myId()
local ok,found,id=pcall(sampGetPlayerIdByCharHandle,PLAYER_PED)
if ok and found and id then st.id=id end
return st.id
end
local echo={}
local function sign(slot,model)return slot*100000+(model or 99999)end
local function emit(via,pid,slot,model,v)
local bs=raknetNewBitStream()
if model and via=='box'and slot>=max(10,C.slots)then
C.try,st.tryAt=slot,os.clock()
HH.save()
end
if via=='box'then raknetBitStreamWriteInt8(bs,155)end
raknetBitStreamWriteInt16(bs,pid)
raknetBitStreamWriteInt32(bs,slot)
raknetBitStreamWriteBool(bs,model~=nil)
if model then
raknetBitStreamWriteInt32(bs,via=='box'and v[1]or model)
raknetBitStreamWriteInt32(bs,via=='box'and model or v[1])
for i=2,10 do raknetBitStreamWriteFloat(bs,v[i])end
raknetBitStreamWriteInt32(bs,v[11]);raknetBitStreamWriteInt32(bs,v[12])
end
AC.busy=true
echo[(via=='box'and-1 or 1)*sign(slot,model)]=os.clock()
local ok,err
if via=='box'then ok,err=pcall(raknetEmulPacketReceiveBitStream,220,bs)else ok,err=pcall(raknetEmulRpcReceiveBitStream,113,bs)end
AC.busy=nil
raknetDeleteBitStream(bs)
if not ok then print('[HirotoHelper] аксессуары: '..tostring(err))end
end
local later={}
local function incoming(via,pid,slot,model,v)
local store=via=='box'and box or all
store[pid]=store[pid]or{}
local had=store[pid][slot]~=nil
local me,at,other=pid==myId(),keyOf(via,slot),keyOf(via=='box'and'rpc'or'box',slot)
local key=model and(isNew(model)and(via=='box'or not ptr(info(model)))and NEW+model or model)
if model then
if me and mine[at]and base(mine[at].id)==key and sent[mine[at].id]and same(sent[mine[at].id],v)then return end
store[pid][slot]={model=model,v=v}
learn(key,v,me,via,pid)
if via=='box'and slot>=C.slots and slot<16 then C.slots=slot+1;dirty=true end
else store[pid][slot]=nil end
if not me then return end
if st.hidden then return true end
if not model then return(mine[at]or mine[other]and not had)and true or nil end
mine[at]=nil
if mine[other]then
later[#later+1]={slot,mine[other].via}
mine[other]=nil
end
end
AC.incoming=incoming
local function read(bs,via)
local pid,slot,create=raknetBitStreamReadInt16(bs),raknetBitStreamReadInt32(bs),raknetBitStreamReadBool(bs)
local model,v
if create then
local a,b=raknetBitStreamReadInt32(bs),raknetBitStreamReadInt32(bs)
model,v=a,{b}
if via=='box'then model,v=b,{a}end
for i=2,10 do v[i]=raknetBitStreamReadFloat(bs)end
v[11],v[12]=raknetBitStreamReadInt32(bs),raknetBitStreamReadInt32(bs)
end
if pid==st.id then
local k=(via=='box'and-1 or 1)*sign(slot,model)
local at=echo[k]
if at then echo[k]=nil;if os.clock()-at<0.15 then return end end
end
return incoming(via,pid,slot,model,v)
end
pcall(addEventHandler,'onReceiveRpc',function(id,bs)
if not bs or id~=113 and id~=138 or AC.busy then return end
local stop=HH.safe(function()
if id==113 then return read(bs,'rpc')end
local pid=raknetBitStreamReadInt16(bs)
all[pid],box[pid],counted[pid]=nil,nil,nil
end)
pcall(raknetBitStreamResetReadPointer,bs)
if stop then return false end
end)
pcall(addEventHandler,'onReceivePacket',function(id,bs)
if id~=220 or not bs or AC.busy then return end
local stop=HH.safe(function()
raknetBitStreamResetReadPointer(bs)
raknetBitStreamIgnoreBits(bs,8)
if raknetBitStreamReadInt8(bs)==155 then return read(bs,'box')end
end)
pcall(raknetBitStreamResetReadPointer,bs)
if stop then return false end
end)
local function viaOf(key)return AC.via[base(key)]or base(key)>=NEW and(AC.newVia or'box')or'rpc'end
local function put(pid,at,key,v)
mine[at]={id=key,via=viaOf(key),slot=at%BOX}
sent[key]={unpack(v,1,12)}
emit(mine[at].via,pid,at%BOX,raw(key),v)
end
local function take(pid,at)
local o=mine[at]
if not o then return end
mine[at]=nil
emit(o.via,pid,o.slot)
end
local function place(pid,via)
local a,b=all[pid]or{},box[pid]or{}
local function free(v,n)return not mine[keyOf(v,n)]and(st.hidden or not(v=='box'and b or a)[n])end
local known,cap=min(boxSlots(),max(10,C.slots)),boxSlots()
if via=='box'then for n=known-1,10,-1 do if free('box',n)then return n+BOX end end end
for i=9,0,-1 do
local n=i>=2 and i-2 or i+8
if free('rpc',n)and free('box',n)then return keyOf(via,n)end
end
if via=='box'and known==10 and cap>10 and free('box',10)then return 10+BOX end
for i=9,0,-1 do
local n=i>=2 and i-2 or i+8
if free(via,n)then return keyOf(via,n)end
end
if via=='box'then for n=known,cap-1 do if free('box',n)then return n+BOX end end end
end
function AC.fits(list)
local n={box=0,rpc=0}
for _,u in ipairs(AC.units(list))do local v=viaOf(u);n[v]=n[v]+1 end
return n.rpc<=10 and n.box<=boxSlots()
end
local function fpsHides()
local f,E=HH.featById.fpsup,HH.FPS.env
return f and f.enabled[0]and E and E.acsMine and E.acsMine[0]or false
end
local function showReal(pid,slot)
if fpsHides()then return end
local a,b=all[pid]and all[pid][slot],box[pid]and box[pid][slot]
if a then emit('rpc',pid,slot,a.model,a.v)end
if b then emit('box',pid,slot,b.model,b.v)end
end
local function hideReal(on)
local pid=st.id
st.hidden=on
for via,store in pairs({rpc=all,box=box})do
for slot in pairs(store[pid]or{})do
if on then if not mine[keyOf(via,slot)]then emit(via,pid,slot)end
else take(pid,slot);take(pid,slot+BOX)end
end
end
if not on then for s=0,15 do showReal(pid,s)end end
end
function AC.isWorn(id)for _,w in ipairs(cfg.worn)do if w==id then return true end end return false end
local function changed()AC.touch();st.over,st.fail,st.failAt={},{},nil end
function AC.remove(id)
for i=#cfg.worn,1,-1 do if cfg.worn[i]==id then table.remove(cfg.worn,i)end end
changed()
end
function AC.clear()cfg.worn={};changed()end
local ONE={glasses=true,mask=true,hat=true,helmet=true,hair=true,vest=true,scarf=true,halo=true}
function AC.with(id)
local it,o=AC.byId[id],{}
for _,w in ipairs(cfg.worn)do
local q=AC.byId[w]
local swap=w==id or q and it and q.kind==it.kind and(ONE[it.kind]or it.kind=='foot'and(it.pair or q.pair or q.side==it.side))
if not swap then o[#o+1]=w end
end
o[#o+1]=id
return o
end
function AC.wear(id)
if AC.isWorn(id)or not AC.byId[id]then return end
local o=AC.with(id)
if not AC.fits(o)then HH.toast('Аксессуары','Больше вещей на персонажа не поместится. Сними что-нибудь.','warn',6);return end
cfg.worn=o
changed()
return true
end
function AC.putOn(list)
local o,had,miss={},{},0
for _,id in ipairs(list)do
if not had[id]and AC.byId[id]then
had[id]=true
o[#o+1]=id
if not AC.fits(o)then o[#o]=nil;miss=miss+1 end
end
end
cfg.worn=o
changed()
return miss
end
local asked={}
local function unask(id)if asked[id]then asked[id]=nil;pcall(done,id)end end
local function fail(u,why,now)st.fail[u]=why;st.failAt=st.failAt or now end
function AC.rival()
if os.clock()<(AC.rivalAt or 0)then return AC.rivalOn end
AC.rivalAt,AC.rivalOn=os.clock()+2,HH.loaded('VisualAccessories')
return AC.rivalOn
end
local function dress()
local now=os.clock()
if sampGetGamestate()~=3 then
if st.online then
st.online,st.id,st.hidden,st.key=false,nil,nil,nil
for _,t in ipairs({all,box,mine})do for k in pairs(t)do t[k]=nil end end
end
st.was=true
return
end
if not doesCharExist(PLAYER_PED)or not sampIsLocalPlayerSpawned()or isCharDead(PLAYER_PED)then st.key=nil;return end
if not st.online then
st.online=true
if st.was and not C.auto then AC.clear()end
st.was=nil
end
local pid=myId()
if not pid or AC.rival()then return end
local key=getCharPointer(PLAYER_PED)..' '..getCharModel(PLAYER_PED)
if key~=st.key then
local first=st.key==nil
st.key,st.redo=key,{now+0.6,first and now+2.5 or nil}
st.from=max(st.from or 0,now+0.6)
end
if st.redo and st.redo[1]and now>=st.redo[1]then
table.remove(st.redo,1)
for at in pairs(mine)do st.resend[at]=true end
if st.hidden then
for slot in pairs(all[pid]or{})do if not mine[slot]then emit('rpc',pid,slot)end end
for slot in pairs(box[pid]or{})do if not mine[slot+BOX]then emit('box',pid,slot)end end
end
end
if now<(st.from or 0)or not AC.ready then return end
while later[1]do
local o=table.remove(later,1)
emit(o[2],pid,o[1])
if not st.hidden then showReal(pid,o[1])end
end
local want,units={},AC.units(cfg.worn)
for _,u in ipairs(units)do want[u]=true end
for id in pairs(asked)do if not want[id]then unask(id)end end
if st.failAt and now-st.failAt>20 then st.failAt,st.fail=nil,{}end
if C.try>=0 and now-(st.tryAt or 0)>3 then
C.slots,C.try=max(C.slots,C.try+1),-1
dirty=true
end
for at,o in pairs(mine)do
if not want[o.id]then
st.resend[at]=nil
take(pid,at)
if not st.hidden then showReal(pid,o.slot)end
else want[o.id]=nil end
end
local hide=(C.hide or fpsHides())and#cfg.worn>0
if hide~=(st.hidden or false)then
hideReal(hide)
if not hide then return end
end
for slot in pairs(st.resend)do
local u=mine[slot]and mine[slot].id
st.resend[slot]=nil
local v=u and AC.unit(u)
if v then
local t=os.clock()
put(pid,slot,u,v)
st.cost=lerp(st.cost or 0.002,os.clock()-t,0.3)
end
end
for _,u in ipairs(units)do
local id=real(u)
if want[u]and not st.fail[u]then
if not valid(id)then fail(u,'нет в игре',now)
elseif not loaded(id)then
if not asked[id]then asked[id]=now;st.askAt=now;ask(id)
elseif now-asked[id]>10 then unask(id);fail(u,'не загрузился',now)
elseif now-st.askAt>1 then st.askAt=now;ask(id)end
else
local slot=place(pid,viaOf(u))
if slot then
local v=AC.unit(u)
st.over[u]=nil
if v then put(pid,slot,u,v)else fail(u,'не читается',now)end
unask(id)
return
end
st.over[u]=true
end
end
end
end
function AC.refresh(id)
for slot,o in pairs(mine)do if real(o.id)==id then st.resend[slot]=true end end
end
function AC.trouble(id)
if st.fail[id]then return st.fail[id]end
if st.over[id]or st.over[id+TW]then return'нет места'end
end
function AC.tick(open)
if not AC.ready and not AC.err and(open or#cfg.worn>0)then
AC.scanJob=AC.scanJob or coroutine.create(scan)
local clock=HH.hpc or os.clock
local till=clock()+0.001
while clock()<till do
local ok,err=coroutine.resume(AC.scanJob)
if not ok then AC.err=tostring(err);print('[HirotoHelper] список аксессуаров: '..AC.err);break end
if coroutine.status(AC.scanJob)=='dead'then
if not AC.ready then AC.err='модели не найдены'end
break
end
end
end
fetchTick()
if open or#cfg.worn>0 then AC.fetchNames()end
P.tick(open)
sweep()
if AC.seenDirty and os.clock()-AC.seenDirty>120 then AC.saveSeen()end
dress()
end
function AC.off()
P.tick(false)
if st.online and st.id then
for at in pairs(mine)do take(st.id,at)end
if st.hidden then hideReal(false)end
end
for id in pairs(asked)do unask(id)end
if AC.seenDirty then AC.saveSeen()end
if C.try>=0 then C.try=-1;HH.save()end
end
AC.SETS={}
for _,s in ipairs({
{'Чёрный мечник',3306,'3306 3291 3294 3313 3303 3297 3310 3419 3288 3300'},
{'Друид',3334,'3334 3328 3316 3319 3325 3322 3337 3331 3422 3340'},
{'Лич',3522,'3522 3499 3516 3519 3490 3496 3505 3544 3487 3484'},
{'Ведьма',3508,'3508 3528 3481 3534 3502 3531 3542 3493 3513'},
{'Медведь',3639,'3639 3650 3636 3633 3642 3645 3630 3656 3704 3653'},
{'Фрирен',3665,'3677 3665 3671 3709 3674 3703 3706 3705 3668 3680'},
{'Прошлая эпоха',3751,'3751 3764 3767 3757 3823 3760 3748 3754 3822 3743'},
{'Death Match',3782,'3782 3779 3788 3770 3785 3791 3776 3773 3829 3832'},
{'Triple War',3815,'3815 3812 3797 3794 3800 3803 3842 3806 3826 3809'},
{'Масоны',3955,'3955 3962 3960 3959 3958 3963 3961 3956 4021 3957'},
{'Devil Company',3990,'3990 4025 3969 4024 3972 3986 3966 3977 4027 3983 3980'},
{'Всадник',4490,'4490 4498 4505 4516 4515 4493 4511 4517 15294 4514'},
{'Белый панк',4551,'4551 4569 4563 4560 4554 4575 4572 4566 4579 4557'},
{'Чёрный панк',4522,'4522 4540 4534 4531 4525 4546 4543 4537 4577 4528'},
})do
local l={}
for n in s[3]:gmatch('%d+')do l[#l+1]=tonumber(n)==15294 and 15294 or NEW+tonumber(n)end
AC.SETS[#AC.SETS+1]={name=s[1],hero=NEW+s[2],ids=l}
end
loadSeen()
end
HH.AC.setup()
HH.LOOK={page=1,yaw=-0.38,goal=nil,zoom=1}
function HH.LOOK.setup()
local LK,SK,AC=HH.LOOK,HH.SK,HH.AC
local L,cfg,C,SC,A=SK.lib,AC.cfg,AC.ini,SK.cfg,SK.state
local floor,abs,max,min,cos,sin,pi=math.floor,math.abs,math.max,math.min,math.cos,math.sin,math.pi
local fit,shine,star,wheel=L.fit,L.shine,L.star,L.wheel
local FLAGS=imgui.WindowFlags.NoInputs+imgui.WindowFlags.NoScrollbar+imgui.WindowFlags.NoScrollWithMouse+imgui.WindowFlags.NoSavedSettings
local GOLD={1,0.80,0.30}
local WHEEL={{1,0.3,0.3},{1,0.85,0.3},{0.35,0.9,0.4},{0.3,0.9,0.95},{0.4,0.5,1},{0.95,0.45,0.95}}
local U={tab=1,q='',set=nil,mine=nil}
AC.ui=U
local function centered(dl,x,y,w,s)
s=fit(s,w)
dl:AddText(V2(x+(w-imgui.CalcTextSize(s).x)/2,y),u32(T.dim),s)
end
local function tabs(names,cur,w,h,id)
local gp,sum,res=D(6),0,cur
for _,name in ipairs(names)do sum=sum+imgui.CalcTextSize(name).x end
local pad=(w-gp*(#names-1)-sum)/#names
for i,name in ipairs(names)do
if Button(name,floor(imgui.CalcTextSize(name).x+pad),h,cur==i and'primary'or'secondary',id..i)then res=i end
if i<#names then imgui.SameLine(0,gp)end
end
return res
end
local bufs={}
local function search(id,w,hint,size)
bufs[id]=bufs[id]or imgui.new.char[size or 64]()
local b=bufs[id]
local ch=HH.input(id,b,(size or 64)-1,w)
if b[0]==0 then
local p,q=imgui.GetItemRectMin(),imgui.GetItemRectMax()
local ts=imgui.CalcTextSize(hint)
imgui.GetWindowDrawList():AddText(V2(p.x+D(11),(p.y+q.y-ts.y)/2),u32(T.dim,0.7),fit(hint,q.x-p.x-D(18)))
end
return ch,b
end
local function tile(o,x,y,w,h)
imgui.SetCursorScreenPos(V2(x,y))
local click=imgui.InvisibleButton('##'..o.id,V2(w,h))
local hov,io=imgui.IsItemHovered(),imgui.GetIO()
local sr,sx,sy=D(13),x+w-D(16),y+D(16)
local onStar=o.fav~=nil and hov and abs(io.MousePos.x-sx)<sr and abs(io.MousePos.y-sy)<sr
if fit(o.title,w-D(o.gold and 36 or 18))~=o.title then hoverFx(o.title)end
local act
if click then
if onStar then act='fav'
else
act='pick'
if LK.last==o.id and os.clock()-LK.lastAt<0.35 then act='double'end
LK.last,LK.lastAt=act=='pick'and o.id or nil,os.clock()
end
end
local hv=animate('lh'..o.id,hov and 1 or 0,14)
local sl=animate('ls'..o.id,o.sel and 1 or 0,14)
imgui.SetCursorScreenPos(V2(x,y))
imgui.PushStyleVarVec2(imgui.StyleVar.WindowPadding,V2(0,0))
imgui.BeginChild('##c'..o.id,V2(w,h),false,FLAGS)
imgui.PopStyleVar()
local dl,r,cap=imgui.GetWindowDrawList(),rad(),D(41)
local a,b=V2(x+1,y+1),V2(x+w-1,y+h-1)
dl:AddRectFilled(a,b,u32(lerpColor(T.card,T.accent,0.06+0.10*hv+0.14*sl)),r)
shine(dl,a,b,h*0.75,D(24),0.12+0.16*hv)
if o.gold then shine(dl,a,b,h*0.6,D(30),0.10+0.14*hv,GOLD)end
dl:PushClipRect(V2(a.x+1,a.y+1),V2(b.x-1,b.y-cap),true)
o.pic(dl,x,y,w,h-cap,hv)
dl:PopClipRect()
dl:AddRectFilled(V2(a.x,b.y-cap),b,u32(T.bg,0.72),r,12)
dl:AddText(V2(x+D(9),b.y-cap+D(3)),u32(T.text),fit(o.title,w-D(o.gold and 36 or 18)))
if o.gold then star(dl,b.x-D(14),b.y-cap+D(12),D(6),u32(GOLD,0.95),true)end
local badge=o.worn and'надет'or o.badge
local bw=badge and imgui.CalcTextSize(badge).x+D(8)or 0
dl:AddText(V2(x+D(9),b.y-D(19)),u32(T.dim),fit(o.sub,w-D(18)-bw))
if badge then dl:AddText(V2(b.x-bw-D(1),b.y-D(19)),u32(o.worn and T.accent2 or{1,0.70,0.35},o.worn and 1 or 0.85),badge)end
if o.fav or o.fav~=nil and hv>0.05 then
star(dl,sx,sy,D(8),u32(o.fav and{1,0.80,0.30}or onStar and WHITE or T.dim,o.fav and 1 or hv),o.fav)
end
dl:AddRect(a,b,u32(o.worn and T.accent2 or o.gold and lerpColor(GOLD,T.accent2,sl)or lerpColor(T.accent,T.accent2,0.5),o.worn and 0.95 or 0.18+0.35*hv+0.6*sl),r,RC_ALL,o.worn and 2 or 1+sl)
imgui.EndChild()
return act
end
local function grid(key,rows,w,h,cw,ratio,empty,make,hit)
imgui.BeginChild('##g'..key,V2(w,h),false)
if LK.top then imgui.SetScrollY(0);LK.top=nil end
local p0,gp=imgui.GetCursorScreenPos(),D(10)
local inner=w-D(12)
local cols=max(2,floor((inner+gp)/(cw+gp)))
local tw=floor((inner-gp*(cols-1))/cols)
local th=floor(tw*ratio)+D(41)
local lines,y0=math.ceil(#rows/cols),imgui.GetScrollY()
if#rows==0 then centered(imgui.GetWindowDrawList(),p0.x,p0.y+h*0.4,inner,empty)end
for line=max(0,floor(y0/(th+gp))),min(lines-1,floor((y0+h)/(th+gp)))do
for c=0,cols-1 do
local it=rows[line*cols+c+1]
if it then
local act=tile(make(it),p0.x+c*(tw+gp),p0.y+line*(th+gp),tw,th)
if act then hit(it,act)end
end
end
end
imgui.SetCursorScreenPos(p0)
imgui.Dummy(V2(inner,max(1,lines*(th+gp)-gp)))
imgui.EndChild()
end
local function skinId()
local id=LK.page==1 and SK.ui.sel or SC.skin>=0 and SC.skin or A.base
if not id and doesCharExist(PLAYER_PED)then id=getCharModel(PLAYER_PED)end
return id
end
local function dressed()
if LK.page==2 and U.sel then return AC.isWorn(U.sel)and cfg.worn or AC.with(U.sel),U.sel end
if LK.page==3 and U.set then return AC.SETS[U.set].ids end
if LK.page==4 and U.mine and cfg.sets[U.mine]then return cfg.sets[U.mine].ids end
return cfg.worn
end
local function look(back)
LK.goal,LK.spin=back and pi-0.45 or-0.38,os.clock()+4
LK.zoom,LK.cy=1,nil
end
LK.look=look
local function preview(dl,p,w,h)
shine(dl,V2(p.x,p.y+1),V2(p.x+w,p.y+h),h*0.8,D(40),0.18)
imgui.SetCursorScreenPos(p)
imgui.InvisibleButton('##skbig',V2(w,h))
local io,hov,now=imgui.GetIO(),imgui.IsItemHovered(),os.clock()
local id=skinId()
local m=id and SK.want(id)
if m and m.bad then m=SK.want(7)end
local S=m and m.M
if not S then
if m and not m.bad then wheel(dl,p.x+w/2,p.y+h/2,D(18))else centered(dl,p.x,p.y+h/2,w,'Зайди на сервер, чтобы увидеть персонажа')end
return
end
local list,focus=dressed()
local with,wait,F={},0,nil
local hi,lo,deep=S.hi,S.lo,0
for _,u in ipairs(AC.units(list))do
local d3,bad=AC.onBody(u,S)
if d3 then
with[#with+1]=d3
hi,lo,deep=max(hi,d3.hi),min(lo,d3.lo),max(deep,d3.deep)
if u==focus then F=d3 end
elseif not bad then wait=wait+1 end
end
local H=S.hi-S.lo
local full=min(H*1.75,max((hi-lo)*1.07,deep*2*h/w*0.92,H*1.07))
local size,mid=full,(min(hi,S.hi+H*0.6)+max(lo,S.lo-H*0.1))/2
if F and LK.page==2 and not LK.wide then
size=min(full,max((F.hi-F.lo)*2.4,H*0.62))
mid=min(S.hi+H*0.06+(F.hi>S.hi and F.hi-S.hi or 0)-size/2,max(S.lo-H*0.03+size/2,(F.hi+F.lo)/2))
if LK.faced~=focus then LK.faced=focus;LK.goal,LK.spin=F.z<-0.06 and pi-0.45 or-0.38,now+4 end
end
if hov and io.MouseWheel~=0 then
local k=LK.zoom
LK.zoom=clamp(k*(io.MouseWheel>0 and 1.15 or 1/1.15),1,4)
local y=0.5-(io.MousePos.y-p.y)/h
LK.cy=(LK.cy or 0)+y*size/k-y*size/LK.zoom
end
if LK.zoom<=1.001 then LK.cy=nil end
if imgui.IsItemActive()then
LK.yaw,LK.goal,LK.spin=LK.yaw+io.MouseDelta.x*0.012,nil,now+3
if LK.zoom>1 then LK.cy=clamp((LK.cy or 0)+io.MouseDelta.y/h*size/LK.zoom,-full/2,full/2)end
elseif LK.goal then
local d=(LK.goal-LK.yaw+pi)%(2*pi)-pi
LK.yaw=HH.animOn()and LK.yaw+d*min(1,frameDt*7)or LK.goal
if abs(d)<0.01 then LK.goal=nil end
elseif HH.animOn()and now>(LK.spin or 0)then LK.yaw=LK.yaw+min(0.05,io.DeltaTime)*0.5 end
local k=HH.animOn()and LK.size and min(1,frameDt*9)or 1
LK.size,LK.mid=lerp(LK.size or size,size,k),lerp(LK.mid or mid,mid,k)
local sz=LK.size/LK.zoom
local top=LK.mid+(LK.cy or 0)+sz/2
LK.rt=L.shot(S,LK.yaw,top,sz,w*2,h*2,LK.rt,#with>0 and with or nil)
local gpu=LK.rt and LK.rt.tex
dl:PushClipRect(p,V2(p.x+w,p.y+h),true)
local cx,cy,e=p.x+w/2,p.y+(top-S.lo)/sz*h,H*0.36/sz*h
for i=1,5 do
local q=e*i/5
for j=0,23 do dl:PathLineTo(V2(cx+cos(j/12*pi)*q,cy+sin(j/12*pi)*q*0.22))end
dl:PathFillConvex(u32(T.accent,0.05))
end
local al=floor(255*min(1,(now-m.born)*5)*curAlpha)
if gpu then L.picture(dl,LK.rt,cx,p.y,h,al)
else
LK.F=L.bake(S,LK.yaw,top,sz,sz*w/h,LK.F)
L.draw(dl,S,LK.F,cx,p.y,h,al)
end
dl:PopClipRect()
if wait>0 then wheel(dl,p.x+w-D(20),p.y+D(20),D(9))end
if hov and LK.zoom<=1 then centered(dl,p.x,p.y+h-D(20),w,'Мышь крутит, колесо приближает')end
end
local pt={}
local function row(label,key,x,y,w)
imgui.GetWindowDrawList():AddText(V2(x,y+(tgH()-imgui.GetTextLineHeight())/2),u32(T.text),fit(label,w-tgW()-D(8)))
imgui.SetCursorScreenPos(V2(x+w-tgW(),y))
pt[key]=pt[key]or imgui.new.bool(false)
pt[key][0]=C[key]
if Toggle('ac'..key,pt[key])then C[key]=pt[key][0];dirty=true end
end
local HOW={server={'Место как на сервере',GREEN},own={'Место настроено тобой',GREEN},list={'Место проверенное',{0.55,0.85,1}},
calc={'Место рассчитано по модели',{0.55,0.85,1}},guess={'Место примерное',{1,0.78,0.35}}}
local function putSet(list,name)
local miss=AC.putOn(list)
if miss>0 then HH.toast('Аксессуары','Сет «'..name..'»: не поместилось вещей '..miss..'.','warn',8)
elseif not C.hide and next(AC.all[AC.state.id]or{})then HH.toast('Аксессуары','Свои настоящие вещи тоже видно. Чтобы остался только сет, включи «Скрывать настоящие».','info',7)end
end
local function sameSet(l)
if#cfg.worn==0 then return false end
local n=0
for _,id in ipairs(l)do if AC.isWorn(id)then n=n+1 end end
return n==#cfg.worn and n>=min(#l,#cfg.worn)and n>#l/2
end
local function side(w,h)
local p,dl,r=imgui.GetCursorScreenPos(),imgui.GetWindowDrawList(),rad()
local page,bt=LK.page,D(34)
local ph=h-(page==1 and D(64)+bt*2 or D(120)+bt)
dl:AddRectFilled(p,V2(p.x+w,p.y+h),u32(T.card,0.9),r)
preview(dl,p,w,ph)
local x,y,iw=p.x+D(14),p.y+ph+D(6),w-D(28)
local function head(title,sub,col)
pushFont(fonts.h);dl:AddText(V2(x,y),u32(T.text),fit(title,iw));popFont(fonts.h)
dl:AddText(V2(x,y+D(23)),u32(col or T.dim),fit(sub,iw))
y=y+D(45)
end
local half=floor((iw-D(8))/2)
local function pair(a,ka,ida,b,kb,idb)
imgui.SetCursorScreenPos(V2(x,y))
local one=Button(a,half,bt,ka,ida)
imgui.SetCursorScreenPos(V2(x+iw-half,y))
local two=Button(b,half,bt,kb,idb)
y=y+bt+D(8)
return one,two
end
if page==1 then
local id=SK.ui.sel or SC.skin>=0 and SC.skin or A.base
local it=id and SK.byId[id]
if it then
head(it.name,'Скин '..id..(id==A.base and', твой настоящий'or''))
local worn=id==SC.skin or SC.skin<0 and id==A.base
imgui.SetCursorScreenPos(V2(x,y))
if Button(worn and(id==A.base and'Это твой скин'or'Надет')or'Надеть',iw,bt,worn and'secondary'or'primary','skwear')and not worn then
if id==A.base then SK.reset()else SK.wear(id)end
end
imgui.SetCursorScreenPos(V2(x,y+bt+D(8)))
if SC.skin>=0 then
if Button('Вернуть свой',iw,bt,'secondary','skback')then SK.reset();SK.ui.sel=A.base end
elseif Button(SK.isFav(id)and'Убрать из избранного'or'В избранное',iw,bt,'secondary','skfav')then SK.favToggle(id)end
else centered(dl,p.x,y+D(20),w,'Выбери скин слева')end
else
local set=page==3 and U.set and AC.SETS[U.set]or page==4 and U.mine and cfg.sets[U.mine]
if page==2 and U.sel and AC.item(U.sel)then
local id,it=U.sel,AC.item(U.sel)
local how=HOW[select(2,AC.place(id))]
head(it.name,AC.trouble(id)and AC.isWorn(id)and'Не видно: '..AC.trouble(id)or how[1],AC.isWorn(id)and AC.trouble(id)and{1,0.55,0.45}or how[2])
local worn=AC.isWorn(id)
local full,cx0=iw,x+iw-bt
iw=iw-bt-D(8);half=floor((iw-D(8))/2)
local yy=y
local a,b=pair(worn and'Снять'or'Надеть',worn and'secondary'or'primary',worn and'acoff'or'acon','Поправить','secondary','acedit')
iw=full
if a then if worn then AC.remove(id)else AC.wear(id)end end
if b then LK.editStart(id)end
imgui.SetCursorScreenPos(V2(cx0,yy))
if Button('',bt,bt,'secondary','accol')then LK.paintStart(id)end
hoverFx('Перекрасить')
local c,q,mx,my=AC.color(id),D(9),cx0+bt/2,yy+bt/2
if c and c[1]~=0 then dl:AddCircleFilled(V2(mx,my),q,bit.band(c[1],0xFFFFFF)+0xFF000000,24)
else
for k=0,5 do
dl:PathLineTo(V2(mx,my));dl:PathArcTo(V2(mx,my),q,k/3*pi,(k+1.06)/3*pi,6)
dl:PathFillConvex(u32(WHEEL[k+1]))
end
end
dl:AddCircle(V2(mx,my),q,u32(WHITE,0.7),24,1)
elseif set then
head(set.name,'Вещей в сете: '..#set.ids)
local on=sameSet(set.ids)
local a,b=pair(on and'Надет'or'Надеть сет',on and'secondary'or'primary','acsetwear','Снять всё','secondary','acall')
if a and not on then putSet(set.ids,set.name)end
if b then AC.clear()end
else
head(#cfg.worn>0 and'На тебе вещей: '..#cfg.worn or'Пока ничего не надето',page==2 and'Выбери вещь слева'or'Выбери сет слева')
if#cfg.worn>0 then
imgui.SetCursorScreenPos(V2(x,y))
if Button('Снять всё',iw,bt,'secondary','acall')then AC.clear()end
end
y=y+bt+D(8)
end
row('Скрывать настоящие','hide',x,y,iw)
row('Надевать после входа','auto',x,y+D(29),iw)
end
dl:AddRect(p,V2(p.x+w,p.y+h),u32(lerpColor(T.accent,T.accent2,0.5),0.25),r,RC_ALL,1)
end
local function strip(list,text,w,can)
local p,dl=imgui.GetCursorScreenPos(),imgui.GetWindowDrawList()
dl:AddText(p,u32(T.dim),fit(text,w))
local gp,y=D(6),p.y+D(21)
local n=max(floor((w+gp)/(D(46)+gp)),#list)
local s=min(D(48),floor((w-gp*(n-1))/n))
local out
for i=1,n do
local id,x=list[i],p.x+(i-1)*(s+gp)
local a,b=V2(x,y),V2(x+s,y+s)
if id then
imgui.SetCursorScreenPos(a)
local click=imgui.InvisibleButton('##acw'..i,V2(s,s))
local hov,io=imgui.IsItemHovered(),imgui.GetIO()
local onX=can and hov and io.MousePos.x>b.x-s*0.42 and io.MousePos.y<a.y+s*0.42
if click then
if onX then out=id else LK.page,U.sel,U.edit=2,id,nil;look(false);LK.faced=nil end
end
hoverFx(onX and'Снять: '..AC.name(id)or AC.name(id)..(AC.trouble(id)and can and' - '..AC.trouble(id)or''))
dl:AddRectFilled(a,b,u32(lerpColor(T.card,T.accent,hov and 0.25 or 0.08),0.95),D(9))
if AC.item(id)then AC.thumb(dl,id,x,y,s,s,1,curAlpha)else centered(dl,x,y+s*0.35,s,'?')end
local bad=can and AC.trouble(id)
dl:AddRect(a,b,u32(bad and{1,0.5,0.4}or U.sel==id and LK.page==2 and T.accent2 or T.accent,bad and 0.9 or hov and 0.8 or 0.35),D(9),RC_ALL,1)
if can and hov then
local cx,cy,k,c=b.x-s*0.2,a.y+s*0.2,D(4),u32(onX and{1,0.45,0.45}or WHITE)
dl:AddCircleFilled(V2(cx,cy),D(8),u32(T.bg,0.9),16)
dl:AddLine(V2(cx-k,cy-k),V2(cx+k,cy+k),c,1.6);dl:AddLine(V2(cx+k,cy-k),V2(cx-k,cy+k),c,1.6)
end
else dl:AddRect(a,b,u32(T.accent,0.13),D(9),RC_ALL,1)end
end
if out then AC.remove(out)end
end
local STRIP=D(48)+D(21)
local function skins(p,w,h)
local K,fh=SK.ui,D(32)
local t=tabs({'Все','Мужские','Женские','Arizona','Избранные'},K.tab,w,fh,'sktab')
if t~=K.tab then K.tab=t;LK.top=true end
imgui.SetCursorScreenPos(V2(p.x,p.y+fh+D(8)))
local ch,b=search('##skq',w,'Номер или название скина')
if ch then K.q=HH.ffi.string(b);LK.top=true end
local y=p.y+fh*2+D(16)
imgui.SetCursorScreenPos(V2(p.x,y))
local gh=h-(y-p.y)
grid('sk',SK.rows(),w,gh,D(116),1.0,not SK.ready and(SK.err and'Список скинов не собрался, пришли moonloader.log'or'Собираю список скинов...')
or K.tab==5 and K.q==''and'Нажми на звёздочку у скина, и он появится здесь'or'Ничего не нашлось',function(it)
return{id='sk'..it.id,title=it.name,sub='№ '..it.id,worn=it.id==SC.skin or SC.skin<0 and it.id==A.base,sel=K.sel==it.id,fav=SK.isFav(it.id),
pic=function(dl,x,yy,tw,th,hv)
local m=SK.want(it.id)
if m.M then
local M,ih=m.M,th*(1+0.04*hv)
local HH_,al=M.hi-M.lo,floor(255*min(1,(os.clock()-m.born)*5)*curAlpha)
if not(m.rt and m.rt.tex)then m.rt=L.shot(M,-0.38,M.hi+HH_*0.035,HH_*0.44,(tw+D(6))*2,th*2)end
if m.rt and m.rt.tex then L.picture(dl,m.rt,x+tw/2,yy+D(3)-(ih-th)*0.2,ih,al)
else
m.F=m.F or L.bake(M,-0.38,M.hi+HH_*0.035,HH_*0.44,HH_*0.42)
L.draw(dl,M,m.F,x+tw/2,yy+D(3),ih,al)
end
elseif m.bad then centered(dl,x,yy+th/2-D(8),tw,'нет картинки')
else wheel(dl,x+tw/2,yy+th/2,D(13))end
end}
end,function(it,act)
if act=='fav'then SK.favToggle(it.id);return end
K.sel=it.id
look(false)
if act=='double'then SK.wear(it.id)end
end)
end
function SK.status()
if SK.rival()then return'Работает отдельный SkinChanger.lua. Удали его из папки moonloader.'end
if SC.skin>=0 and A.base and isCharInAnyCar(PLAYER_PED)and getCharModel(PLAYER_PED)~=SC.skin then return'Скин сменится, когда выйдешь из машины.'end
end
local function acRows()
local key=U.tab..'|'..U.q..'|'..(AC.rev or 0)..(C.exact and'1'or'0')
if U.key==key then return U.rows end
local words,out,hidden={},{},0
for w in L.lower(U.q):gmatch('%S+')do words[#words+1]=w end
for _,it in ipairs(AC.list)do
local ok=U.tab==1 or U.tab==it.tab or U.tab==7 and cfg.fav[it.id]or U.tab==8 and it.samp
for _,w in ipairs(words)do ok=ok and it.hay:find(w,1,true)end
if ok and U.tab~=7 and not AC.isWorn(it.id)and not AC.exact(it.id)then
hidden=hidden+1
ok=not C.exact
end
if ok then out[#out+1]=it end
end
local n=tonumber(U.q)
if n then for i=#out,1,-1 do if out[i].num==n then table.insert(out,1,table.remove(out,i));break end end end
U.key,U.rows,U.hidden=key,out,hidden
return out
end
AC.rows=acRows
local function acsPage(p,w,h)
local fh,bh=D(32),imgui.GetFrameHeight()
local names={'Все','Голова','Лицо','Спина','Тело','Руки','SA-MP',w<D(500)and'Избр.'or'Избранные'}
local n=U.tab==7 and 8 or U.tab==8 and 7 or U.tab
local t=tabs(names,n,w,fh,'actab')
t=t==7 and 8 or t==8 and 7 or t
if t~=U.tab then U.tab=t;LK.top=true end
local rows=acRows()
local sw,hw=D(150),(U.hidden or 0)>0 and D(120)or 0
imgui.SetCursorScreenPos(V2(p.x,p.y+fh+D(8)))
local ch,b=search('##acq',w-sw-D(8)-(hw>0 and hw+D(8)or 0),'Номер или название вещи')
if ch then U.q=HH.ffi.string(b);LK.top=true end
imgui.SetCursorScreenPos(V2(p.x+w-sw,p.y+fh+D(8)))
if Button(({'Сначала новые','Сначала старые','По алфавиту'})[C.sort]or'Сначала новые',sw,bh,'secondary','acsort')then
C.sort=C.sort%3+1
dirty,LK.top=true,true
AC.arrange(AC.list)
end
if hw>0 then
imgui.SetCursorScreenPos(V2(p.x+w-sw-D(8)-hw,p.y+fh+D(8)))
if Button(C.exact and'Без места: '..U.hidden or'Все вещи',hw,bh,C.exact and'secondary'or'primary','acexact')then C.exact=not C.exact;dirty,LK.top=true,true end
hoverFx('Вещи, место которых неизвестно: их придётся поправить самому')
end
local y=p.y+fh+bh+D(16)
imgui.SetCursorScreenPos(V2(p.x,y))
local empty=AC.rival()and'Удали VisualAccessories.lua из папки moonloader: аксессуары теперь внутри хелпера'
or#AC.list==0 and(AC.fetchBad and'Список не скачался. Проверь интернет и перезапусти игру'or'Скачиваю список аксессуаров Arizona...')
or U.tab==7 and U.q==''and'Нажми на звёздочку у вещи, и она появится здесь'or'Ничего не нашлось'
grid('ac',rows,w,h-(y-p.y),D(116),0.80,empty,function(it)
return{id='ac'..it.id,title=it.name,sub='№ '..it.num..(it.pair and', пара'or''),worn=AC.isWorn(it.id),sel=U.sel==it.id,fav=cfg.fav[it.id]==true,
badge=not AC.exact(it.id)and'место ?'or nil,pic=function(dl,x,yy,tw,th,hv)AC.thumb(dl,it.id,x,yy+D(2),tw,th-D(2),1+0.05*hv,curAlpha)end}
end,function(it,act)
if act=='fav'then
cfg.fav[it.id]=not cfg.fav[it.id]or nil
AC.rev=AC.rev+1
AC.touch()
return
end
U.sel,LK.faced,LK.zoom=it.id,nil,1
if act=='double'then if AC.isWorn(it.id)then AC.remove(it.id)else AC.wear(it.id)end end
end)
end
local function setsPage(p,w,h)
grid('set',AC.SETS,w,h,D(150),0.72,'',function(s)
local i=0
for k,q in ipairs(AC.SETS)do if q==s then i=k end end
return{id='acset'..i,title=s.name,sub='Вещей: '..#s.ids,gold=true,worn=sameSet(s.ids),sel=U.set==i,
pic=function(dl,x,yy,tw,th,hv)
if AC.item(s.hero)then AC.thumb(dl,s.hero,x,yy+D(4),tw,th-D(6),1+0.06*hv,curAlpha)
else centered(dl,x,yy+th/2-D(8),tw,AC.ready and'нет в игре'or'...')end
end}
end,function(s,act)
for k,q in ipairs(AC.SETS)do if q==s then U.set=k end end
look(false)
if act=='double'then putSet(s.ids,s.name)end
end)
end
local function minePage(p,w,h)
local bw=D(180)
local _,b=search('##acname',w-bw-D(8),'Название, например «На каждый день»')
imgui.SetCursorScreenPos(V2(p.x+w-bw,p.y))
if Button('Сохранить надетое',bw,imgui.GetFrameHeight(),#cfg.worn>0 and'primary'or'secondary','acsave')then
if#cfg.worn==0 then HH.toast('Аксессуары','Сначала надень вещи, потом сохрани их сетом.','warn',5)
else
local name=AC.setName(HH.ffi.string(b))
if name==''then name='Сет '..#cfg.sets+1 end
local to
for i,s in ipairs(cfg.sets)do if s.name==name then to=s;U.mine=i end end
if not to then to={name=name};cfg.sets[#cfg.sets+1]=to;U.mine=#cfg.sets end
to.ids={unpack(cfg.worn)}
b[0]=0
AC.touch()
end
end
imgui.SetCursorScreenPos(V2(p.x,p.y+D(42)))
imgui.BeginChild('##acsets',V2(w,h-D(42)),false)
local q,dl=imgui.GetCursorScreenPos(),imgui.GetWindowDrawList()
if#cfg.sets==0 then centered(dl,q.x,q.y+h*0.35,w,'Надень вещи и сохрани их сетом, потом он наденется одной кнопкой')end
local ch,gp,kill=D(92),D(10),nil
local iw=w-D(12)
for i,s in ipairs(cfg.sets)do
local y,sel,on=q.y+(i-1)*(ch+gp),U.mine==i,sameSet(s.ids)
imgui.SetCursorScreenPos(V2(q.x,y))
local click=imgui.InvisibleButton('##acmy'..i,V2(iw-D(116),ch))
local hv=animate('acmy'..i,(imgui.IsItemHovered()or sel)and 1 or 0,14)
if click then U.mine=i;look(false)end
if y+ch>p.y and y<p.y+h then
dl:AddRectFilled(V2(q.x,y),V2(q.x+iw,y+ch),u32(lerpColor(T.card,T.accent,0.06+0.1*hv),0.95),rad())
dl:AddRect(V2(q.x,y),V2(q.x+iw,y+ch),u32(on and T.accent2 or T.accent,on and 0.9 or 0.25+0.5*hv),rad(),RC_ALL,on and 2 or 1)
dl:AddText(V2(q.x+D(14),y+D(9)),u32(T.text),fit(s.name,iw-D(140)))
local ts=D(46)
local n=floor((iw-D(140))/(ts+D(6)))
for k=1,min(#s.ids,n)do
local x=q.x+D(14)+(k-1)*(ts+D(6))
dl:AddRectFilled(V2(x,y+D(36)),V2(x+ts,y+D(36)+ts),u32(T.bg,0.6),D(8))
if k==n and#s.ids>n then centered(dl,x,y+D(50),ts,'+'..#s.ids-n+1)
elseif AC.item(s.ids[k])then AC.thumb(dl,s.ids[k],x,y+D(36),ts,ts,1,curAlpha)end
end
local bx,bh=q.x+iw-D(110),D(32)
imgui.SetCursorScreenPos(V2(bx,y+D(11)))
if Button(on and'Надет'or'Надеть',D(98),bh,on and'secondary'or'primary','acmyset'..i)and not on then U.mine=i;putSet(s.ids,s.name)end
imgui.SetCursorScreenPos(V2(bx,y+D(49)))
local sure=U.kill==i and os.clock()-U.killAt<3
if Button(sure and'Точно?'or'Удалить',D(98),bh,sure and'danger'or'secondary','acdel'..i)then
if sure then kill=i else U.kill,U.killAt=i,os.clock()end
end
end
end
if kill then table.remove(cfg.sets,kill);U.kill,U.mine=nil,nil;AC.touch()end
imgui.SetCursorScreenPos(q)
imgui.Dummy(V2(iw,max(1,#cfg.sets*(ch+gp))))
imgui.EndChild()
end
local BONES={{2,'Голова'},{17,'Шея'},{1,'Спина и грудь'},{15,'Ключица левая'},{16,'Ключица правая'},{3,'Плечо левое'},{4,'Плечо правое'},{13,'Предплечье левое'},{14,'Предплечье правое'},
{5,'Кисть левая'},{6,'Кисть правая'},{7,'Бедро левое'},{8,'Бедро правое'},{12,'Голень левая'},{11,'Голень правая'},{9,'Стопа левая'},{10,'Стопа правая'},{18,'Челюсть'}}
local E={}
LK.E=E
function LK.editStart(id)
E.id,E.v,E.now,E.turn,E.old=id,{unpack((AC.placeOf(id)),1,12)},nil,{},cfg.pos[id]
if U.paint then LK.paintStop()end
U.edit=true
end
function LK.editStop()
if E.now then AC.refresh(E.id)end
U.edit,E.id,E.now=nil,nil,nil
end
local function angles(R)
local b=math.asin(max(-1,min(1,R[3])))
local a,c
if abs(R[3])<0.99999 then a,c=math.atan2(-R[6],R[9]),math.atan2(-R[2],R[1])
else a,c=math.atan2(R[8],R[5]),0 end
return math.deg(a),math.deg(b),math.deg(c)
end
AC.angles=angles
local function spin(v,axis,deg)
local P,B,o=AC.matrix(axis==1 and deg or 0,axis==2 and deg or 0,axis==3 and deg or 0),AC.matrix(v[5],v[6],v[7]),{}
for i=0,2 do for j=1,3 do o[i*3+j]=P[i*3+1]*B[j]+P[i*3+2]*B[3+j]+P[i*3+3]*B[6+j]end end
v[5],v[6],v[7]=angles(o)
end
local function hold(text,w,key)
local hit=Button(text,w,D(28),'secondary',key)
if not imgui.IsItemActive()then if E.hold==key then E.hold=nil end;return hit and E.long~=key end
if E.hold~=key then E.hold,E.from,E.long=key,os.clock(),nil end
if os.clock()-E.from>0.35 then E.long=key;return true end
end
local function ruler(key,x,y,w,val,per,mark)
imgui.SetCursorScreenPos(V2(x,y))
imgui.InvisibleButton('##acrl'..key,V2(w,D(28)))
local dl,io=imgui.GetWindowDrawList(),imgui.GetIO()
local act,hov,add=imgui.IsItemActive(),imgui.IsItemHovered(),0
if act and E.grab==key and io.MouseDelta.x~=0 then add=io.MouseDelta.x/S*per*(io.KeyShift and 0.2 or 1)end
if act then E.grab=key elseif E.grab==key then E.grab=nil end
local a,b,mid,gap=V2(x,y),V2(x+w,y+D(28)),x+w/2,mark/per*S
dl:AddRectFilled(a,b,u32(T.bg,0.9),D(7))
dl:PushClipRect(a,b,true)
for q=math.ceil((val-w/2/S*per)/mark),floor((val+w/2/S*per)/mark)do
local lx,big=mid+(q*mark-val)/mark*gap,q%5==0
dl:AddLine(V2(lx,y+D(big and 7 or 11)),V2(lx,y+D(big and 21 or 17)),u32(q==0 and T.accent2 or T.dim,big and 0.8 or 0.4),1)
end
dl:PopClipRect()
dl:AddLine(V2(mid,y+D(3)),V2(mid,y+D(25)),u32(act and WHITE or T.accent2),2)
dl:AddRect(a,b,u32(T.accent,act and 0.9 or hov and 0.6 or 0.25),D(7),RC_ALL,1)
return add
end
local function editPage(p,w,h)
local id,v,dl,touched=E.id,E.v,imgui.GetWindowDrawList(),false
local it=AC.item(id)
if not it then LK.editStop();return end
pushFont(fonts.h);dl:AddText(p,u32(T.text),fit(it.name,w));popFont(fonts.h)
dl:AddText(V2(p.x,p.y+D(25)),u32(T.dim),fit(AC.isWorn(id)and'Тяни линейку, с Shift точнее. В игре меняется сразу'or'Тяни линейку, с Shift точнее. Результат справа',w))
local y=p.y+D(56)
local k,name=3,'Кость '..v[1]
for i,b in ipairs(BONES)do if b[1]==v[1]then k,name=i,b[2]end end
imgui.SetCursorScreenPos(V2(p.x,y))
if Button('<',D(36),D(32),'secondary','acbl')then v[1]=BONES[(k-2)%#BONES+1][1];touched=true end
imgui.SetCursorScreenPos(V2(p.x+w-D(36),y))
if Button('>',D(36),D(32),'secondary','acbr')then v[1]=BONES[k%#BONES+1][1];touched=true end
dl:AddRectFilled(V2(p.x+D(42),y),V2(p.x+w-D(42),y+D(32)),u32(T.bg,0.6),D(7))
centered(dl,p.x,y+D(8),w,'Держится за: '..name)
y=y+D(46)
local gp=D(16)
local cw=floor((w-gp)/2)
local function head(x,yy,label,text)
dl:AddText(V2(x,yy),u32(T.dim),label)
dl:AddText(V2(x+cw-imgui.CalcTextSize(text).x,yy),u32(T.text),text)
end
local function line(n,label,i,fmt,step,per,mark)
local x,yy,right,add=p.x,y+n*D(58),i==8 and D(46)or 0,0
head(x,yy,label,string.format(fmt,abs(v[i])<5e-4 and 0 or v[i]))
yy=yy+D(20)
imgui.SetCursorScreenPos(V2(x,yy))
if hold('-',D(28),'acm'..i)then add=-step end
imgui.SetCursorScreenPos(V2(x+cw-D(28)-right,yy))
if hold('+',D(28),'acp'..i)then add=step end
add=add+ruler(i,x+D(34),yy,cw-D(68)-right,v[i],per,mark)
if add~=0 then v[i]=v[i]+add;touched=true end
end
line(0,'Ниже - выше',2,'%.3f',0.005,0.002,0.02)
line(1,'Назад - вперёд',3,'%.3f',0.005,0.002,0.02)
line(2,'Вправо - влево',4,'%.3f',0.005,0.002,0.02)
local was={v[8],v[9],v[10]}
line(3,'Размер',8,'%.2f',0.01,0.004,0.05)
if v[8]~=was[1]then
v[8]=clamp(v[8],0.05,8)
v[9],v[10]=was[2]*v[8]/was[1],was[3]*v[8]/was[1]
end
imgui.SetCursorScreenPos(V2(p.x+cw-D(40),y+3*D(58)+D(20)))
if Button('1:1',D(40),D(28),'secondary','acone')then v[8],v[9],v[10]=1,1,1;touched=true end
hoverFx('Исходный размер модели')
for i,t in ipairs({{'Повернуть вокруг себя',1},{'Наклонить вперёд - назад',3},{'Наклонить вбок',2}})do
local x,yy,turn,add=p.x+cw+gp,y+(i-1)*D(58),E.turn[i]or 0,0
head(x,yy,t[1],string.format('%d°',floor(turn+0.5)))
yy=yy+D(20)
imgui.SetCursorScreenPos(V2(x,yy))
if Button('-90',D(40),D(28),'secondary','acr'..i..'l')then add=-90 end
imgui.SetCursorScreenPos(V2(x+cw-D(40),yy))
if Button('+90',D(40),D(28),'secondary','acr'..i..'r')then add=90 end
add=add+ruler('t'..i,x+D(46),yy,cw-D(92),turn,0.5,5)
if add~=0 then spin(v,t[2],add);E.turn[i]=(turn+add+180)%360-180;touched=true end
end
local bx,by=p.x+cw+gp,y+3*D(58)+D(20)
imgui.SetCursorScreenPos(V2(bx,by))
if Button(LK.wide and'Показать ближе'or'Показать целиком',cw,D(28),'secondary','acwide')then LK.wide=not LK.wide or nil;LK.zoom=1 end
local bh,third=D(36),floor((w-D(16))/3)
y=p.y+h-bh
imgui.SetCursorScreenPos(V2(p.x,y))
if Button('Отмена',third,bh,'secondary','acecancel')then
cfg.pos[id],E.now,touched=E.old,0,false
AC.touch();LK.editStop()
return
end
imgui.SetCursorScreenPos(V2(p.x+third+D(8),y))
if Button('Сбросить',third,bh,'secondary','acereset')then
cfg.pos[id],E.turn,touched,E.now=nil,{},false,E.now or os.clock()
E.v={unpack((AC.placeOf(id)),1,12)}
AC.touch()
end
imgui.SetCursorScreenPos(V2(p.x+w-third,y))
local done=Button('Готово',third,bh,'primary','aceok')
if touched then
cfg.pos[id]={unpack(v,1,12)}
E.now=E.now or os.clock()
AC.touch()
end
if E.now and os.clock()-E.now>=clamp((AC.state.cost or 0)*5,0,0.1)then E.now=nil;AC.refresh(id)end
if done then LK.editStop()end
end
local K={which=1}
LK.K=K
local SW={{255,255,255},{170,170,175},{95,95,100},{24,24,26},{130,80,45},{215,185,140},{255,45,45},{150,15,25},{255,145,35},{255,200,40},{255,245,110},
{165,235,60},{60,210,80},{15,110,45},{50,225,205},{110,200,255},{60,100,255},{20,35,130},{155,70,235},{85,25,140},{255,120,200},{235,30,130},{255,205,215}}
function LK.paintStart(id)
local c=cfg.color[id]
K.id,K.old,K.which,K.now=id,c and{c[1],c[2]},1,nil
if U.edit then LK.editStop()end
U.paint=true
end
function LK.paintStop()
if K.now then AC.refresh(K.id)end
U.paint,K.id,K.now=nil,nil,nil
end
local function setColor(c)
local o=AC.color(K.id)or{0,0}
cfg.color[K.id]={K.which==3 and o[1]or c,K.which==2 and o[2]or c}
AC.touch()
AC.repaint(K.id)
K.now=K.now or os.clock()
end
local function putColor(c)
cfg.color[K.id]=c
AC.touch()
AC.repaint(K.id)
K.now=K.now or os.clock()
end
local function paintPage(p,w,h)
local id,dl=K.id,imgui.GetWindowDrawList()
local it=AC.item(id)
if not it then LK.paintStop();return end
pushFont(fonts.h);dl:AddText(p,u32(T.text),fit(it.name,w));popFont(fonts.h)
dl:AddText(V2(p.x,p.y+D(25)),u32(T.dim),fit('Выбери готовый цвет или свой. Результат виден справа',w))
imgui.SetCursorScreenPos(V2(p.x,p.y+D(52)))
K.which=HH.segTabs({'Вся вещь','Первый цвет','Второй цвет'},K.which,w,'acwhich',D(32))
local c=AC.color(id)or{0,0}
local cur=K.which==3 and c[2]or c[1]
local n,gp,y=12,D(7),p.y+D(96)
local s=floor((w-gp*(n-1))/n)
for i=0,#SW do
local x,yy=p.x+i%n*(s+gp),y+floor(i/n)*(s+gp)
imgui.SetCursorScreenPos(V2(x,yy))
local hit=imgui.InvisibleButton('##acsw'..i,V2(s,s))
local hv=animate('acsw'..i,imgui.IsItemHovered()and 1 or 0,14)
local q=SW[i]
local val=q and AC.rgb(q[1],q[2],q[3])or 0
local a,b=V2(x+1-hv,yy+1-hv),V2(x+s-1+hv,yy+s-1+hv)
if q then dl:AddRectFilled(a,b,u32({q[1]/255,q[2]/255,q[3]/255}),D(7))
else
dl:AddRectFilled(a,b,u32(T.bg),D(7))
dl:AddLine(V2(x+D(6),yy+s-D(6)),V2(x+s-D(6),yy+D(6)),u32({1,0.35,0.35}),2)
hoverFx('Родной цвет')
end
local on=val==cur
dl:AddRect(a,b,u32(on and T.accent2 or WHITE,on and 1 or 0.15+0.35*hv),D(7),RC_ALL,on and 2.5 or 1)
if hit then setColor(val)end
end
y=y+(s+gp)*math.ceil((#SW+1)/n)+D(8)
K.buf=K.buf or imgui.new.float[3](1,1,1)
if K.seen~=cur or K.seenId~=id then
K.seen,K.seenId=cur,id
local v=cur==0 and 0xFFFFFF or bit.band(cur,0xFFFFFF)
K.buf[0],K.buf[1],K.buf[2]=bit.band(v,255)/255,bit.band(bit.rshift(v,8),255)/255,bit.band(bit.rshift(v,16),255)/255
end
local bh=D(36)
local ph=p.y+h-bh-D(12)-y
imgui.SetCursorScreenPos(V2(p.x,y))
imgui.PushItemWidth(min(w,max(D(120),ph+D(26))))
local F=imgui.ColorEditFlags
if imgui.ColorPicker3('##acpick',K.buf,F.NoSidePreview+F.NoSmallPreview+F.NoInputs+F.NoLabel)then
local v=AC.rgb(K.buf[0]*255+0.5,K.buf[1]*255+0.5,K.buf[2]*255+0.5)
setColor(v)
K.seen=v
end
imgui.PopItemWidth()
local third=floor((w-D(16))/3)
y=p.y+h-bh
imgui.SetCursorScreenPos(V2(p.x,y))
local done
if Button('Отмена',third,bh,'secondary','acpcancel')then putColor(K.old);done=true end
imgui.SetCursorScreenPos(V2(p.x+third+D(8),y))
if Button('Сбросить',third,bh,'secondary','acpreset')then putColor(nil)end
imgui.SetCursorScreenPos(V2(p.x+(third+D(8))*2,y))
if Button('Готово',third,bh,'primary','acpok')then done=true end
if K.now and os.clock()-K.now>=clamp((AC.state.cost or 0)*5,0.05,0.15)then K.now=nil;AC.refresh(id)end
if done then LK.paintStop()end
end
local function hat(dl,cx,cy,col,h)
dl:AddRectFilled(V2(cx-h*0.62,cy-h*0.9),V2(cx+h*0.62,cy+h*0.5),col,h*0.2)
dl:AddRectFilled(V2(cx-h*1.2,cy+h*0.42),V2(cx+h*1.2,cy+h*0.82),col,h*0.2)
dl:AddRectFilled(V2(cx-h*0.62,cy+h*0.02),V2(cx+h*0.62,cy+h*0.26),u32(T.bg,0.75))
end
local function big(id,x,y,w,h,title,sub,icon,on)
imgui.SetCursorScreenPos(V2(x,y))
local click=imgui.InvisibleButton('##b'..id,V2(w,h))
local hv=animate('lkh'..id,imgui.IsItemHovered()and 1 or 0,14)
local k=animate('lkb'..id,on and 1 or 0,12,on and 1 or 0)
local dl,r,a,b=imgui.GetWindowDrawList(),rad(),V2(x,y),V2(x+w,y+h)
dl:AddRectFilled(a,b,u32(lerpColor(T.card,T.accent,0.05+0.08*hv+0.16*k),0.95),r)
if k>0.01 then
GradRect(dl,a,b,T.accent,T.accent2,r,0.42*k)
dl:AddRectFilled(V2(x+r,b.y-D(3)),V2(x+w-r,b.y-1),u32(T.accent2,k),D(2))
end
dl:AddRect(a,b,u32(lerpColor(T.accent,T.accent2,0.5),0.22+0.3*hv+0.4*k),r,RC_ALL,1)
local cx,cy=x+D(28),y+h/2
dl:AddCircleFilled(V2(cx,cy),D(16),u32(lerpColor(T.bg,T.accent,0.15+0.25*k),0.9),28)
icon(dl,cx,cy,u32(lerpColor(T.dim,WHITE,max(k,hv*0.6))),D(8))
local tx,tw=x+D(54),w-D(64)
pushFont(fonts.h)
local th=imgui.GetTextLineHeight()
popFont(fonts.h)
local sh=imgui.GetTextLineHeight()
local ty=y+(h-th-sh-D(1))/2
pushFont(fonts.h);dl:AddText(V2(tx,ty),u32(lerpColor(T.text,WHITE,k)),fit(title,tw));popFont(fonts.h)
dl:AddText(V2(tx,ty+th+D(1)),u32(lerpColor(T.dim,WHITE,0.45*k)),fit(sub,tw))
return click
end
local function pages(x,y,w,h,names,cur)
local dl,r,res=imgui.GetWindowDrawList(),rad(),cur
local bw=w/#names
dl:AddRectFilled(V2(x,y),V2(x+w,y+h),u32(T.bg,0.65),r)
dl:AddRect(V2(x,y),V2(x+w,y+h),u32(T.accent,0.2),r,RC_ALL,1)
local at=animate('lkpos',cur,14,cur)
local ax=x+(at-1)*bw
dl:AddRectFilled(V2(ax+D(3),y+D(3)),V2(ax+bw-D(3),y+h-D(3)),u32(lerpColor(T.card,T.accent,0.55)),max(0,r-D(2)))
for i,name in ipairs(names)do
imgui.SetCursorScreenPos(V2(x+(i-1)*bw,y))
if imgui.InvisibleButton('##blkpage'..i+1,V2(bw,h))then res=i end
local hv=animate('lkp'..i,(imgui.IsItemHovered()or i==cur)and 1 or 0,14)
local s=fit(name,bw-D(12))
local ts=imgui.CalcTextSize(s)
dl:AddText(V2(x+(i-0.5)*bw-ts.x/2,y+(h-ts.y)/2),u32(lerpColor(T.dim,WHITE,hv)),s)
end
return res
end
local function goPage(n)
if U.edit then LK.editStop()end
if U.paint then LK.paintStop()end
if n>=2 then LK.sub=n end
LK.page,LK.top,LK.faced,LK.wide=n,true,nil,nil
look(false)
end
function LK.draw(w,h)
local p,gp=imgui.GetCursorScreenPos(),D(14)
local sw=min(D(290),floor(w*0.38))
local lw,ph=w-sw-gp,h<D(480)and D(46)or D(52)
if LK.page>=2 then LK.sub=LK.page end
local half,skin=floor((w-D(10))/2),SC.skin>=0 and SK.byId[SC.skin]
if big('lkpage1',p.x,p.y,half,ph,'Скины',skin and'Надет: '..skin.name or'Сейчас твой настоящий',function(...)drawIcon(8,...)end,LK.page==1)and LK.page~=1 then goPage(1)end
if big('lkacs',p.x+w-half,p.y,half,ph,'Аксессуары',#cfg.worn>0 and'Надето вещей: '..#cfg.worn or'Вещи, коллекции и твои сеты',hat,LK.page>=2)and LK.page==1 then goPage(LK.sub or 2)end
local top=p.y+ph+D(12)
local q=V2(p.x,top)
if LK.page>=2 then
local n=pages(p.x,top,lw,D(34),{'Все вещи','Коллекции',#cfg.sets>0 and'Мои сеты: '..#cfg.sets or'Мои сеты'},LK.page-1)+1
if n~=LK.page then goPage(n)end
q=V2(p.x,top+D(34)+D(9))
end
local body=p.y+h-q.y
local edit=LK.page==2 and(U.edit or U.paint)
imgui.SetCursorScreenPos(q)
if edit then(U.paint and paintPage or editPage)(q,lw,body)
else
body=body-STRIP-D(10)
if LK.page==1 then skins(q,lw,body)elseif LK.page==2 then acsPage(q,lw,body)elseif LK.page==3 then setsPage(q,lw,body)else minePage(q,lw,body)end
imgui.SetCursorScreenPos(V2(p.x,p.y+h-STRIP))
local set=LK.page==3 and U.set and AC.SETS[U.set]
if set then strip(set.ids,'Состав сета «'..set.name..'»',lw)
else
local s=LK.page==1 and SK.status()or AC.rival()and'Удали VisualAccessories.lua: он мешает аксессуарам хелпера'
if not s then
local n=#cfg.worn
s=n>0 and'На тебе вещей: '..#cfg.worn..'. Всё это видишь только ты'or'Двойной щелчок - надеть. Всё это видишь только ты'
for _,id in ipairs(cfg.worn)do if AC.state.over[id]or AC.state.over[id+5000000]then s='Не хватает мест: их заняли настоящие вещи. Включи «Скрывать настоящие»'end end
end
if AC.noNames and LK.page==2 and not AC.rival()then s=AC.fetchBad and'Список вещей Arizona не скачался. Проверь интернет и перезапусти игру'or'Скачиваю список вещей Arizona, пока видны только вещи SA-MP...'end
strip(cfg.worn,s,lw,true)
end
end
imgui.SetCursorScreenPos(V2(p.x+lw+gp,top))
side(sw,p.y+h-top)
imgui.SetCursorScreenPos(V2(p.x,p.y+h))
imgui.Dummy(V2(1,1))
end
function LK.tab(w)
LK.seen=os.clock()
imgui.SetCursorPosX(D(10))
LK.draw(w,imgui.GetWindowSize().y-D(20)-D(6)-imgui.GetStyle().ItemSpacing.y*2-1)
end
function LK.run()
local open=show and os.clock()-(LK.seen or-1)<0.3
if not open and LK.rt then LK.rt=nil;LK.size,LK.mid=nil,nil end
SK.tick(open)
AC.tick(open)
end
function LK.open(page)
if show and tab==LK.TAB and LK.page==page then setShow(false);return end
LK.page,LK.top=page,true
goTab(LK.TAB)
setShow(true)
end
end
HH.LOOK.TAB=HH.TAB.look
HH.LOOK.setup()
function main()
while not isSampAvailable()do wait(100)end
sampRegisterChatCommand('skins',function()HH.LOOK.open(1)end)
sampRegisterChatCommand('acs',function()HH.LOOK.open(2)end)
sampRegisterChatCommand(CMD,function()setShow(not show)end)
sampRegisterChatCommand('hhcap',function()
local f=HH.feat('captrain')
if not f then return end
f.enabled[0]=not f.enabled[0]
ini.features.captrain=f.enabled[0];dirty=true
HH.featChanged(f)
if not f.enabled[0]and HH.train.code then pcall(HH.trainAbort)end
msg(f.enabled[0]and'Тренировка капчи включена.'or'Тренировка капчи выключена.')
end)
initFeatureHotkeys()
HH.menuKeyLoad()
HH.initRuntime()
if HH.FPS.ok then pcall(HH.FPS.init)end
HH.upd.checkAt=os.clock()+10
HH.confDue=os.clock()+12
do
local seen=ini.main.seenN or 0
if seen>0 and seen<VERSION_N then
HH.toast('Hiroto Helper обновлён','Версия v'..VERSION..'. Что нового - во вкладке «О скрипте».','info',10)
end
if seen~=VERSION_N then ini.main.seenN=VERSION_N;dirty=true end
end
local escConsumed=false
local function consumeEsc()
local fn=consumeWindowMessage or consumeWindowsMessage
if fn then pcall(fn,true,false)end
end
addEventHandler('onWindowMessage',function(msgId,wparam,lparam)
if msgId==0x100 and wparam==0x1B then HH.safe(HH.rdEscKey)end
local isDown,isUp=msgId==0x100 or msgId==0x104,msgId==0x101 or msgId==0x105
local isMod=wparam==0x10 or wparam==0x11 or wparam==0x12
if isMod and isDown then HH.modAt[wparam]=os.clock()end
local best,held=0,0
if isDown and not HH.HirotoBindCapture then best,held=HH.bindBest(wparam)end
if isDown and not HH.HirotoBindCapture and not HH.menuKey.mouseKey
and wparam==HH.menuKey.bindCode and bit.band(bit.rshift(lparam,30),1)==0 and HH.bindHit(HH.menuKey,best,held)then
HH.menuToggle(wparam)
end
local mouseCode
if msgId==0x20B or msgId==0x20C then
local button=bit.band(bit.rshift(wparam,16),0xFFFF)
mouseCode=button==1 and 0x05 or(button==2 and 0x06 or nil)
end
if HH.HirotoBindCapture then
local code=mouseCode
if isDown then
if isMod then HH.modWait=wparam;consumeEsc();return end
code=wparam
elseif isUp and isMod and HH.modWait then
code=wparam
end
if code then
HH.modWait=nil
HH.HirotoSetUnifiedBinding(code,HH.modsNow(code))
if isUp then HH.modAt[wparam]=nil end
consumeEsc()
return
end
elseif mouseCode then
local down=(msgId==0x20B)
HH.HirotoMouseButtons[mouseCode]=down
if down then best,held=HH.bindBest(mouseCode)end
if down and HH.menuKey.mouseKey==mouseCode and HH.bindHit(HH.menuKey,best,held)then HH.menuToggle(mouseCode)end
for _,f in ipairs(HH.features)do
if f.bind and f.mouseKey==mouseCode then
if down then
if f.enabled[0]and not f.mouseDown and f.id~='fastmap'and HH.bindHit(f,best,held)then f.firePending=true end
f.mouseDown=true
else
f.mouseDown=false
end
end
end
end
if msgId==0x0008 then
HH.HirotoMouseButtons,HH.modAt,HH.modWait={},{},nil
for _,f in ipairs(HH.features)do f.mouseDown=false end
end
if isUp and isMod then HH.modAt[wparam]=nil end
if isDown and not HH.HirotoBindCapture
and bit.band(bit.rshift(lparam,30),1)==0 then
for _,f in ipairs(HH.features)do
if f.bind and f.bindCode and not f.mouseKey and f.bindCode==wparam and HH.bindHit(f,best,held)then
f.firePending=true
end
end
end
if(msgId==0x100 or msgId==0x104)and(wparam==VK_B or wparam==VK_M)
and not sampIsChatInputActive()and not sampIsDialogActive()then
if(wparam==VK_B and featureEnabled('antibattlepass'))or(wparam==VK_M and featureEnabled('antiwbook'))then
consumeEsc()
return
end
end
if wparam~=0x1B then return end
if msgId==0x100 or msgId==0x104 then
if escConsumed then
consumeEsc()
elseif(show or HH.mapEdit or HH.KV.move)and not sampIsChatInputActive()and not sampIsDialogActive()then
escConsumed=true
consumeEsc()
if HH.mapEdit then HH.closeMapEditor()
elseif HH.KV.move then HH.KV.stop()
elseif HH.modalCur then HH.modalClose=true
else setShow(false)end
end
elseif(msgId==0x101 or msgId==0x105)and escConsumed then
escConsumed=false
consumeEsc()
end
end)
while true do
wait(0)
HH.at='updTick';HH.safe(HH.updTick)
HH.at='dirtyTick';HH.safe(HH.dirtyTick)
HH.at='confTick';HH.safe(HH.confTick)
HH.at='lockTick';HH.safe(HH.lockTick)
HH.at='netTick';HH.safe(HH.netTick)
HH.at='assetTick';HH.safe(HH.assetTick)
HH.at='rcCmdTick';HH.safe(HH.rcCmdTick)
HH.at='tickCaptcha';HH.safe(HH.tickCaptcha)
HH.at='HirotoPollMouseBindings';HH.safe(HH.HirotoPollMouseBindings)
if HH.FPS.ok then pcall(HH.FPS.env.flushConfig,false)end
HH.at='TUN.tick';HH.safe(HH.TUN.tick)
HH.at='MIP.tick';HH.safe(HH.MIP.tick)
HH.at='J.tick';HH.safe(HH.J.tick)
HH.at='LOOK.run';HH.safe(HH.LOOK.run)
for _,f in ipairs(HH.features)do
if f.enabled[0]and f.update and os.clock()>=(f.pauseTo or 0)then
HH.at=f.id
local ok,err=pcall(f.update)
if not ok then HH.featError(f,err)end
end
end
HH.at=nil
end
end
function onScriptTerminate(s,quitGame)
if s==thisScript()then
if HH.at and not quitGame then
print('[HirotoHelper] остановка во время: '..tostring(HH.at)..(HH.MIP.step and', '..HH.MIP.step or''))
end
if HH.UI.clean then pcall(HH.UI.clean)end
if dirty then pcall(save)end
pcall(HH.FPS.shutdown,quitGame)
pcall(HH.CP.shutdown,quitGame)
if not quitGame then pcall(HH.AC.off);pcall(HH.SK.off)end
pcall(HH.MIP.shutdown,quitGame)
pcall(HH.cleanup)
pcall(HH.netCfgClean)
if HH.posMode then pcall(showCursor,false)end
if dirty then pcall(save)end
end
end
