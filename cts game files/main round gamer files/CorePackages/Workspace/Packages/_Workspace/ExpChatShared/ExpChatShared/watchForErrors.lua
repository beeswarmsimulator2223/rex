-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.watchForErrors
-- Decompile time: 1.26 ms

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Analytics = require(ExpChatShared.Analytics)

return function(a1, a2, a3) -- Line: 4; upvalues: Analytics (val); types: a1: userdata
    a1.Error:Connect(function(a1, a2_2, a3_2) -- Line: 5; upvalues: a2 (val), a3 (val), Analytics (upval)
        if a3_2 == a2 or a2_2 and string.find(a2_2, "ExpChat") then
            local v1 = if not a3 then "expChatErrorCountClient" else "expChatErrorCountServer"
            Analytics.reportCounter(v1)
        end
    end)
end