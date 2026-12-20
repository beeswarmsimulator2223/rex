-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Thunks.UpdateOwnedStatus
-- Decompile time: 1.79 ms

local Parent = script.Parent.Parent
local Thunk = require(Parent.Thunk)
local Constants = require(Parent.Constants)
local BundleInfo = require(Parent.Models.BundleInfo)
local AssetInfo = require(Parent.Models.AssetInfo)
local SetBundles = require(Parent.Actions.SetBundles)
local SetAssets = require(Parent.Actions.SetAssets)

return function(a1, a2)
    -- Line: 12
    -- upvalues: Thunk (val), Constants (val), AssetInfo (val), SetAssets (val), BundleInfo (val), SetBundles (val)
    return Thunk.new(
        script.Name,
        {},
        function(a1_2, a2_2)
            -- Line: 13
            -- upvalues: a2 (val), Constants (upval), a1 (val), AssetInfo (upval), SetAssets (upval), BundleInfo (upval)
            -- upvalues: SetBundles (upval)
            local v1
            local v2 = a1_2:getState()

            if a2 == Constants.ItemType.Asset then
                if not v2.assets[a1] then
                    return
                end

                v1 = AssetInfo.fromPurchaseSuccess(a1)
                a1_2:dispatch(
                    (SetAssets({v1}))
                )

                return
            end

            if a2 == Constants.ItemType.Bundle and v2.bundles[a1] then
                v1 = BundleInfo.fromPurchaseSuccess(a1)
                a1_2:dispatch(
                    (SetBundles({v1}))
                )
            end
        end
    )
end