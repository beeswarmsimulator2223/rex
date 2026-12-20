-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.AXPartialPageModal
-- Decompile time: 2.21 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local ModalWindow = UIBlox.App.Dialog.Modal.ModalWindow
local ButtonStack = UIBlox.App.Button.ButtonStack
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function isFullWidth(a1) -- Line: 36; types: a1: userdata
    return a1.X <= 540
end

return function(a1)
    -- Line: 41
    -- upvalues: useTokens (val), React (val), ModalWindow (val), View (val), ButtonStack (val)
    -- types: a1: table
    local v1 = useTokens()
    local screenSize = a1.screenSize
    local Medium = v1.Margin.Medium
    local Large = v1.Margin.Large
    local bottomPadding = a1.bottomPadding or UDim.new(0, Medium)

    if not (screenSize.X <= 540) then
        bottomPadding = UDim.new(0, Medium)
    end

    local createElement = React.createElement
    local v2 = {
        Text = "",
        AutoButtonColor = false,
        Selectable = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
    }

    v2[React.Event.Activated] = function() -- Line: 64
    end

    v2.ZIndex = 3
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {
        isFullHeight = false,
        screenSize = screenSize,
        position = a1.position,
        anchorPoint = a1.anchorPoint,
    }
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {
        tag = "auto-y size-full-0 align-x-left col padding-top-medium padding-x-xxlarge padding-top-xxlarge",
        Position = UDim2.new(0, 0, 0, Large),
        backgroundStyle = v1.Color.Surface.Surface_100,
        padding = {bottom = bottomPadding},
    }
    local v7 = {
        Content = React.createElement(
            View,
            {tag = "auto-y size-full-0"},
            a1.children
        ),
    }
    local buttonStackProps = a1.buttonStackProps
        and React.createElement(ButtonStack, a1.buttonStackProps)
    v7.Buttons = buttonStackProps
    v5.ContentContainer = createElement_3(View, v6, v7)
    v3.PartialPageModal = createElement_2(ModalWindow, v4, v5)

    return createElement("TextButton", v2, v3)
end