-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker.Hooks.usePageTracker
-- Decompile time: 1.63 ms

local Parent = script:FindFirstAncestor("PageLoadTracker").Parent
local React = require(Parent.React)
local PageTrackerContext = require(script.Parent.Parent.PageTrackerContext)

require(script.Parent.Parent.createPageTracker)

local Signal = (require(script.Parent.Parent.Parent.AppCommonLib)).Signal
local FFlagLuaAppEnableChatMilestones = (require(Parent.SharedFlags)).FFlagLuaAppEnableChatMilestones

local function createNoOpTracker() -- Line: 11; upvalues: Signal (val)
    return {
        pageName = "",
        startTime = 0,
        lastActivityTime = 0,
        isActive = false,
        numLoads = 0,
        onCompleteSignal = Signal.new(),
        sentMilestones = {},
        start = function() -- Line: 22
        end,
        logMilestone = function() -- Line: 23
        end,
        stop = function() -- Line: 24
        end,
        onComponentAdded = function() -- Line: 25
        end,
        complete = function() -- Line: 26
        end,
        sendMilestone = function() -- Line: 27
        end,
    }
end

return function()
    -- Line: 31
    -- upvalues: React (val), PageTrackerContext (val), FFlagLuaAppEnableChatMilestones (val), createNoOpTracker (val)
    local v1 = React.useContext(PageTrackerContext)

    if v1 == nil then
        if FFlagLuaAppEnableChatMilestones then
            return React.useMemo(
                function() -- Line: 36; upvalues: createNoOpTracker (upval)
                    return (createNoOpTracker())
                end,
                {}
            )
        end

        error("usePageTracker must be used within a PageTrackerContext.Provider")
    end

    return v1
end