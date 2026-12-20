-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageSessionRodux.PageSessionRodux.PageSessionTimestamp
-- Decompile time: 1.18 ms

local PageSessionRodux = script:FindFirstAncestor("PageSessionRodux")
local Parent = PageSessionRodux.Parent
local Cryo = require(Parent.Cryo)

require(Parent.DiscoveryTypes)

local SetPageSessionTimestamp = require(PageSessionRodux.SetPageSessionTimestamp)

return function(a1, a2) -- Line: 9; upvalues: SetPageSessionTimestamp (val), Cryo (val)
    local v1 = a1 or {}

    if a2.type == SetPageSessionTimestamp.name then
        local join = Cryo.Dictionary.join
        local v2 = {}
        v2[a2.page] = a2.timestamp
        v1 = join(v1, v2)
    end

    return v1
end