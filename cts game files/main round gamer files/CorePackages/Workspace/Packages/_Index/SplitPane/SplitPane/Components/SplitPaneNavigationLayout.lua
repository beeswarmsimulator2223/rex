-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitPaneNavigationLayout
-- Decompile time: 13.17 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local AppSplitView = require(Parent.AppSplitView)
local Constants = require(Parent.NavigationRodux).Constants
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SharedFlags = require(Parent.SharedFlags)
local SplitView = AppSplitView.SplitView
local Enums = AppSplitView.Enums
local useSplitPaneRender = require(script.Parent.Parent.Hooks.useSplitPaneRender)
local useSplitPaneFocusNavBridge = require(script.Parent.Parent.Hooks.useSplitPaneFocusNavBridge)
local FFlagSplitPaneEducationalTour = SharedFlags.FFlagSplitPaneEducationalTour
local FFlagNavigationCommandHandle = SharedFlags.FFlagNavigationCommandHandle
local FFlagSplitPaneKeepRootStackMounted = SharedFlags.FFlagSplitPaneKeepRootStackMounted
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local SplitPaneEducationalTour = if not FFlagSplitPaneEducationalTour then
    nil
else
    require(script.Parent.SplitPaneEducationalTour)
local SupportPaneTopRoutePublisher = if not FFlagNavigationCommandHandle then
    nil
else
    require(script.Parent.SupportPaneTopRoutePublisher)
local u61 = {[Constants.TempRnSwitchNavigatorName] = true}

if Constants.HomeContainerName ~= nil then
    u61[Constants.HomeContainerName] = true
end

local function getActiveRouteName(a1) -- Line: 37; upvalues: u61 (val)
    local v1 = a1

    while v1 ~= nil do
        if not u61[v1.routeName] or v1.routes == nil or v1.index == nil then
            break
        end

        v1 = v1.routes[v1.index]
    end

    if v1 ~= nil then
        return v1.routeName
    end

    return nil
end

local function isHomeActive(a1)
    -- Line: 50
    -- upvalues: getActiveRouteName (val), RobloxAppEnums (val), Enums (val)
    -- types: a1: table
    local options
    local v1 = a1[1]

    if (getActiveRouteName(if v1 == nil then nil else if v1.descriptor == nil then nil else v1.descriptor.state))
        ~= RobloxAppEnums.AppPage.Home then
        return false
    end

    local v2 = #a1

    for i = 2, v2 do
        options = if a1[i].descriptor == nil then nil else a1[i].descriptor.options

        if options ~= nil and options.splitPaneEligibility == Enums.SplitPaneSlot.Support then
            continue
        end

        return false
    end

    return true
end

local function useSupportPaneAnchorRef() -- Line: 67; upvalues: React (val)
    local u3 = React.useRef(nil)
    return u3,
        (React.useCallback(
            function(a1) -- Line: 70; upvalues: u3 (val); types: a1: userdata?
                u3.current = a1
            end,
            {}
        ))
end

return function(a1)
    -- Line: 88
    -- upvalues: useSplitPaneRender (val), React (val), useSplitPaneFocusNavBridge (val)
    -- upvalues: FFlagSplitPaneEducationalTour (val), useSupportPaneAnchorRef (val)
    -- upvalues: FFlagSplitPaneKeepRootStackMounted (val), SplitPaneStore (val), SplitView (val), Enums (val)
    -- upvalues: FFlagNavigationCommandHandle (val), isHomeActive (val), SupportPaneTopRoutePublisher (val)
    -- upvalues: SplitPaneEducationalTour (val)
    -- types: a1: table
    local Horizontal, state, supportPaneMode, v1, v2, v3, v4, v5, v6
    local v7 = useSplitPaneRender(a1.screens, a1.cards, a1.paneIndices, a1.isRouteActiveOnPane)
    local v8 = React.useRef(nil)

    useSplitPaneFocusNavBridge(v8)

    local isRootAppStack = FFlagSplitPaneEducationalTour and v7.isRootAppStack
    local v9 = nil
    local v10 = nil

    if FFlagSplitPaneEducationalTour then
        v3, v4 = useSupportPaneAnchorRef()
        v9 = v3
        v10 = v4
    end

    v3 = nil

    if FFlagSplitPaneKeepRootStackMounted then
        v4 = React.useCallback(
            function(a1) -- Line: 104; upvalues: SplitPaneStore (upval); types: a1: userdata?
                SplitPaneStore.getStore().setRootStackSize(if a1 == nil then nil else a1.AbsoluteSize)
            end,
            {}
        )

        if a1.isSplitLayoutEnabled == false or a1.keepsRootStackMounted == true then
            v3 = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    ref = v4,
                    [React.Change.AbsoluteSize] = v4,
                }
            )
        end
    end

    if not FFlagSplitPaneKeepRootStackMounted then
        if not v7.isBreakpointEnabled then
            v4 = table.clone(v7.primarySlotChildren)

            for k, n in v7.overlaySlotChildren do
                v4[k] = n
            end

            return React.createElement(React.Fragment, nil, v4)
        end

        state = nil

        if FFlagNavigationCommandHandle and a1.isRouteActiveOnPane then
            v5 = #a1.paneIndices

            if v5 > 0 then
                v5 = a1.screens[a1.paneIndices[#a1.paneIndices]]
                state = if v5 == nil then nil else v5.descriptor.state
            end
        end

        supportPaneMode = v7.supportPaneMode
        v6 = isRootAppStack

        if v6 then
            v6 = false

            if v7.supportContentProps.paneCount == 0 then
                v6 = not v7.supportContentProps.hasDetailOnTop and isHomeActive(a1.screens)
            end
        end

        v1 = if v7.renderSupportContent == nil then
            React.createElement(
                "Frame",
                {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1)},
                v7.supportSlotChildren
            )
        else
            v7.renderSupportContent(v7.supportContentProps, v7.supportSlotChildren)

        if isRootAppStack and v10 ~= nil then
            v1 = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ref = v10,
                    Size = UDim2.fromScale(1, 1),
                },
                {SupportContent = v1}
            )
        end

        v2 = {
            width = v7.supportWidth,
            minWidth = v7.supportMinWidth,
            maxWidth = v7.supportMaxWidth,
        }
        Horizontal = if supportPaneMode ~= Enums.SupportPaneMode.Normal then
            Enums.PaneResizable.None
        else
            if not v7.supportPaneResizable then
                Enums.PaneResizable.None
            else
                Enums.PaneResizable.Horizontal
        v2.resizable = Horizontal
        v2.element = v1

        return React.createElement(
            React.Fragment,
            nil,
            {
                RootStackSizeProbe = v3,
                SplitView = React.createElement(
                    SplitView,
                    {
                        supportPane = v2,
                        supportPaneMode = supportPaneMode,
                        supportResizerAbovePane = v7.supportResizerAbovePane,
                        onSupportPaneWidthChanged = v7.onSupportPaneWidthChanged,
                        onContentRegionRectChanged = v7.onContentRegionRectChanged,
                    },
                    {
                        ContentPaneSurface = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                Size = UDim2.fromScale(1, 1),
                                ref = v8,
                            },
                            v7.primarySlotChildren
                        ),
                    }
                ),
                TopRoutePublisher = if state == nil then
                    nil
                else
                    React.createElement(
                        SupportPaneTopRoutePublisher,
                        {routeState = state}
                    ),
                EducationalTour = if not isRootAppStack then
                    nil
                else
                    React.createElement(
                        SplitPaneEducationalTour,
                        {
                            supportPaneRef = v9,
                            supportPaneMode = supportPaneMode,
                            isSupportSurfaceEligible = v6,
                        }
                    ),
                Overlay = if not (next(v7.overlaySlotChildren) ~= nil) then
                    nil
                else
                    React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ZIndex = 10,
                            Size = UDim2.fromScale(1, 1),
                        },
                        v7.overlaySlotChildren
                    ),
            }
        )
    end

    if a1.isSplitLayoutEnabled == false then
        return React.createElement(
            React.Fragment,
            nil,
            {
                RootStackSizeProbe = v3,
                SplitView = React.createElement(
                    SplitView,
                    {supportPaneMode = Enums.SupportPaneMode.Normal},
                    {
                        ContentPaneSurface = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                Size = UDim2.fromScale(1, 1),
                                ref = v8,
                            },
                            a1.cards
                        ),
                    }
                ),
            }
        )
    end

    if a1.keepsRootStackMounted == true and not v7.isBreakpointEnabled then
        return React.createElement(
            React.Fragment,
            nil,
            {
                RootStackSizeProbe = v3,
                SplitView = React.createElement(
                    SplitView,
                    {supportPaneMode = Enums.SupportPaneMode.Normal},
                    {
                        ContentPaneSurface = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                Size = UDim2.fromScale(1, 1),
                                ref = v8,
                            },
                            a1.cards
                        ),
                    }
                ),
            }
        )
    end

    if not v7.isBreakpointEnabled then
        v4 = table.clone(v7.primarySlotChildren)

        for i, j in v7.overlaySlotChildren do
            v4[i] = j
        end

        return React.createElement(React.Fragment, nil, v4)
    end

    state = nil

    if FFlagNavigationCommandHandle and a1.isRouteActiveOnPane then
        v5 = #a1.paneIndices

        if v5 > 0 then
            v5 = a1.screens[a1.paneIndices[#a1.paneIndices]]
            state = if v5 == nil then nil else v5.descriptor.state
        end
    end

    supportPaneMode = v7.supportPaneMode
    v6 = isRootAppStack

    if v6 then
        v6 = false

        if v7.supportContentProps.paneCount == 0 then
            v6 = not v7.supportContentProps.hasDetailOnTop and isHomeActive(a1.screens)
        end
    end

    v1 = if v7.renderSupportContent == nil then
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1)},
            v7.supportSlotChildren
        )
    else
        v7.renderSupportContent(v7.supportContentProps, v7.supportSlotChildren)

    if isRootAppStack and v10 ~= nil then
        v1 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ref = v10,
                Size = UDim2.fromScale(1, 1),
            },
            {SupportContent = v1}
        )
    end

    v2 = {
        width = v7.supportWidth,
        minWidth = v7.supportMinWidth,
        maxWidth = v7.supportMaxWidth,
    }
    Horizontal = if supportPaneMode ~= Enums.SupportPaneMode.Normal then
        Enums.PaneResizable.None
    else
        if not v7.supportPaneResizable then
            Enums.PaneResizable.None
        else
            Enums.PaneResizable.Horizontal
    v2.resizable = Horizontal
    v2.element = v1

    return React.createElement(
        React.Fragment,
        nil,
        {
            RootStackSizeProbe = v3,
            SplitView = React.createElement(
                SplitView,
                {
                    supportPane = v2,
                    supportPaneMode = supportPaneMode,
                    supportResizerAbovePane = v7.supportResizerAbovePane,
                    onSupportPaneWidthChanged = v7.onSupportPaneWidthChanged,
                    onContentRegionRectChanged = v7.onContentRegionRectChanged,
                },
                {
                    ContentPaneSurface = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.fromScale(1, 1),
                            ref = v8,
                        },
                        v7.primarySlotChildren
                    ),
                }
            ),
            TopRoutePublisher = if state == nil then
                nil
            else
                React.createElement(
                    SupportPaneTopRoutePublisher,
                    {routeState = state}
                ),
            EducationalTour = if not isRootAppStack then
                nil
            else
                React.createElement(
                    SplitPaneEducationalTour,
                    {
                        supportPaneRef = v9,
                        supportPaneMode = supportPaneMode,
                        isSupportSurfaceEligible = v6,
                    }
                ),
            Overlay = if not (next(v7.overlaySlotChildren) ~= nil) then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 10,
                        Size = UDim2.fromScale(1, 1),
                    },
                    v7.overlaySlotChildren
                ),
        }
    )
end