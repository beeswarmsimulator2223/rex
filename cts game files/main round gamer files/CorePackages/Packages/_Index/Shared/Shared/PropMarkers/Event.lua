-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.PropMarkers.Event
-- Decompile time: 1.03 ms

local u5 = require(script.Parent.Parent["Type.roblox"])
local u6 = {}
local u7 = {}

function u7.__tostring(a1) -- Line: 35
    return string.format("RoactHostEvent(%s)", a1.name)
end

local v1 = {
    __index = function(a1, a2) -- Line: 41; upvalues: u5 (val), u7 (val), u6 (val)
        local v1 = {}
        v1[u5] = u5.HostEvent
        v1.name = a2

        setmetatable(v1, u7)

        u6[a2] = v1

        return v1
    end,
}

setmetatable(u6, v1)

return u6