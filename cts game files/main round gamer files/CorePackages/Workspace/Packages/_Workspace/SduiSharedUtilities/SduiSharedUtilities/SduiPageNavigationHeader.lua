-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiPageNavigationHeader
-- Decompile time: 6.48 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local IconButton = Foundation.IconButton
local BuilderIcons = require(Parent.BuilderIcons)
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local SignalsReact = require(Parent.SignalsReact)
local GetDisplayStore = require(Parent.Display).GetDisplayStore
local AppHeaderBar = require(Parent.AppHeaderBar)
local NavButtonType = (require(SduiSharedUtilities.SduiIntegrationTypes)).NavButtonType
local useScrollAwayHeaderPosition = require(SduiSharedUtilities.useScrollAwayHeaderPosition)

local function calculateSize(a1) -- Line: 39; upvalues: GetDisplayStore (val)
    local v1 = GetDisplayStore(a1)
    return UDim2.new(1, 0, 0, (v1.getTopBarHeight(a1)) - (v1.getGuiInset(a1)).top or 0)
end

return React.memo(function(a1)
    -- Line: 47
    -- upvalues: useTokens (val), usePreferredInput (val), Responsive (val), SignalsReact (val), calculateSize (val)
    -- upvalues: React (val), NavButtonType (val), IconButton (val), Foundation (val), BuilderIcons (val)
    -- upvalues: AppHeaderBar (val), useScrollAwayHeaderPosition (val)
    -- types: a1: table
    local closeCallback = a1.closeCallback
    local u3 = useTokens()
    local u10 = usePreferredInput() == Responsive.Input.Directional
    local v1 = SignalsReact.useSignalBinding(calculateSize)
    local useMemo = React.useMemo
    local v2 = {u10, a1.navButtonType, closeCallback}
    local v3 = useMemo(
        function()
            -- Line: 55
            -- upvalues: u10 (val), closeCallback (val), a1 (val), NavButtonType (upval), React (upval), u3 (val)
            -- upvalues: IconButton (upval), Foundation (upval), BuilderIcons (upval)
            if not u10 and closeCallback then
                if a1.navButtonType ~= NavButtonType.back
                    and a1.navButtonType ~= NavButtonType.close then
                    return nil
                end

                return function()
                    -- Line: 60
                    -- upvalues: React (upval), u3 (upval), IconButton (upval), closeCallback (upval)
                    -- upvalues: Foundation (upval), a1 (upval), NavButtonType (upval), BuilderIcons (upval)
                    local createElement = React.createElement
                    local v1 = {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, u3.Size.Size_1400, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    }
                    local v2 = {
                        UIPadding = React.createElement(
                            "UIPadding",
                            {PaddingLeft = UDim.new(0, -u3.Size.Size_250)}
                        ),
                    }
                    local createElement_3 = React.createElement
                    local v3 = {
                        SelectionOrder = 10,
                        isCircular = true,
                        onActivated = closeCallback,
                        size = Foundation.Enums.InputSize.Large,
                    }
                    local v4 = {}
                    local X = if a1.navButtonType ~= NavButtonType.close then
                        BuilderIcons.Icon.ChevronLargeLeft
                    else
                        BuilderIcons.Icon.X
                    v4.name = X
                    v4.variant = Foundation.Enums.IconVariant.Regular
                    v3.icon = v4
                    v2.IconButton = createElement_3(IconButton, v3)

                    return createElement("Frame", v1, v2)
                end
            end

            return nil
        end,
        v2
    )
    local v4 = {
        AppHeaderBarLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
            }
        ),
        AppHeaderBar = React.createElement(
            AppHeaderBar.AppHeaderBar,
            {
                automaticHeight = true,
                shouldRenderTitle = true,
                onMedia = false,
                renderNavigation = v3,
                title = a1.title,
                renderUtilities = a1.renderUtilities,
                paddingLeft = UDim.new(0, 0),
                paddingRight = UDim.new(0, 0),
                isTitleCentered = a1.navButtonType ~= NavButtonType.back,
            }
        ),
    }
    v2 = useScrollAwayHeaderPosition({
        enabled = a1.scrollAwayHeader,
        scrollAwayHeight = if not a1.scrollAwayHeader then nil else v1:getValue().Y.Offset,
    })
    local createElement_3 = React.createElement
    local v5 = {}
    v5[React.Tag] = a1.contentTag
    v5.Size = v1
    v5.LayoutOrder = a1.layoutOrder or -1
    v5.BackgroundTransparency = 1
    v5.BorderSizePixel = 0
    v5.AutomaticSize = if not v3 then nil else Enum.AutomaticSize.Y
    v5.ZIndex = 2
    v5.ClipsDescendants = false

    return createElement_3(
        "Frame",
        v5,
        {
            Content = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    BackgroundColor3 = u3.Color.Surface.Surface_0.Color3,
                    Size = v1,
                    Position = v2,
                    AutomaticSize = if not v3 then nil else Enum.AutomaticSize.Y,
                },
                v4
            ),
        }
    )
end)