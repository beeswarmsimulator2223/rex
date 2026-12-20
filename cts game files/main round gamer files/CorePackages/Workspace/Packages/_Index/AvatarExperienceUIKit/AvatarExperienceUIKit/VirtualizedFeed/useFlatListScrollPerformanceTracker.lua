-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.VirtualizedFeed.useFlatListScrollPerformanceTracker
-- Decompile time: 1.80 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local createScrollIntervalPerformanceTracker = (require(Parent.IntervalPerformanceTracker)).createScrollIntervalPerformanceTracker

local function getNativeScrollingFrame(a1) -- Line: 23; types: a1: table
    local current = a1.current

    if current == nil then
        return nil
    end

    local v1 = current:getNativeScrollRef()

    if v1 ~= nil and v1._nativeRef ~= nil then
        return v1._nativeRef.current
    end

    return nil
end

return function(a1, a2, a3)
    -- Line: 35
    -- upvalues: React (val), createScrollIntervalPerformanceTracker (val)
    -- types: a1: string?, a2: table
    local v1 = {a1, a2, a3}
    React.useEffect(
        function() -- Line: 40; upvalues: a1 (val), a2 (val), createScrollIntervalPerformanceTracker (upval)
            local current_2

            if a1 == nil then
                return
            end

            local current = a2.current

            if current ~= nil then
                local v1 = current:getNativeScrollRef()
                current_2 = if v1 == nil then
                    nil
                else
                    if v1._nativeRef ~= nil then v1._nativeRef.current else nil
            else
                current_2 = nil
            end

            if current_2 == nil then
                return
            end

            local u15 = createScrollIntervalPerformanceTracker(a1, current_2)
            local u23 = (current_2:GetPropertyChangedSignal("CanvasPosition")):Connect(u15.onScrollTick)

            return function() -- Line: 52; upvalues: u23 (val), u15 (val)
                u23:Disconnect()
                u15.cleanup()
            end
        end,
        v1
    )
end