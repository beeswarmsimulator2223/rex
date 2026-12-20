-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useReferrerName
-- Decompile time: 8.15 ms

local Parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserProfiles = require(Parent.UserProfiles)

return function(a1)
    -- Line: 9
    -- upvalues: React (val), UserProfiles (val), Signals (val), SignalsReact (val)
    -- types: a1: number?
    local u3 = false

    if a1 ~= nil then
        u3 = a1 ~= 0
    end

    local v1 = {u3, a1}
    local u12 = React.useMemo(
        function() -- Line: 12; upvalues: u3 (val), a1 (val), UserProfiles (upval)
            if u3 and a1 then
                return (UserProfiles.Stores.UserProfileStore.get()).fetchNamesByUserIds({(tostring(a1))})
            end

            return nil
        end,
        v1
    )

    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 21; upvalues: u12 (val), Signals (upval)
                if not u12 then
                    return function(a1) -- Line: 23
                        return nil
                    end
                end

                return (Signals.createComputed(function(a1) -- Line: 27; upvalues: u12 (upval)
                    local v1 = u12(a1)

                    if v1 and v1.status == "success" and v1.data and #v1.data ~= 0 then
                        local v2 = v1.data[1]
                        local names = v2 and v2.names

                        if not names then
                            return nil
                        end

                        return names.getDisplayName(a1) or names.getUsername(a1) or ""
                    end

                    return nil
                end))
            end,
            {u12}
        ))
    )
end