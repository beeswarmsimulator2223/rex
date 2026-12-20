-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.connectToIsSpatialChanged
-- Decompile time: 1.36 ms

local Parent = (script:FindFirstAncestor("AppCommonLib")).Parent
local VRService = require(Parent.MockableProxyServices).VRService
local isSpatial = require(script.Parent.isSpatial)

return function(a1, a2) -- Line: 8; upvalues: isSpatial (val), VRService (val); types: a1: function, a2: boolean?
    local u3 = isSpatial()
    local v1 = (VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
        -- Line: 14
        -- upvalues: isSpatial (upval), u3 (ref), a1 (val)
        local v1 = isSpatial()

        if v1 == u3 then
            return
        end

        u3 = v1
        a1(v1)
    end)

    if a2 then
        a1(u3)
    end

    return v1
end