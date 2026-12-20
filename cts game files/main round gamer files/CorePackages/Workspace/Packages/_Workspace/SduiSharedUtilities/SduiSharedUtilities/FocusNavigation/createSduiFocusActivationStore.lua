-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.FocusNavigation.createSduiFocusActivationStore
-- Decompile time: 1.89 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local AppCommonLib = require(Parent.AppCommonLib)

return function() -- Line: 26; upvalues: AppCommonLib (val)
    local u3 = setmetatable(
        {},
        {__mode = "v"}
    )
    return {
        register = function(a1, a2) -- Line: 34; upvalues: u3 (val), AppCommonLib (upval); types: a1: string, a2: function
            local v1 = u3[a1]

            if v1 == nil then
                u3[a1] = (AppCommonLib.Signal.new())
            end

            local u15 = v1:connect(a2)

            return function() -- Line: 41; upvalues: u15 (val)
                u15.disconnect()
            end
        end,
        activate = function(a1) -- Line: 46; upvalues: u3 (val); types: a1: string
            local v1 = u3[a1]

            if v1 then
                v1:fire()
            end
        end,
    }
end