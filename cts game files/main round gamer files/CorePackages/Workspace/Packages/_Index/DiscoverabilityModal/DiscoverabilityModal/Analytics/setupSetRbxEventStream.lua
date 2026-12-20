-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Analytics.setupSetRbxEventStream
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("DiscoverabilityModal")).Parent
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget

return function(a1) -- Line: 5; upvalues: getPlatformTarget (val)
    return function(a1_2, a2, a3, a4)
        -- Line: 6
        -- upvalues: a1 (val), getPlatformTarget (upval)
        -- types: a2: string, a3: string, a4: table?
        a1:setRBXEventStream(getPlatformTarget(), a2, a3, a4)
    end
end