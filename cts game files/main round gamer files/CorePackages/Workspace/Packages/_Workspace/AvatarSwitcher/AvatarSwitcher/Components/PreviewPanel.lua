-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.PreviewPanel
-- Decompile time: 25.45 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local SignalsReact = require(Parent.SignalsReact)
local InventoryItemAvailability = require(Parent.AvatarExperienceSlotBasedEditor).Enums.InventoryItemAvailability
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)
local SwitchAvatarButton = require(AvatarSwitcher.Components.SwitchAvatarButton)
local AvatarPreview = require(AvatarSwitcher.Components.AvatarPreview)
local AvatarCompatibilityWarning = require(AvatarSwitcher.Components.AvatarCompatibilityWarning)
local OutfitViewportUtils = require(AvatarSwitcher.Components.OutfitViewport.OutfitViewportUtils)
local ExperienceAvatarSupportType = require(AvatarSwitcher.Enums.ExperienceAvatarSupportType)
local FFlagAvatarSwitcherAccurateAvatarWarning = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherAccurateAvatarWarning
local FFlagAvatarSwitcherWarningLayoutFix = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherWarningLayoutFix
local FFlagAvatarSwitcherExpiredItemsWarning = (require(Parent.AvatarExperienceFlags)).FFlagAvatarSwitcherExpiredItemsWarning

return function(a1)
    -- Line: 33
    -- upvalues: SignalsReact (val), getAvatarSwitcherStore (val), useTokens (val), React (val)
    -- upvalues: FFlagAvatarSwitcherAccurateAvatarWarning (val), OutfitViewportUtils (val)
    -- upvalues: FFlagAvatarSwitcherExpiredItemsWarning (val), InventoryItemAvailability (val), Foundation (val)
    -- upvalues: FFlagAvatarSwitcherWarningLayoutFix (val), AvatarPreview (val), ExperienceAvatarSupportType (val)
    -- upvalues: SwitchAvatarButton (val), AvatarCompatibilityWarning (val)
    -- types: a1: table
    local v1
    local u4 = SignalsReact.useSignalState(getAvatarSwitcherStore)
    local v2 = SignalsReact.useSignalState(u4.getSelectedOutfitId)
    local u12 = SignalsReact.useSignalState(u4.getSelectedOutfitDetails)
    local v3 = SignalsReact.useSignalState(u4.getExperienceAvatarSupportType)
    local v4 = SignalsReact.useSignalState(u4.getExperienceAvatarType)
    local v5 = useTokens()
    local v6 = React.useCallback(
        function() -- Line: 41; upvalues: u4 (val)
            u4.toggleRespawnPrompt(true)
        end,
        {}
    )
    local v7 = nil
    local v8 = nil

    if FFlagAvatarSwitcherAccurateAvatarWarning then
        local v9
        v9, v1 = React.useState(false)
        v7 = v9
        local u38 = v1
        local v10 = {u12}
        v8 = React.useCallback(
            function(a1, a2)
                -- Line: 48
                -- upvalues: u12 (val), OutfitViewportUtils (upval), u38 (ref)
                -- types: a1: userdata, a2: userdata
                local assetIds = if not u12 then
                    {}
                else
                    if not u12.assetIds then {} else u12.assetIds
                local v1 = OutfitViewportUtils.hasMissingAssetsInDescription(a2, assetIds)
                local v2 = OutfitViewportUtils.hasMissingAccessoriesInHumanoid(a1, a2)

                u38(v1 or v2)
            end,
            v10
        )
        v10 = {v2}

        React.useEffect(
            function() -- Line: 60; upvalues: u38 (ref)
                u38(false)
            end,
            v10
        )
    end

    local R6 = if v4 ~= Enum.HumanoidRigType.R6 then
        if not u12 then nil else u12.rigType
    else
        Enum.HumanoidRigType.R6
    v1 = false

    if u12 ~= nil then
        v1 = true

        if u12.rigType == R6 then
            v1 = FFlagAvatarSwitcherAccurateAvatarWarning and v7
        end
    end

    local v11 = nil

    if FFlagAvatarSwitcherExpiredItemsWarning then
        local v12 = u12
            and u12.availabilityStatus
                == InventoryItemAvailability.PartiallyAvailableWithExpiredSubitems
        v11 = if not v1 then
            if not v12 then nil else "Feature.AvatarSwitcher.Message.ExpiredItems"
        else
            "Feature.AvatarSwitcher.Message.PartiallyUnsupported"
    end

    local createElement = React.createElement
    local View = Foundation.View
    local v13 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v14 = {}
    local createElement_3 = React.createElement
    local v15 = {
        outfitId = v2,
        rigType = R6,
        imageScaleType = if not a1.compactLayout then Enum.ScaleType.Crop else Enum.ScaleType.Fit,
        showAvatarSupportWarning = v3 == ExperienceAvatarSupportType.UnknownSupport,
        showAvatarTypeCompatibilityWarning = if FFlagAvatarSwitcherWarningLayoutFix then nil else v1,
    }
    local Medium = if not a1.compactLayout then
        v5.Gap.Medium
    else
        v5.Size.Size_800 + v5.Gap.Medium
    v15.messageBottomPadding = Medium
    v15.onAvatarPreviewLoaded = if not FFlagAvatarSwitcherAccurateAvatarWarning then nil else v8
    v14.AvatarPreview = createElement_3(AvatarPreview, v15)
    v14.FloatingButtonContainer = not FFlagAvatarSwitcherWarningLayoutFix
        and a1.compactLayout
            and React.createElement(
                Foundation.View,
                {tag = "auto-xy position-bottom-right anchor-bottom-right", LayoutOrder = 2},
                {
                    SizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MinSize = Vector2.new(100, 0)}
                    ),
                    SwitchButton = React.createElement(
                        SwitchAvatarButton,
                        {onActivated = v6}
                    ),
                }
            )
    local compactLayout_2 = FFlagAvatarSwitcherWarningLayoutFix

    if compactLayout_2 then
        compactLayout_2 = a1.compactLayout

        if compactLayout_2 then
            compactLayout_2 = React.createElement(
                Foundation.View,
                {
                    tag = "size-full-0 auto-y position-bottom-left anchor-bottom-left row gap-small align-x-right align-y-bottom",
                },
                {
                    AvatarCompatibilityWarningContainer = (if not FFlagAvatarSwitcherExpiredItemsWarning then v1 else v11)
                        and React.createElement(
                            Foundation.View,
                            {tag = "grow auto-y", LayoutOrder = 1},
                            {
                                AvatarCompatibilityWarning = React.createElement(
                                    AvatarCompatibilityWarning,
                                    {
                                        message = if not FFlagAvatarSwitcherExpiredItemsWarning then nil else v11,
                                    }
                                ),
                            }
                        ),
                    FloatingButtonContainer = React.createElement(
                        Foundation.View,
                        {tag = "auto-xy position-bottom-right anchor-bottom-right", LayoutOrder = 2},
                        {
                            SizeConstraint = React.createElement(
                                "UISizeConstraint",
                                {MinSize = Vector2.new(100, 0)}
                            ),
                            SwitchButton = React.createElement(
                                SwitchAvatarButton,
                                {onActivated = v6}
                            ),
                        }
                    ),
                }
            )
        end
    end

    v14.FloatingBottomContainer = compactLayout_2
    v13.Content = createElement_2(
        View_2,
        {tag = "size-full-0 fill", LayoutOrder = 1},
        v14
    )
    v13.AvatarCompatibilityWarning = FFlagAvatarSwitcherWarningLayoutFix
        and not a1.compactLayout
            and (if not FFlagAvatarSwitcherExpiredItemsWarning then v1 else v11)
                and React.createElement(
                    AvatarCompatibilityWarning,
                    {
                        LayoutOrder = 2,
                        message = if not FFlagAvatarSwitcherExpiredItemsWarning then nil else v11,
                    }
                )
    v13.BottomButtonContainer = not a1.compactLayout
        and React.createElement(
            Foundation.View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = if not FFlagAvatarSwitcherWarningLayoutFix then 2 else 3,
            },
            {
                SwitchButton = React.createElement(
                    SwitchAvatarButton,
                    {onActivated = v6}
                ),
            }
        )

    return (createElement(
        View,
        {
            tag = if not FFlagAvatarSwitcherWarningLayoutFix then
                "size-full-full padding-x-xlarge padding-y-medium col"
            else
                "size-full-full padding-x-xlarge padding-y-medium col gap-small",
        },
        v13
    ))
end