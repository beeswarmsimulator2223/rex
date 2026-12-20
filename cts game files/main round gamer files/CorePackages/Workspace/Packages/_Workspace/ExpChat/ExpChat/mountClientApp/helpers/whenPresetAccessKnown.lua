-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.whenPresetAccessKnown
-- Decompile time: 1.43 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)

local Constants = require(ExpChat.PresetChat.Constants)
local whenFirstTrue = require(ExpChat.whenFirstTrue)
local u17 = {}

return function(a1, a2) -- Line: 13; upvalues: whenFirstTrue (val), u17 (val), Constants (val); types: a2: function
    local u2 = nil
    local u3 = false
    u2 = whenFirstTrue(
        function(a1_2) -- Line: 16; upvalues: a1 (val)
            return not a1.getIsLoading(a1_2)
        end,
        function() -- Line: 18; upvalues: u3 (ref), u2 (ref), u17 (upval), a1 (val), Constants (upval), a2 (val)
            u3 = true

            if u2 then
                u17[u2] = nil
            end

            task.spawn(a2, a1.getIsEnabled(false) and (a1.getAccessLevel(false)) == Constants.AccessLevel.Enabled)
        end
    )

    if not u3 and u2 then
        u17[u2] = true
    end
end