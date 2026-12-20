-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.Integration.SettingsHubService
-- Decompile time: 2.33 ms

local Parent = script.Parent.Parent.Parent
local Signals = require(Parent.Signals)
local u7 = nil
local u10, u11 = Signals.createSignal(false)

return ((function() -- Line: 11; upvalues: u7 (ref), u10 (val), u11 (val)
    return {
        register = function(a1) -- Line: 14; upvalues: u7 (upval)
            u7 = a1
        end,
        hubRef = function() -- Line: 19; upvalues: u7 (upval)
            return u7 and u7.HubRef or nil
        end,
        pageRef = function() -- Line: 22; upvalues: u7 (upval)
            return u7 and u7.Page or nil
        end,
        showMenuButtonsContainer = u10,
        setShowMenuButtonsContainer = u11,
    }
end)())