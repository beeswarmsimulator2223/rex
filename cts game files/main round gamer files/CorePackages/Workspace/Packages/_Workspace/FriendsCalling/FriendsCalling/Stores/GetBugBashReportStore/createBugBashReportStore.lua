-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Stores.GetBugBashReportStore.createBugBashReportStore
-- Decompile time: 1.18 ms

local Parent = (script:FindFirstAncestor("FriendsCalling")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 13; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal(false)
    return {
        getIsOpen = v1,
        open = function() -- Line: 18; upvalues: u4 (val)
            u4(true)
        end,
        close = function() -- Line: 21; upvalues: u4 (val)
            u4(false)
        end,
    }
end