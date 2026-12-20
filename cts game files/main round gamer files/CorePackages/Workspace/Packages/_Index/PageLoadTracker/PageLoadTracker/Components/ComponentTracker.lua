-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker.Components.ComponentTracker
-- Decompile time: 8.56 ms

local Parent = script:FindFirstAncestor("PageLoadTracker").Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local SharedFlags = require(Parent.SharedFlags)
local createPageTracker = require(script.Parent.Parent.createPageTracker)
local PageTrackerContext = require(script.Parent.Parent.PageTrackerContext)
local isElementInScreenBounds = require(script.Parent.Parent.isElementInScreenBounds)
local PageLoadConfig = require(script.Parent.Parent.PageLoadConfig)
local VisualDebugManager = require(script.Parent.Parent.VisualDebugManager)
local ExperienceService = (require(Parent.ExperienceService)).ExperienceService

local function usePageTracker(a1, a2)
    -- Line: 16
    -- upvalues: React (val), createPageTracker (val), SharedFlags (val), ExperienceService (val)
    -- types: a1: boolean, a2: string
    local u6 = React.useMemo(
        function() -- Line: 17; upvalues: createPageTracker (upval)
            return createPageTracker()
        end,
        {}
    )

    if not a1 then
        u6:stop()
    else
        u6:start(a2)
    end

    React.useEffect(
        function() -- Line: 27; upvalues: u6 (val), SharedFlags (upval), ExperienceService (upval)
            u6:sendMilestone("first_react_frame_rendered")

            local u13 = nil

            if SharedFlags.FFlagLuaAppPageLoadTrackerJoinExperienceFix then
                u13 = ExperienceService:RegisterForExperienceJoin(function() -- Line: 35; upvalues: u6 (upval)
                    u6:stop()
                end)
            end

            return function() -- Line: 40; upvalues: u6 (upval), SharedFlags (upval), u13 (ref)
                u6:stop()

                if SharedFlags.FFlagLuaAppPageLoadTrackerJoinExperienceFix and u13 then
                    u13:Disconnect()
                end
            end
        end,
        {}
    )

    return u6
end

return function(a1)
    -- Line: 57
    -- upvalues: usePageTracker (val), React (val), SharedFlags (val), VisualDebugManager (val), useSelector (val)
    -- upvalues: PageLoadConfig (val), isElementInScreenBounds (val), PageTrackerContext (val)
    -- types: a1: table
    local u4 = usePageTracker(a1.isActive, a1.componentName)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)

    if SharedFlags.FFlagDebugEnablePageLoadTrackerVisualizer and u8.current == nil then
        u8.current = VisualDebugManager.new()
    end

    local u21 = useSelector(function(a1) -- Line: 69; upvalues: PageLoadConfig (upval)
        return a1.ScreenSize or PageLoadConfig.SCREEN_BOUNDS.DEFAULT_SCREEN_SIZE
    end)
    local u24 = useSelector(function(a1) -- Line: 73; upvalues: PageLoadConfig (upval)
        return a1.TopBar and a1.TopBar.topBarHeight
            or PageLoadConfig.SCREEN_BOUNDS.DEFAULT_TOP_BAR_HEIGHT
    end)

    local function addTrackingToChild(a1)
        -- Line: 77
        -- upvalues: isElementInScreenBounds (upval), u21 (val), u24 (val), u4 (val), SharedFlags (upval), u8 (val)
        -- types: a1: userdata
        if not a1:IsA("GuiObject") then
            return
        end

        if isElementInScreenBounds(a1, u21, u24) then
            u4:onComponentAdded(a1)

            if SharedFlags.FFlagDebugEnablePageLoadTrackerVisualizer then
                u8.current:highlightComponent(a1)
            end
        end
    end

    local function setupChildTracking(a1)
        -- Line: 90
        -- upvalues: SharedFlags (upval), isElementInScreenBounds (upval), u21 (val), u24 (val), u4 (val), u8 (val)
        -- types: a1: userdata
        for i, j in a1:GetDescendants() do
            if SharedFlags.FFlagLuaAppImproveComponentTrackingTiming then
                task.defer(function()
                    -- Line: 93
                    -- upvalues: j (val), isElementInScreenBounds (upval), u21 (upval), u24 (upval), u4 (upval)
                    -- upvalues: SharedFlags (upval), u8 (upval)
                    if not j:IsA("GuiObject") then
                        return
                    end

                    if isElementInScreenBounds(j, u21, u24) then
                        u4:onComponentAdded(j)

                        if SharedFlags.FFlagDebugEnablePageLoadTrackerVisualizer then
                            u8.current:highlightComponent(j)
                        end
                    end
                end)
            elseif j:IsA("GuiObject") and isElementInScreenBounds(j, u21, u24) then
                u4:onComponentAdded(j)

                if SharedFlags.FFlagDebugEnablePageLoadTrackerVisualizer then
                    u8.current:highlightComponent(j)
                end
            end
        end

        return (a1.DescendantAdded:Connect(function(a1)
            -- Line: 100
            -- upvalues: SharedFlags (upval), isElementInScreenBounds (upval), u21 (upval), u24 (upval), u4 (upval)
            -- upvalues: u8 (upval)
            if SharedFlags.FFlagLuaAppImproveComponentTrackingTiming then
                task.defer(function()
                    -- Line: 106
                    -- upvalues: a1 (val), isElementInScreenBounds (upval), u21 (upval), u24 (upval), u4 (upval)
                    -- upvalues: SharedFlags (upval), u8 (upval)
                    if not a1:IsA("GuiObject") then
                        return
                    end

                    if isElementInScreenBounds(a1, u21, u24) then
                        u4:onComponentAdded(a1)

                        if SharedFlags.FFlagDebugEnablePageLoadTrackerVisualizer then
                            u8.current:highlightComponent(a1)
                        end
                    end
                end)
                return
            end

            if not a1:IsA("GuiObject") then
                return
            end

            if isElementInScreenBounds(a1, u21, u24) then
                u4:onComponentAdded(a1)

                if SharedFlags.FFlagDebugEnablePageLoadTrackerVisualizer then
                    u8.current:highlightComponent(a1)
                end
            end
        end))
    end

    if SharedFlags.FFlagDebugEnablePageLoadTrackerVisualizer then
        React.useEffect(
            function() -- Line: 117; upvalues: u8 (val)
                return function() -- Line: 118; upvalues: u8 (upval)
                    u8.current:destroy()
                end
            end,
            {}
        )
    end

    local useLayoutEffect = React.useLayoutEffect
    local v1 = {a1.isActive}

    useLayoutEffect(
        function()
            -- Line: 124
            -- upvalues: a1 (val), u12 (val), setupChildTracking (val), SharedFlags (upval), u4 (val)
            if not a1.isActive then
                return
            end

            local u6 = setupChildTracking(u12.current)

            if not SharedFlags.FFlagPageLoadAllowImprovedDisconnectTiming then
                return function() -- Line: 134; upvalues: u6 (val)
                    u6:Disconnect()
                end
            end

            u4.onCompleteSignal:connect(function() -- Line: 129; upvalues: u6 (val)
                u6:Disconnect()
            end)
        end,
        v1
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, ref = u12, Size = UDim2.fromScale(1, 1)},
        {
            PageTrackerContext = React.createElement(
                PageTrackerContext.Provider,
                {value = u4},
                a1.children
            ),
        }
    )
end