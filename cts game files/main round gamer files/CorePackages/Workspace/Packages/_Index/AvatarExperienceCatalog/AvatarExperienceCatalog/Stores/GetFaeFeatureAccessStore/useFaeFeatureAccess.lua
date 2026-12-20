-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.GetFaeFeatureAccessStore.useFaeFeatureAccess
-- Decompile time: 1.70 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local useNetworking = require(Parent.AvatarExperienceCommon).Hooks.useNetworking
local sendAXCounterV2 = require(Parent.AvatarExperienceAnalytics).sendAXCounterV2
local Constants = require(AvatarExperienceCatalog.Constants)

require(script.Parent.createFaeFeatureAccessStore)

return function(a1)
    -- Line: 25
    -- upvalues: useNetworking (val), React (val), sendAXCounterV2 (val), Constants (val), useSignalState (val)
    local u2 = useNetworking()
    local v1 = {a1, u2}

    React.useEffect(
        function() -- Line: 28; upvalues: a1 (val), u2 (val), sendAXCounterV2 (upval), Constants (upval)
            if a1.getFetchStatus(false) ~= "idle" then
                return
            end

            ;(a1.fetch(u2)):catch(function(a1) -- Line: 32; upvalues: sendAXCounterV2 (upval), Constants (upval)
                if a1 then
                    sendAXCounterV2(Constants.COUNTERS.FetchFaeFeatureAccessError)
                end
            end)
        end,
        v1
    )

    return {
        canClaimFaeItem = useSignalState(a1.getCanClaimFaeItem),
        showFaeUpsell = useSignalState(a1.getShowFaeUpsell),
        fetchStatus = useSignalState(a1.getFetchStatus),
    }
end