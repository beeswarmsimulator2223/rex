-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagFriendshipNotifsUseSendr
-- Decompile time: 1.08 ms

local CorePackages = game:GetService("CorePackages")
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local u16 = game:DefineFastFlag("FriendshipNotifsUseSendrEnabledForAll", false)
local u22 = game:DefineFastFlag("FriendshipNotifsUseSendrExperiment_v2", false)
local u28 = game:DefineFastString("FriendshipNotifsUseSendrLayerName", "Notification.Toast")
local u34 = game:DefineFastString("FriendshipNotifsUseSendrLayerValue", "EnableNotificationViaSENDR")
local u35 = false
local u36 = nil
local u37 = nil

return function()
    -- Line: 12
    -- upvalues: u22 (val), u35 (ref), u36 (ref), u37 (ref), IXPServiceWrapper (val), u28 (val), u16 (val), u34 (val)
    if u22 and not u35 then
        local success, err = pcall(function()
            -- Line: 14
            -- upvalues: u35 (upval), IXPServiceWrapper (upval), u28 (upval)
            u35 = true
            return IXPServiceWrapper:GetLayerData(u28)
        end)
        u36 = success
        u37 = err
    end

    return u16 or u36 and u37 and u37[u34]
end