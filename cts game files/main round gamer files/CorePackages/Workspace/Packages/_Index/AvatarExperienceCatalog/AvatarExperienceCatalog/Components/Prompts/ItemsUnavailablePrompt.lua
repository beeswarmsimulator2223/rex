-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Prompts.ItemsUnavailablePrompt
-- Decompile time: 9.63 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local sendAXCounterV2 = require(Parent.AvatarExperienceAnalytics).sendAXCounterV2
local Constants = require(AvatarExperienceCatalog.Constants)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local withMappedNavigationParams = require(Parent.AvatarExperienceNavigation).withMappedNavigationParams
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ModalWindow = require(Parent.UIBlox).App.Dialog.Modal.ModalWindow
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local FFlagAXInventoryDurablesSupport = AvatarExperienceFlags.FFlagAXInventoryDurablesSupport

local function u57(a1) -- Line: 40
    return a1.ScreenSize
end

local u58 = {
    UnavailableItems = {
        TitleText = "Feature.Avatar.UnavailableItems.TitleText",
        BodyText = "Feature.Avatar.UnavailableItems.BodyText",
        BodyTextMultiple = "Feature.Avatar.UnavailableItems.BodyTextMultiple",
    },
    ItemsRemovedFromAvatar = {
        TitleText = "Feature.Avatar.ItemsRemovedFromAvatar.TitleText",
        BodyText = "Feature.Avatar.UnavailableItems.BodyText",
        BodyTextMultiple = "Feature.Avatar.UnavailableItems.BodyTextMultiple",
    },
    RevokedItems = {
        TitleText = "Feature.Avatar.ItemsRemovedFromAvatar.TitleText",
        BodyText = "Feature.Avatar.RevokedItems.BodyText",
        BodyTextMultiple = "Feature.Avatar.RevokedItems.BodyTextMultiple",
    },
    ItemDidNotMeetRobloxCommunityStandards = {
        TitleText = "Feature.Avatar.ItemDidNotMeetRobloxCommunityStandards.TitleText",
        BodyText = "Feature.Avatar.ItemDidNotMeetRobloxCommunityStandards.BodyText",
    },
    PartiallyExpiredItems = if not FFlagAXInventoryDurablesSupport then
        nil
    else
        {
            TitleText = "Feature.Durables.PartiallyExpiredItems.TitleText",
            BodyText = "Feature.Durables.PartiallyExpiredItems.BodyText",
        },
}

return (withMappedNavigationParams(function(a1)
    -- Line: 95
    -- upvalues: React (val), sendAXCounterV2 (val), Constants (val), FFlagAXInventoryDurablesSupport (val)
    -- upvalues: useLocalization (val), u58 (val), useSelector (val), u57 (val), RoactNavigation (val), View (val)
    -- upvalues: Text (val), Button (val), ButtonVariant (val), FillBehavior (val), InputSize (val), ModalWindow (val)
    -- types: a1: table
    local BodyText, v1, v2
    React.useEffect(
        function() -- Line: 96; upvalues: sendAXCounterV2 (upval), Constants (upval), a1 (val)
            sendAXCounterV2(
                Constants.COUNTERS.ItemsUnavailablePromptShown,
                {messageType = a1.messageType}
            )
        end,
        {}
    )

    local v3 = {}

    if not FFlagAXInventoryDurablesSupport then
        for i, j in a1.items do
            if j.categoryLoc then
                v3[j.categoryLoc] = j.categoryLoc
            end
        end
    elseif a1.items then
        for k, n in a1.items do
            if n.categoryLoc then
                v3[n.categoryLoc] = n.categoryLoc
            end
        end
    end

    local u37 = useLocalization(v3)

    local function localizeCategory(a1) -- Line: 121; upvalues: u37 (val); types: a1: table
        if a1.categoryLoc and u37[a1.categoryLoc] then
            return u37[a1.categoryLoc]
        end

        return a1.category or ""
    end

    local function createItemListString(a1) -- Line: 128; upvalues: u37 (val); types: a1: table
        local itemName, v1
        local v2 = ""
        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in a1, v3, v4 do
            v1 = if not j.categoryLoc then
                j.category or ""
            else
                if not u37[j.categoryLoc] then
                    j.category or ""
                else
                    u37[j.categoryLoc]
            itemName = j.itemName
            v2 = v2
                .. "• "
                    .. v1 .. " \"" .. itemName .. "\"" .. (if j == v5[#v5] then "" else "\n")
        end

        return v2
    end

    if not FFlagAXInventoryDurablesSupport then
        if not u58[a1.messageType].BodyTextMultiple then
            v1 = {u58[a1.messageType].BodyText, item = a1.items[1].itemName}
            v2 = a1.items[1]
            v1.category = if not v2.categoryLoc then
                v2.category or ""
            else
                if not u37[v2.categoryLoc] then
                    v2.category or ""
                else
                    u37[v2.categoryLoc]
            v1.lineBreak = "\n\n"
            BodyText = v1
        else
            v1 = #a1.items

            if not (v1 > 1) then
                v1 = {
                    u58[a1.messageType].BodyText,
                    item = a1.items[1].itemName,
                }
                v2 = a1.items[1]
                v1.category = if not v2.categoryLoc then
                    v2.category or ""
                else
                    if not u37[v2.categoryLoc] then
                        v2.category or ""
                    else
                        u37[v2.categoryLoc]
                v1.lineBreak = "\n\n"
                BodyText = v1
            else
                BodyText = {
                    u58[a1.messageType].BodyTextMultiple,
                    items = createItemListString(a1.items),
                    lineBreak = "\n\n",
                }
            end
        end
    elseif not a1.items then
        BodyText = u58[a1.messageType].BodyText
    else
        v1 = #a1.items

        if not (v1 > 0) then
            BodyText = u58[a1.messageType].BodyText
        elseif not u58[a1.messageType].BodyTextMultiple then
            v1 = {u58[a1.messageType].BodyText, item = a1.items[1].itemName}
            v2 = a1.items[1]
            v1.category = if not v2.categoryLoc then
                v2.category or ""
            else
                if not u37[v2.categoryLoc] then
                    v2.category or ""
                else
                    u37[v2.categoryLoc]
            v1.lineBreak = "\n\n"
            BodyText = v1
        else
            v1 = #a1.items

            if not (v1 > 1) then
                v1 = {
                    u58[a1.messageType].BodyText,
                    item = a1.items[1].itemName,
                }
                v2 = a1.items[1]
                v1.category = if not v2.categoryLoc then
                    v2.category or ""
                else
                    if not u37[v2.categoryLoc] then
                        v2.category or ""
                    else
                        u37[v2.categoryLoc]
                v1.lineBreak = "\n\n"
                BodyText = v1
            else
                BodyText = {
                    u58[a1.messageType].BodyTextMultiple,
                    items = createItemListString(a1.items),
                    lineBreak = "\n\n",
                }
            end
        end
    end

    local u150 = useLocalization({
        ConfirmText = "Feature.Avatar.UnavailableItems.ConfirmText",
        ViewInbox = "Feature.Avatar.RevokedItems.ViewInbox",
        TitleText = u58[a1.messageType].TitleText,
        BodyText = BodyText,
    })
    local v4 = useSelector(u57)
    local useCallback = React.useCallback
    local v5 = {a1.navigation}
    local u159 = useCallback(
        function() -- Line: 187; upvalues: a1 (val), RoactNavigation (upval)
            a1.navigation.dispatch(RoactNavigation.Actions.back(nil))
        end,
        v5
    )
    local useCallback_2 = React.useCallback
    local v6 = {a1.onConfirm, u159}
    local u166 = useCallback_2(
        function() -- Line: 191; upvalues: u159 (val), a1 (val)
            u159()

            if a1.onConfirm then
                a1.onConfirm()
            end
        end,
        v6
    )
    local useCallback_3 = React.useCallback
    local v7 = {a1.navigateDown, u159}
    local u173 = useCallback_3(
        function() -- Line: 198; upvalues: u159 (val), a1 (val)
            u159()

            if a1.navigateDown then
                a1.navigateDown()
            end
        end,
        v7
    )

    return React.createElement(
        ModalWindow,
        {isFullHeight = false, screenSize = v4},
        {
            ViewFrame = React.createElement(
                View,
                {tag = "auto-y size-full-0 padding-xxlarge col align-x-left align-y-top"},
                {
                    ContentContainer = (function() -- Line: 207; upvalues: React (upval), View (upval), Text (upval), u150 (val)
                        return React.createElement(
                            View,
                            {
                                tag = "auto-y size-full-0 padding-bottom-xxlarge col align-x-left align-y-top",
                            },
                            {
                                PromptBodyTitle = React.createElement(
                                    Text,
                                    {
                                        tag = "auto-xy text-align-x-left text-truncate-end text-heading-small text-wrap",
                                        LayoutOrder = 1,
                                        Text = u150.TitleText,
                                        padding = {bottom = UDim.new(0, 8)},
                                    }
                                ),
                                PromptBodyText = React.createElement(
                                    Text,
                                    {
                                        tag = "auto-xy text-align-x-left text-body-large text-wrap",
                                        LayoutOrder = 2,
                                        Text = u150.BodyText,
                                    }
                                ),
                            }
                        )
                    end)(),
                    ButtonContainer = (function()
                        -- Line: 227
                        -- upvalues: React (upval), View (upval), Button (upval), u166 (val), u150 (val)
                        -- upvalues: ButtonVariant (upval), FillBehavior (upval), InputSize (upval), a1 (val)
                        -- upvalues: u173 (val)
                        return React.createElement(
                            View,
                            {tag = "col gap-medium auto-y size-full-0 fill-x"},
                            {
                                Buttons = React.createElement(
                                    Button,
                                    {
                                        tag = "size-full-0 auto-y",
                                        LayoutOrder = 3,
                                        onActivated = u166,
                                        text = u150.ConfirmText,
                                        variant = ButtonVariant.Emphasis,
                                        width = UDim.new(1, 0),
                                        fillBehavior = FillBehavior.Fill,
                                        size = InputSize.Medium,
                                    }
                                ),
                                ViewDetailButton = if a1.messageType ~= "RevokedItems" then
                                    nil
                                else
                                    React.createElement(
                                        Button,
                                        {
                                            tag = "size-full-0 auto-y",
                                            LayoutOrder = 4,
                                            onActivated = u173,
                                            text = u150.ViewInbox,
                                            variant = ButtonVariant.Standard,
                                            width = UDim.new(1, 0),
                                        }
                                    ),
                            }
                        )
                    end)(),
                }
            ),
        }
    )
end))