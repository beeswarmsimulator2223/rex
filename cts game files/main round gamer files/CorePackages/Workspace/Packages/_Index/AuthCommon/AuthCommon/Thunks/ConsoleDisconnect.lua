-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.ConsoleDisconnect
-- Decompile time: 1.75 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local AuthPlatformDisconnect = require(AuthCommon.Http.Requests.AuthPlatformDisconnect)
local u19 = game:DefineFastFlag("EnableConsoleDisconnectNetworkingErrorToast", false)
local SetNetworkingErrorToast = (require(Parent.RobloxAppToastsRodux)).Thunks.SetNetworkingErrorToast

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: AuthPlatformDisconnect (val), Promise (val), u19 (val), SetNetworkingErrorToast (val)
    return function(a1_2)
        -- Line: 13
        -- upvalues: AuthPlatformDisconnect (upval), a1 (val), a3 (val), a2 (val), Promise (upval), u19 (upval)
        -- upvalues: SetNetworkingErrorToast (upval)
        return (AuthPlatformDisconnect(a1)):andThen(
            function() -- Line: 14; upvalues: a1_2 (val), a3 (upval), a1 (upval), a2 (upval), Promise (upval)
                a1_2:dispatch((a3(a1, a2)))
                return Promise.resolve()
            end,
            function(a1)
                -- Line: 19
                -- upvalues: u19 (upval), a1_2 (val), SetNetworkingErrorToast (upval), Promise (upval)
                if u19 then
                    a1_2:dispatch((SetNetworkingErrorToast(a1)))
                end

                return Promise.reject(a1)
            end
        )
    end
end