-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdPlayer.AdPlayer.components.VideoOverlayComponent
-- Decompile time: 11.87 ms

local AdPlayer = script:FindFirstAncestor("AdPlayer")
local Parent = AdPlayer.Parent
local React = require(Parent.React)
local AdGuiInteractivity = require(Parent.AdGuiInteractivity)
local ReactOtter = require(Parent.ReactOtter)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local Flags = require(AdPlayer.Flags)
local components = script:FindFirstAncestor("components")
local AdLabelComponent = require(components.AdLabelComponent)
local LinearProgressComponent = require(components.LinearProgressComponent)
local AdDropdownMenu = AdGuiInteractivity.AdDropdownMenu
local u41 = Flags.GetAdDropdownButtonDefault()
local u43 = Flags.GetAdDropdownButtonOpen()
local u45 = Flags.GetAdPlayerExitButton()
local u50 = Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)

local function ExitButtonComponent(a1)
    -- Line: 29
    -- upvalues: useTokens (val), React (val), View (val), Image (val), u45 (val)
    return React.createElement(
        View,
        {
            tag = "size-900 radius-circle",
            backgroundStyle = (useTokens()).Color.Common.Scrim,
            onActivated = a1.showExitConfirmationModal,
        },
        {
            icon = React.createElement(
                Image,
                {
                    tag = "size-600 radius-circle position-center-center anchor-center-center",
                    Image = u45,
                }
            ),
        }
    )
end

local function TimerComponent(a1) -- Line: 44; upvalues: React (val), Text (val), u50 (val)
    return React.createElement(
        Text,
        {
            tag = "size-0-500 auto-x content-emphasis",
            LayoutOrder = 2,
            Text = a1.alpha:map(function(a1_2) -- Line: 48; upvalues: a1 (val)
                local v1 = math.ceil((1 - a1_2) * a1.totalDuration)
                return string.format("%02i:%02i", v1 // 60, v1 % 60)
            end),
            fontStyle = {FontSize = 14, Font = u50},
        }
    )
end

local function ScrimComponent(a1) -- Line: 62; upvalues: useTokens (val), ReactOtter (val), React (val), View (val)
    local v1 = useTokens()
    local v2, u7 = ReactOtter.useAnimatedBinding(0)
    local useEffect = React.useEffect
    local v3 = {a1.showScrim}

    useEffect(
        function() -- Line: 66; upvalues: a1 (val), u7 (val), ReactOtter (upval)
            if a1.showScrim then
                u7(ReactOtter.instant(0))
                return nil
            end

            local u9 = false
            task.delay(
                2,
                function() -- Line: 71; upvalues: u9 (ref), u7 (upval), ReactOtter (upval)
                    if not u9 then
                        u7(ReactOtter.spring(1))
                    end
                end
            )

            return function() -- Line: 77; upvalues: u9 (ref)
                u9 = true
            end
        end,
        v3
    )

    local v4 = table.clone(
        a1.children or {}
    )
    v4.scrim = React.createElement(
        View,
        {tag = "size-full", ZIndex = -1, backgroundStyle = v1.Color.Common.Scrim}
    )

    return React.createElement(
        View,
        {tag = "size-full", ZIndex = 0, GroupTransparency = v2},
        v4
    )
end

local function TopContainer(a1) -- Line: 99; upvalues: React (val), View (val)
    return React.createElement(
        View,
        {tag = "size-full-1500 anchor-top-center position-top-center padding-x-medium padding-y-medium"},
        a1.children
    )
end

local function BottomContainer(a1) -- Line: 105; upvalues: React (val), View (val)
    return React.createElement(
        View,
        {
            tag = "size-full-700 anchor-bottom-center padding-x-medium",
            Position = UDim2.new(0.5, 0, 1, -24),
        },
        a1.children
    )
end

local function BottomContainerListContainer(a1) -- Line: 112; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {tag = "size-full-500 row align-x-left align-y-center gap-medium"},
        a1.children
    )
end

return (React.forwardRef(function(a1, a2)
    -- Line: 130
    -- upvalues: React (val), useTokens (val), View (val), StateLayerAffordance (val), BottomContainer (val)
    -- upvalues: AdDropdownMenu (val), BottomContainerListContainer (val), AdLabelComponent (val), u43 (val), u41 (val)
    -- upvalues: ScrimComponent (val), LinearProgressComponent (val), TimerComponent (val), TopContainer (val)
    -- upvalues: ExitButtonComponent (val)
    -- types: a1: table
    local u5, u6 = React.useState(false)
    local u10, u11 = React.useState(false)
    local v1 = useTokens()

    local function dismissModals() -- Line: 135; upvalues: a1 (val), u6 (val)
        a1.setPaused(false)
        a1.dismissModals()
        u6(false)
    end

    React.useImperativeHandle(
        a2,
        function() -- Line: 150; upvalues: dismissModals (val)
            return {dismissModals = dismissModals}
        end
    )

    local v2 = {u10}
    React.useEffect(
        function() -- Line: 156; upvalues: u10 (val), u11 (val)
            if u10 then
                u11(false)
            end
        end,
        v2
    )

    local createElement = React.createElement
    v2 = {
        tag = "size-full",
        onActivated = function() -- Line: 164; upvalues: a1 (val), u6 (val), u11 (val)
            a1.setPaused(false)
            a1.dismissModals()
            u6(false)
            u11(true)
        end,
        stateLayer = {affordance = StateLayerAffordance.None},
    }
    local v3 = {
        persistentBottom = React.createElement(
            BottomContainer,
            {},
            {
                adDropdownMenu = React.createElement(
                    AdDropdownMenu,
                    {
                        transparency = 0.2,
                        showDropDownMenu = u5,
                        onWhyThisAdActivated = a1.showWhyThisAd,
                        onReportAdActivated = a1.showReportAdModal,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.fromOffset(0, -v1.Padding.Small),
                    }
                ),
                leftBottomListContainer = React.createElement(
                    BottomContainerListContainer,
                    {},
                    {
                        adLabel = React.createElement(
                            AdLabelComponent,
                            {
                                Image = if not u5 then u41 else u43,
                                handleToggleAdsModal = function() -- Line: 141; upvalues: a1 (val), u6 (val), u5 (val)
                                    a1.setPaused(false)
                                    a1.dismissModals()
                                    u6(false)

                                    if not u5 then
                                        a1.setPaused(true)
                                        u6(true)
                                    end
                                end,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v4 = {}
    local parentModalOpen = u5 or a1.parentModalOpen or u10
    v4.showScrim = parentModalOpen
    v3.scrim = createElement_6(
        ScrimComponent,
        v4,
        {
            fadingBottom = React.createElement(
                BottomContainer,
                {},
                {
                    progressBar = React.createElement(
                        LinearProgressComponent,
                        {
                            alpha = a1.alpha,
                            Size = UDim2.new(1, 0, 0, 2),
                            Position = UDim2.fromScale(0.5, 1),
                            AnchorPoint = Vector2.new(0.5, 1),
                        }
                    ),
                    bottomListContainer = React.createElement(
                        BottomContainerListContainer,
                        {},
                        {
                            dummyAdLabel = React.createElement(
                                AdLabelComponent,
                                {Visible = false}
                            ),
                            timer = React.createElement(
                                TimerComponent,
                                {alpha = a1.alpha, totalDuration = a1.totalDuration}
                            ),
                        }
                    ),
                }
            ),
            top = React.createElement(
                TopContainer,
                {},
                {
                    closeButton = React.createElement(
                        ExitButtonComponent,
                        {showExitConfirmationModal = a1.showExitConfirmationModal}
                    ),
                }
            ),
        }
    )

    return createElement(View, v2, v3)
end))