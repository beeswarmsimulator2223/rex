-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Emotes.useEmotesPageViewModel
-- Decompile time: 4.41 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local SignalsReact = require(Parent.SignalsReact)

require(AvatarWorkshop.Constants.InventoryPagesData)

local useInventoryGridViewModel = require(AvatarWorkshop.Components.Inventory.InventoryGrid.useInventoryGridViewModel)
require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout)

local useShowToast = require(AvatarWorkshop.Hooks.useShowToast)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)

require(script.Parent.EmotesPageTypes)

local IconName = Foundation.Enums.IconName
local useLocalization = Localization.Hooks.useLocalization
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 35
    -- upvalues: useSignalState (val), getAvatarStateStore (val), React (val), useShowToast (val), useLocalization (val)
    -- upvalues: useInventoryGridViewModel (val), IconName (val)
    -- types: a1: table
    local u3 = useSignalState(getAvatarStateStore)
    local u6 = useSignalState(u3.getEquippedEmotes)
    local u10, u11 = React.useState(1)
    local u13 = useShowToast()
    local alreadyAssigned = useLocalization({alreadyAssigned = "Feature.Avatar.EmoteAlreadyAssigned"}).alreadyAssigned
    local v1 = {u3, u6, u10, u13, alreadyAssigned}
    local v2 = useInventoryGridViewModel({
        pageData = a1.pageData,
        getAssetCardState = React.useCallback(
            function(a1)
                -- Line: 45
                -- upvalues: u6 (val), u10 (val), u3 (val), u13 (val), alreadyAssigned (val)
                -- types: a1: number
                local u5 = u6[u10] == a1
                return {
                    isSelected = u5,
                    onActivated = function()
                        -- Line: 49
                        -- upvalues: u5 (val), u3 (upval), u10 (upval), u6 (upval), a1 (val), u13 (upval)
                        -- upvalues: alreadyAssigned (upval)
                        if u5 then
                            u3.unequipEmote(u10)
                            return
                        end

                        for i, j in u6 do
                            if j == a1 then
                                u13({
                                    testId = "avatar-workshop-emote-already-assigned-toast",
                                    title = alreadyAssigned,
                                })
                                return
                            end
                        end

                        u3.equipEmote(a1, u10)
                    end,
                }
            end,
            v1
        ),
    })
    local v3 = {u6}

    return {
        slots = React.useMemo(
            function() -- Line: 67; upvalues: u6 (val), IconName (upval)
                local v1 = table.create(8)

                for i = 1, 8 do
                    table.insert(
                        v1,
                        {
                            slotType = "Asset",
                            id = i,
                            text = tostring(i),
                            content = {
                                assetId = u6[i],
                                placeholderIcon = IconName.SquareFaceWavingHand,
                            },
                        }
                    )
                end

                return v1
            end,
            v3
        ),
        activeSlotIds = {[u10] = true},
        onSlotActivated = React.useCallback(
            function(a1) -- Line: 84; upvalues: u11 (val)
                if typeof(a1) == "number" then
                    u11(a1)
                end
            end,
            {}
        ),
        grid = v2,
    }
end