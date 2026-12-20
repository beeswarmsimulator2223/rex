-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Actions.registerExperienceStoreActions
-- Decompile time: 2.54 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local FFlagEnableOpenGameItemDetailsAction = require(Parent.SharedFlags).FFlagEnableOpenGameItemDetailsAction
local FFlagSduiRemoveGamePassFromInventory = require(Parent.SharedFlags).FFlagSduiRemoveGamePassFromInventory
local FFlagSduiToggleGamePassVote = require(Parent.SharedFlags).FFlagSduiToggleGamePassVote
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

return function()
    -- Line: 15
    -- upvalues: SduiActionType (val), ExperienceStoreServerDrivenUi (val), FFlagEnableOpenGameItemDetailsAction (val)
    -- upvalues: FFlagSduiRemoveGamePassFromInventory (val), FFlagSduiToggleGamePassVote (val)
    -- upvalues: getSduiActionHandlerRegistry (val)
    local v1 = {}
    v1[SduiActionType.RefreshDeveloperProducts] = {
        lazyHandler = function() -- Line: 18; upvalues: ExperienceStoreServerDrivenUi (upval)
            return require(ExperienceStoreServerDrivenUi.Actions.SduiRefreshDeveloperProductsAction)
        end,
    }
    local OpenGameItemDetails = SduiActionType.OpenGameItemDetails
    v1[OpenGameItemDetails] = if not FFlagEnableOpenGameItemDetailsAction then
        nil
    else
        {
            lazyHandler = function() -- Line: 24; upvalues: ExperienceStoreServerDrivenUi (upval)
                return require(ExperienceStoreServerDrivenUi.Actions.SduiOpenGameItemDetailsAction)
            end,
        }
    local RemoveGamePassFromInventory = SduiActionType.RemoveGamePassFromInventory
    v1[RemoveGamePassFromInventory] = if not FFlagSduiRemoveGamePassFromInventory then
        nil
    else
        {
            lazyHandler = function() -- Line: 31; upvalues: ExperienceStoreServerDrivenUi (upval)
                return require(ExperienceStoreServerDrivenUi.Actions.SduiRemoveGamePassFromInventoryAction)
            end,
        }
    local ToggleGamePassVote = SduiActionType.ToggleGamePassVote
    v1[ToggleGamePassVote] = if not FFlagSduiToggleGamePassVote then
        nil
    else
        {
            lazyHandler = function() -- Line: 38; upvalues: ExperienceStoreServerDrivenUi (upval)
                return require(ExperienceStoreServerDrivenUi.Actions.SduiToggleGamePassVoteAction)
            end,
        }

    getSduiActionHandlerRegistry().registerActionHandlerConfigs(v1)
end