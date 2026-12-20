-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.AXPartialPageModal.AXPartialPageModal
-- Decompile time: 20.29 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local ModalWindow = require(Parent.UIBlox).App.Dialog.Modal.ModalWindow
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local FillBehavior = Foundation.Enums.FillBehavior
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local wrapForReactPortal = require(script.Parent.Parent.Wrappers.wrapForReactPortal)
local useIsSpatial = Responsive.useIsSpatial
local useAXPartialPageModalFocusHandler = require(script.Parent.useAXPartialPageModalFocusHandler)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local u55 = game:DefineFastFlag("AXPartialPageModalDockedPadding", false)
local FFlagAXFixAvatarScreenVR = AvatarExperienceFlags.FFlagAXFixAvatarScreenVR
local FFlagAXPartialPageModalBackgroundShim = AvatarExperienceFlags.FFlagAXPartialPageModalBackgroundShim
local u63 = game:DefineFastInt("AXCatalogPartialPageModalBottomInsetMultiplier", 25)

local function selectDeviceOrientation(a1) -- Line: 35
    return a1.DeviceOrientation
end

local function u65(a1) -- Line: 56
    return a1.ScreenSize
end

local function u66(a1) -- Line: 60
    return a1.GlobalGuiInset and a1.GlobalGuiInset.bottom or 0
end

return function(a1)
    -- Line: 64
    -- upvalues: useTokens (val), useSelector (val), u65 (val), React (val), FFlagAXFixAvatarScreenVR (val), u66 (val)
    -- upvalues: useIsSpatial (val), useAXPartialPageModalFocusHandler (val), u55 (val), u63 (val)
    -- upvalues: selectDeviceOrientation (val), Responsive (val), View (val), Button (val), FillBehavior (val)
    -- upvalues: FFlagAXPartialPageModalBackgroundShim (val), ModalWindow (val), wrapForReactPortal (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = useTokens()
    local v11 = useSelector(u65)
    local Medium = v10.Margin.Medium
    local v12 = UDim.new(0, v10.Margin.Medium)
    local v13 = React.useRef(nil)
    local u22 = if not FFlagAXFixAvatarScreenVR then nil else React.useRef(nil)
    local v14 = nil
    local u35 = nil

    if FFlagAXFixAvatarScreenVR then
        local v15
        v9, v15 = React.useState(Vector2.new(360, 700))
        v14 = v9
        u35 = v15
    end

    v9 = useSelector(u66)
    local u42 = if not FFlagAXFixAvatarScreenVR then nil else useIsSpatial()
    local v16 = useAXPartialPageModalFocusHandler(v13)

    if FFlagAXFixAvatarScreenVR then
        v1 = {u42, v16, u35}
        React.useLayoutEffect(
            function() -- Line: 84; upvalues: u42 (val), u22 (val), u35 (ref)
                if not u42 then
                    return
                end

                local current = u22.current

                if current == nil then
                    return
                end

                local u6 = current:FindFirstAncestorOfClass("SurfaceGui")

                if u6 == nil then
                    return
                end

                u35(u6.AbsoluteSize)

                local u18 = (u6:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 98
                    -- upvalues: u35 (upval), u6 (val)
                    u35(u6.AbsoluteSize)
                end)

                return function() -- Line: 104; upvalues: u18 (val)
                    u18:Disconnect()
                end
            end,
            v1
        )
    end

    local v17 = if not FFlagAXFixAvatarScreenVR then v11 else if not u42 then v11 else v14

    if not u55 then
        if useSelector(selectDeviceOrientation) == Responsive.Keys.Portrait then
            v12 = UDim.new(0, v10.Margin.Large + v9 * u63 / 100)
        end
    elseif v17.X < 540 then
        v12 = UDim.new(0, v10.Margin.Large + v9 * u63 / 100)
    end

    local position = nil

    if a1.position then
        position = a1.position
    end

    function v1() -- Line: 134; upvalues: a1 (val), React (upval), View (upval), Button (upval), FillBehavior (upval)
        local createElement, createElement_2, props, v1, v2, v3, v4
        local v5 = {}

        if a1.buttonStackProps == nil then
            return {}
        end

        local buttons = a1.buttonStackProps.buttons

        for i, v in ipairs(buttons) do
            props = buttons[i].props
            createElement = React.createElement
            v4 = View
            v1 = {tag = "row gap-small wrap auto-y size-full-0 fill-x", key = props.text or i}
            createElement_2 = React.createElement
            v2 = Button
            v3 = {
                text = props.text,
                variant = props.variant,
                onActivated = props.onActivated,
                LayoutOrder = props.layoutOrder or i,
                fillBehavior = FillBehavior.Fill,
                size = props.size,
            }
            v5[i] = (createElement(v4, v1, createElement_2(v2, v3)))
        end

        return v5
    end

    local function v18() -- Line: 164; upvalues: a1 (val), React (upval), Button (upval), FillBehavior (upval)
        local createElement, props, v1, v2
        local v3 = {}

        if a1.buttonStackProps == nil then
            return {}
        end

        local buttons = a1.buttonStackProps.buttons

        for i, v in ipairs(buttons) do
            props = buttons[i].props
            createElement = React.createElement
            v2 = Button
            v1 = {
                text = props.text,
                key = props.text or i,
                variant = props.variant,
                width = UDim.new(1, 0),
                onActivated = props.onActivated,
                LayoutOrder = props.layoutOrder or i,
                fillBehavior = FillBehavior.Fill,
                size = props.size,
            }
            v3[i] = (createElement(v2, v1))
        end

        return v3
    end

    local visible = if a1.visible == nil then true else a1.visible

    if not FFlagAXPartialPageModalBackgroundShim then
        local createElement_8 = React.createElement
        v3 = {
            Text = "",
            AutoButtonColor = false,
            Selectable = false,
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
        }
        v3[React.Event.Activated] = a1.onBackgroundPress
        v3.ZIndex = 5
        v3.Visible = visible
        v3.ref = if not FFlagAXFixAvatarScreenVR then nil else u22
        v4 = {}
        local createElement_9 = React.createElement
        v5 = {
            isFullHeight = false,
            screenSize = v17,
            position = position,
            anchorPoint = a1.anchorPoint,
        }
        v6 = {}
        local createElement_10 = React.createElement
        v7 = {
            tag = "auto-y col size-full-0 align-x-left padding-x-xxlarge padding-top-xxlarge radius-medium",
            Position = UDim2.new(0, 0, 0, Medium),
            backgroundStyle = v10.Color.Surface.Surface_100,
        }
        v7.padding = {bottom = v12}
        v7.ref = if v16 ~= nil then nil else v13
        v7.selectionGroup = if v16 ~= nil then
            nil
        else
            {
                SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            }
        v8 = {
            Content = React.createElement(
                View,
                {tag = "auto-y size-full-0"},
                a1.children
            ),
        }
        local buttonStackProps_2 = a1.buttonStackProps

        if buttonStackProps_2 then
            local createElement_11 = React.createElement
            local v19 = {
                tag = {
                    ["col gap-medium auto-y size-full-0 fill-x"] = not a1.buttonStackProps.rowLayout,
                    ["row gap-small auto-y size-full-0 fill-x"] = a1.buttonStackProps.rowLayout,
                },
            }
            local v20 = if not a1.buttonStackProps.rowLayout then v1() else v18()
            buttonStackProps_2 = createElement_11(View, v19, v20)
        end

        v8.Buttons = buttonStackProps_2
        v6.ContentContainer = createElement_10(View, v7, v8)
        v4.PartialPageModal = createElement_9(ModalWindow, v5, v6)
        v2 = createElement_8("TextButton", v3, v4)
    else
        local createElement = React.createElement
        v3 = {
            isFullHeight = false,
            screenSize = v17,
            position = position,
            anchorPoint = a1.anchorPoint,
        }
        v4 = {}
        local createElement_2 = React.createElement
        v5 = {
            tag = "auto-y col size-full-0 align-x-left padding-x-xxlarge padding-top-xxlarge radius-medium",
            Position = UDim2.new(0, 0, 0, Medium),
            backgroundStyle = v10.Color.Surface.Surface_100,
        }
        v5.padding = {bottom = v12}
        v5.ref = if v16 ~= nil then nil else v13
        v5.selectionGroup = if v16 ~= nil then
            nil
        else
            {
                SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            }
        v6 = {
            Content = React.createElement(
                View,
                {tag = "auto-y size-full-0"},
                a1.children
            ),
        }
        local buttonStackProps = a1.buttonStackProps

        if buttonStackProps then
            local createElement_3 = React.createElement
            v7 = {
                tag = {
                    ["col gap-medium auto-y size-full-0 fill-x"] = not a1.buttonStackProps.rowLayout,
                    ["row gap-small auto-y size-full-0 fill-x"] = a1.buttonStackProps.rowLayout,
                },
            }
            v8 = if not a1.buttonStackProps.rowLayout then v1() else v18()
            buttonStackProps = createElement_3(View, v7, v8)
        end

        v6.Buttons = buttonStackProps
        v4.ContentContainer = createElement_2(View, v5, v6)
        local v21 = createElement(ModalWindow, v3, v4)

        if a1.hasBackgroundShim ~= true then
            local createElement_7 = React.createElement
            v4 = {
                Text = "",
                AutoButtonColor = false,
                Selectable = false,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
            }
            v4[React.Event.Activated] = a1.onBackgroundPress
            v4.ZIndex = 5
            v4.Visible = visible
            v4.ref = if not FFlagAXFixAvatarScreenVR then nil else u22
            v2 = createElement_7(
                "TextButton",
                v4,
                {PartialPageModal = v21}
            )
        else
            local createElement_4 = React.createElement
            v4 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 5,
                Size = UDim2.fromScale(1, 1),
                Visible = visible,
                ref = if not FFlagAXFixAvatarScreenVR then nil else u22,
            }
            local v22 = {}
            local createElement_5 = React.createElement
            v6 = {
                Text = "",
                AutoButtonColor = false,
                Selectable = false,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.new(0, 0, 0),
                BackgroundTransparency = 0.45,
                BorderSizePixel = 0,
                ZIndex = 1,
            }
            v6[React.Event.Activated] = a1.onBackgroundPress
            v22.Scrim = createElement_5("TextButton", v6)
            v22.SheetLayer = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    Size = UDim2.fromScale(1, 1),
                },
                {PartialPageModal = v21}
            )
            v2 = createElement_4("Frame", v4, v22)
        end
    end

    if v16 ~= nil then
        return (wrapForReactPortal(v2, v16, v13))
    end

    return v2
end