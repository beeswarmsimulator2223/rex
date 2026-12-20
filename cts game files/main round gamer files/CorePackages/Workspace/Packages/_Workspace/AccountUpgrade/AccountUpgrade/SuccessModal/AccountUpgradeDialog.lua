-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.SuccessModal.AccountUpgradeDialog
-- Decompile time: 15.15 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local DialogSize = Foundation.Enums.DialogSize
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local FFlagAccountUpgradeOAuthDialogFitsContent = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthDialogFitsContent)

local function useFitHeights(a1) -- Line: 65; upvalues: Foundation (val), React (val); types: a1: boolean
    local u4 = Foundation.Hooks.useOverlay()
    local v1, u9 = React.useBinding((1 / 0))
    local v2, v3 = React.useBinding(0)
    local v4, v5 = React.useBinding(0)
    local v6 = {a1, u4}

    React.useEffect(
        function() -- Line: 70; upvalues: a1 (val), u4 (val), u9 (val)
            if a1 and u4 ~= nil then
                local u2 = u4
                u9(u2.AbsoluteSize.Y)

                local u15 = (u2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 75
                    -- upvalues: u9 (upval), u2 (val)
                    u9(u2.AbsoluteSize.Y)
                end)

                return function() -- Line: 80; upvalues: u15 (val)
                    u15:Disconnect()
                end
            end
        end,
        v6
    )

    return {
        overlayHeight = v1,
        headerHeight = v2,
        setHeaderHeight = v3,
        contentHeight = v4,
        setContentHeight = v5,
    }
end

return function(a1)
    -- Line: 94
    -- upvalues: Foundation (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FFlagAccountUpgradeOAuthDialogFitsContent (val), useFitHeights (val), React (val), View (val)
    -- upvalues: Text (val), Dialog (val), Icon (val), IconName (val), IconSize (val), DialogSize (val)
    -- types: a1: table
    local v1
    local u4 = Foundation.Hooks.useTokens()
    local v2 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isFocusable = a1.isFocusable,
    })
    local v3 = a1.testId or "account-upgrade-dialog"
    local v4 = FFlagAccountUpgradeOAuthDialogFitsContent and a1.fitsContent == true
    local v5 = if not FFlagAccountUpgradeOAuthDialogFitsContent then nil else useFitHeights(v4)
    local v6 = nil

    if not a1.title then
        if a1.title then
            v6 = React.createElement(
                Dialog.Title,
                {text = a1.title}
            )
        end
    elseif v4 then
        v6 = React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = 1,
                padding = {
                    top = UDim.new(0, u4.Size.Size_500),
                    right = UDim.new(0, u4.Size.Size_400 + u4.Size.Size_1000),
                },
                testId = ("%*--title"):format(v3),
            },
            {
                Title = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                        Text = a1.title,
                    }
                ),
            }
        )
    elseif a1.title then
        v6 = React.createElement(
            Dialog.Title,
            {text = a1.title}
        )
    end

    if a1.subtitle then
        v6 = React.createElement(
            View,
            {
                tag = "col gap-xsmall size-full-0 auto-y",
                LayoutOrder = 1,
                testId = ("%*--header"):format(v3),
            },
            {
                Title = v6,
                Subtitle = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                        LayoutOrder = 2,
                        Text = a1.subtitle,
                        testId = ("%*--subtitle"):format(v3),
                    }
                ),
            }
        )
    end

    if a1.onCloseActivated then
        local XLarge = u4.Padding.XLarge
        local Size_400 = u4.Size.Size_400
        v6 = React.createElement(
            View,
            {tag = "col size-full-0 auto-y", LayoutOrder = 1},
            {
                Title = v6,
                CloseButtonAnchor = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = -2147483648,
                        Size = UDim2.fromScale(1, 0),
                    },
                    {
                        CloseButton = React.createElement(
                            View,
                            {
                                tag = "row align-x-center align-y-center anchor-top-right clip",
                                Size = UDim2.fromOffset(u4.Size.Size_1000, u4.Size.Size_1000),
                                padding = UDim.new(0, u4.Size.Size_200),
                                cornerRadius = UDim.new(0, u4.Radius.Medium),
                                cursor = {
                                    radius = UDim.new(0, u4.Radius.Medium),
                                    offset = u4.Size.Size_150,
                                    borderWidth = u4.Stroke.Thicker,
                                },
                                onActivated = a1.onCloseActivated,
                                Position = UDim2.new(1, XLarge - Size_400, 0, Size_400),
                                testId = ("%*--close-button"):format(v3),
                            },
                            {
                                Icon = React.createElement(
                                    Icon,
                                    {
                                        name = IconName.X,
                                        size = IconSize.Large,
                                        style = u4.Color.Content.Emphasis,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    if not v4 or not v5 then
        v1 = React.createElement(
            Dialog.Content,
            {LayoutOrder = 2},
            a1.children
        )
    else
        local setHeaderHeight = v5.setHeaderHeight
        local setContentHeight = v5.setContentHeight

        if v6 then
            v6 = React.createElement(
                View,
                {
                    tag = "col size-full-0 auto-y",
                    LayoutOrder = 1,
                    onAbsoluteSizeChanged = function(a1) -- Line: 201; upvalues: setHeaderHeight (val); types: a1: userdata
                        setHeaderHeight(a1.AbsoluteSize.Y)
                    end,
                },
                {Header = v6}
            )
        end

        local v7 = (React.joinBindings({v5.overlayHeight, v5.headerHeight, v5.contentHeight})):map(function(a1)
            -- Line: 218
            -- upvalues: u4 (val)
            local v1 = a1[2]
            return UDim2.new(1, 0, 0, (math.min(math.ceil(a1[3]), (math.max(0, a1[1] - (u4.Padding.XLarge * 3 + v1 + (if not (v1 > 0) then 0 else u4.Gap.XLarge)))))))
        end)
        local createElement_11 = React.createElement
        local v8 = {tag = "size-full-0 auto-y", LayoutOrder = 2, testId = ("%*--content"):format(v3)}
        local v9 = {}
        local createElement_12 = React.createElement
        local v10 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
            Size = v7,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
            ScrollBarThickness = u4.Size.Size_150,
            ScrollBarImageColor3 = u4.Color.Shift.Shift_400.Color3,
            ScrollBarImageTransparency = u4.Color.Shift.Shift_400.Transparency,
        }
        local v11 = {}
        local createElement_13 = React.createElement
        local v12 = {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }

        v12[React.Change.AbsoluteContentSize] = function(a1)
            -- Line: 248
            -- upvalues: setContentHeight (val)
            -- types: a1: userdata
            setContentHeight(a1.AbsoluteContentSize.Y)
        end

        v11.Layout = createElement_13("UIListLayout", v12)
        v11.Children = React.createElement(React.Fragment, nil, a1.children)
        v9.ScrollingFrame = createElement_12("ScrollingFrame", v10, v11)
        v1 = createElement_11(View, v8, v9)
    end

    return React.createElement(
        Dialog.Root,
        {
            disablePortal = false,
            ref = v2,
            size = DialogSize.Medium,
            hasBackdrop = a1.hasBackdrop,
            onClose = if not a1.onCloseActivated then a1.onClose else nil,
            testId = v3,
        },
        {Title = v6, Content = v1, Actions = a1.actions}
    )
end