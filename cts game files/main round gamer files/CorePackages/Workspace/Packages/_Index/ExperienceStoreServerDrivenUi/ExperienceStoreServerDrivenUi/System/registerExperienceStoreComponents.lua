-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.System.registerExperienceStoreComponents
-- Decompile time: 1.23 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getSduiComponentRegistry = SduiCoreSystem.getSduiComponentRegistry
local SduiComponentType = SduiCoreSystem.SduiComponentType
local FFlagSduiGameItemsComponent = require(Parent.SharedFlags).FFlagSduiGameItemsComponent
local FFlagSduiLocalFeedFilter = (require(Parent.SharedFlags)).FFlagSduiLocalFeedFilter

return function()
    -- Line: 17
    -- upvalues: SduiComponentType (val), FFlagSduiLocalFeedFilter (val), ExperienceStoreServerDrivenUi (val)
    -- upvalues: FFlagSduiGameItemsComponent (val), getSduiComponentRegistry (val)
    local v1 = {}
    local PillTabsCarousel = SduiComponentType.PillTabsCarousel
    v1[PillTabsCarousel] = if not FFlagSduiLocalFeedFilter then
        nil
    else
        {
            getLazyComponent = function() -- Line: 21; upvalues: ExperienceStoreServerDrivenUi (upval)
                return require(ExperienceStoreServerDrivenUi.Components.SduiPillTabsCarousel)
            end,
        }
    local VirtualGameItemText = SduiComponentType.VirtualGameItemText
    v1[VirtualGameItemText] = if not FFlagSduiGameItemsComponent then
        nil
    else
        {
            getLazyComponent = function() -- Line: 28; upvalues: ExperienceStoreServerDrivenUi (upval)
                return require(ExperienceStoreServerDrivenUi.Components.SduiVirtualGameItemText)
            end,
        }

    getSduiComponentRegistry().registerComponentDefinitions(v1)
end