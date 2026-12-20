-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Components.SearchViewExposureLogger
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent
local React = require(Parent.React)
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local FFlagBasedExposureLoggingCatalogPage = (require(Parent.AvatarExperienceFlags)).FFlagBasedExposureLoggingCatalogPage

return function()
    -- Line: 16
    -- upvalues: React (val), FFlagBasedExposureLoggingCatalogPage (val), IXPServiceWrapper (val), AppUserLayers (val)
    React.useEffect(
        function()
            -- Line: 17
            -- upvalues: FFlagBasedExposureLoggingCatalogPage (upval), IXPServiceWrapper (upval), AppUserLayers (upval)
            if FFlagBasedExposureLoggingCatalogPage then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.AvatarExperienceUASearchView)
            end
        end,
        {}
    )
    return nil
end