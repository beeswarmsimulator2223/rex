-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Utils.useCombinedUserName
-- Decompile time: 1.17 ms

local Parent = script:FindFirstAncestor("ProfileQRCode").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u21 = (require(Parent.UserProfiles)).Stores.UserProfileStore.get()

return function(a1)
    -- Line: 11
    -- upvalues: React (val), Signals (val), u21 (val), SignalsReact (val)
    -- types: a1: string
    local v1 = {a1}
    return SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 12; upvalues: a1 (val), Signals (upval), u21 (upval)
                if a1 == "" then
                    return function() -- Line: 14
                        return ""
                    end
                end

                return Signals.createComputed(function(a1_2) -- Line: 19; upvalues: u21 (upval), a1 (upval)
                    local v1 = u21.fetchNamesByUserIds({a1})(a1_2)
                    local data = v1 and v1.data and v1.data[1]
                    local names = data and data.names

                    if names then
                        return names.getCombinedName(a1_2) or ""
                    end

                    return ""
                end)
            end,
            v1
        ))
    )
        or ""
end