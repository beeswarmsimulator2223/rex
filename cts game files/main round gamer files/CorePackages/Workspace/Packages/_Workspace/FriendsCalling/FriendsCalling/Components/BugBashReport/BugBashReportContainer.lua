-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.BugBashReport.BugBashReportContainer
-- Decompile time: 2.49 ms

local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local BugBashReportView = require(script.Parent.BugBashReportView)
local useBugBashReportViewModel = require(script.Parent.useBugBashReportViewModel)

local function InExperienceFocusNavigation(a1)
    -- Line: 15
    -- upvalues: React (val), ReactFocusNavigation (val), FocusNavigationUtils (val)
    -- types: a1: table
    local u4 = React.useState(function() -- Line: 16; upvalues: ReactFocusNavigation (upval)
        return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    end)
    local v1 = {u4}

    React.useEffect(
        function() -- Line: 19; upvalues: u4 (val)
            return function() -- Line: 20; upvalues: u4 (upval)
                u4:teardown()
            end
        end,
        v1
    )

    return React.createElement(
        ReactFocusNavigation.FocusNavigationContext.Provider,
        {value = u4},
        {
            FocusNavigableSurfaceRegistry = React.createElement(FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider, nil, a1.children),
        }
    )
end

return function(a1)
    -- Line: 36
    -- upvalues: useBugBashReportViewModel (val), React (val), BugBashReportView (val)
    -- upvalues: InExperienceFocusNavigation (val)
    local v1 = React.createElement(BugBashReportView, (useBugBashReportViewModel(a1)))

    if a1.isInExperience then
        return React.createElement(
            InExperienceFocusNavigation,
            nil,
            {BugBashReport = v1}
        )
    end

    return v1
end