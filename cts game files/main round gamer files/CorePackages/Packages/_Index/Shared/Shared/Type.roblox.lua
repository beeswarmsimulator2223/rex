-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared["Type.roblox"]
-- Decompile time: 0.65 ms

local u4 = require(script.Parent["Symbol.roblox"])
local u7 = newproxy(true)
local u8 = {}

local function addType(a1) -- Line: 32; upvalues: u8 (val), u4 (val)
    u8[a1] = (u4.named("Roact" .. a1))
end

u8.HostChangeEvent = u4.named("RoactHostChangeEvent")
u8.HostEvent = u4.named("RoactHostEvent")

function u8.of(a1) -- Line: 39; upvalues: u7 (val)
    if typeof(a1) ~= "table" then
        return nil
    end

    return a1[u7]
end

getmetatable(u7).__index = u8
local v1 = getmetatable(u7)

function v1.__tostring() -- Line: 49
    return "RoactType"
end

return u7