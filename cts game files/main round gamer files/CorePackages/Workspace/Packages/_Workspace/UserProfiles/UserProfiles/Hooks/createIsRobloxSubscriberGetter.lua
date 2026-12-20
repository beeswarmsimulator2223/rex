-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Hooks.createIsRobloxSubscriberGetter
-- Decompile time: 9.04 ms

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local Signals = require(Parent.Signals)
local FFlagEnableBlackbirdCheck = (require(Parent.SharedFlags)).FFlagEnableBlackbirdCheck
local UserProfileStore = require(UserProfiles.Stores.UserProfileStore)
local createComputed = Signals.createComputed

return function(a1)
    -- Line: 14
    -- upvalues: FFlagEnableBlackbirdCheck (val), createComputed (val), UserProfileStore (val)
    -- types: a1: string?
    if FFlagEnableBlackbirdCheck and a1 ~= nil and a1 ~= "" then
        local u8 = (UserProfileStore.get()).fetchNamesByUserIds({a1})
        return createComputed(function(a1) -- Line: 24; upvalues: u8 (val)
            local success, err = pcall(u8, a1)

            if success and err.status == "success" then
                local v1 = #err.data

                if v1 > 0 then
                    v1 = err.data[1]

                    if v1.getHasRobloxSubscription ~= nil then
                        return v1.getHasRobloxSubscription(a1)
                    end
                end
            end

            return false
        end)
    end

    return createComputed(function() -- Line: 16
        return false
    end)
end