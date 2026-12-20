-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest
-- Decompile time: 2.22 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local AppUserLayers = (require(Parent.ExperimentLayers)).AppUserLayers
local IXPUtils = require(Parent.IXPUtils)

game:DefineFastFlag("AXRecentlyViewedSearchItemsEnabled4", false)
game:DefineFastFlag("AXRecentlyViewedSearchItemsEnabledForAll4", false)
game:DefineFastFlag("AXRecentlyViewedSearchItemsPositionTop4", false)
game:DefineFastFlag("AXRecentlyViewedSearchItemsSaveInCatalog4", false)

return IXPUtils.defineIXPTest({
    name = "AvatarMarketplace.UA.RecentlyViewedSearchItems",
    recordExposure = false,
    layer = AppUserLayers.AvatarExperienceUASearchView,
    getIsUserInExperiment = function(a1) -- Line: 25
        local v1 = false

        if a1.enableRecentlyViewedItems ~= nil then
            v1 = false

            if a1.recentlyViewedSearchItemsPositionTop ~= nil then
                v1 = a1.recentlyViewedSearchItemsSaveInCatalog ~= nil
            end
        end

        return v1
    end,
    getDependentFlagsEnabled = function() -- Line: 31
        return true
    end,
    getEnabledFlag = function() -- Line: 35
        return game:GetFastFlag("AXRecentlyViewedSearchItemsEnabled4")
    end,
    getEnabledForAllFlag = function() -- Line: 39
        return game:GetFastFlag("AXRecentlyViewedSearchItemsEnabledForAll4")
    end,
    variables = {
        EnabledForUser = function(a1, a2) -- Line: 45
            return a2 or a1.enableRecentlyViewedItems
        end,
        EnabledTopVariant = function(a1) -- Line: 48
            local recentlyViewedSearchItemsPositionTop = a1.recentlyViewedSearchItemsPositionTop
            local FastFlag = game:GetFastFlag("AXRecentlyViewedSearchItemsPositionTop4")

            if not FastFlag then
                FastFlag = true

                if recentlyViewedSearchItemsPositionTop ~= true then
                    FastFlag = false
                end
            end

            return FastFlag
        end,
        EnabledSaveInCatalog = function(a1) -- Line: 52
            local recentlyViewedSearchItemsSaveInCatalog = a1.recentlyViewedSearchItemsSaveInCatalog
            local FastFlag = game:GetFastFlag("AXRecentlyViewedSearchItemsSaveInCatalog4")

            if not FastFlag then
                FastFlag = true

                if recentlyViewedSearchItemsSaveInCatalog ~= true then
                    FastFlag = false
                end
            end

            return FastFlag
        end,
    },
})