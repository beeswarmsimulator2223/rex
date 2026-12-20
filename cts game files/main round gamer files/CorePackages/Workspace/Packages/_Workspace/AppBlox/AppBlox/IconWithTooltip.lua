-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.IconWithTooltip
-- Decompile time: 8.90 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Interactable = UIBlox.Core.Control.Interactable
local withHoverTooltip = UIBlox.App.Dialog.TooltipV2.withHoverTooltip
local ControlState = UIBlox.Core.Control.Enum.ControlState
local useCursor = UIBlox.App.SelectionCursor.useCursor
local useDesignTokens = require(Parent.Style).useDesignTokens
local useTokens = require(Parent.Foundation).Hooks.useTokens
local useUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local UiMode = require(Parent.RobloxAppEnums).UiMode
local GetFFlagTenFootUiSupportSortHeaderTooltip = require(Parent.SharedFlags).GetFFlagTenFootUiSupportSortHeaderTooltip
local FFlagSduiComponentsUseFoundationTokens = require(Parent.SharedFlags).FFlagSduiComponentsUseFoundationTokens

game:DefineFastInt("TooltipHitboxMinSize", 26)

local u73 = game:DefineFastFlag("LuaAppGateTooltipPositionTracking", false)
local u74 = Images["icons/actions/info"]
local u86 = Vector2.new(game:GetFastInt("TooltipHitboxMinSize"), game:GetFastInt("TooltipHitboxMinSize"))

return function(a1)
    -- Line: 46
    -- upvalues: useUiModeInfo (val), FFlagSduiComponentsUseFoundationTokens (val), useTokens (val)
    -- upvalues: useDesignTokens (val), u73 (val), React (val), GetFFlagTenFootUiSupportSortHeaderTooltip (val)
    -- upvalues: useCursor (val), UiMode (val), CoreGui (val), withHoverTooltip (val), ControlState (val)
    -- upvalues: ImageSetLabel (val), u74 (val), Interactable (val), u86 (val)
    -- types: a1: table
    local v1 = useUiModeInfo()
    local v2 = if not FFlagSduiComponentsUseFoundationTokens then useDesignTokens() else useTokens()
    local u13 = if not u73 then nil else React.useRef(false)
    local u19 = if not u73 then nil else React.useRef(nil)
    local Color3 = v2.Color.Content.Emphasis.Color3
    local Size_600 = v2.Size.Size_600
    local Circle = nil
    local Size_0 = nil

    if GetFFlagTenFootUiSupportSortHeaderTooltip() then
        Circle = v2.Radius.Circle
        Size_0 = v2.Size.Size_0
    end

    local u48 = if not GetFFlagTenFootUiSupportSortHeaderTooltip() then
        nil
    else
        useCursor(UDim.new(0, Circle), Size_0)
    local v3 = v1.uiMode == UiMode.VR

    if v1.uiMode == UiMode.VR and not a1.supportVR then
        return nil
    end

    if v1.uiMode == UiMode.TenFoot and not a1.supportTenFootUi then
        return nil
    end

    local v4 = {useLargeDropShadow = true, bodyText = a1.hoverText}
    local v5 = {
        DisplayOrder = 10,
        delayTime = 0.2,
        preferredOrientation = a1.tooltipOrientation,
        guiTarget = CoreGui,
        triggerPointName = a1.triggerPointName,
        disabled = v3,
    }
    local size = a1.size

    if not size then
        size = UDim2.new(0, Size_600, 0, Size_600)
    end

    return withHoverTooltip(
        v4,
        v5,
        function(a1_2, a2)
            -- Line: 91
            -- upvalues: u73 (upval), u13 (val), ControlState (upval), u19 (val), React (upval), size (val), a1 (val)
            -- upvalues: GetFFlagTenFootUiSupportSortHeaderTooltip (upval), u48 (val), ImageSetLabel (upval)
            -- upvalues: u74 (upval), Color3 (val), Interactable (upval), u86 (upval)
            local v1, v2

            if not u73 then
                v1 = a1_2
                v2 = a2
            else
                function v1(a1) -- Line: 99; upvalues: u13 (upval), a1_2 (val); types: a1: userdata
                    if u13.current then
                        a1_2(a1)
                    end
                end

                function v2(a1, a2_2)
                    -- Line: 104
                    -- upvalues: u13 (upval), ControlState (upval), u19 (upval), a1_2 (val), a2 (val)
                    local v1 = u13
                    local v2 = true

                    if a2_2 ~= ControlState.Hover then
                        v2 = a2_2 == ControlState.Selected
                    end

                    v1.current = v2

                    if u13.current and u19.current then
                        a1_2(u19.current)
                    end

                    a2(a1, a2_2)
                end
            end

            local createElement = React.createElement
            local v3 = {
                Size = size,
                BackgroundTransparency = 1,
                LayoutOrder = a1.layoutOrder,
                AnchorPoint = a1.anchorPoint,
                Position = a1.position,
                ref = if not u73 then nil else u19,
                SelectionImageObject = if not GetFFlagTenFootUiSupportSortHeaderTooltip() then nil else u48,
                [React.Change.AbsolutePosition] = v1,
                [React.Change.AbsoluteSize] = v1,
            }
            local v4 = {}
            local createElement_2 = React.createElement
            local v5 = {BackgroundTransparency = 1, ZIndex = 0, Size = size}
            local icon = a1.icon or u74
            v5.Image = icon
            local color = a1.color or Color3
            v5.ImageColor3 = color
            v4.TooltipIcon = createElement_2(ImageSetLabel, v5)
            local createElement_3 = React.createElement
            local v6 = Interactable
            v5 = {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                onStateChanged = v2,
            }
            v5[React.Event.Activated] = a1.onActivateTooltip
            v5.ZIndex = 1
            v5.Selectable = a1.selectable
            v4.Hitbox = createElement_3(
                v6,
                v5,
                {
                    UISizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MinSize = u86}
                    ),
                }
            )

            return createElement("Frame", v3, v4)
        end
    )
end