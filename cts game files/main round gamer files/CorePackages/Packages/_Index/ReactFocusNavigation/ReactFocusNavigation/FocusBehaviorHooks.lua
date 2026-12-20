-- Script path: game:GetService("CorePackages").Packages._Index.ReactFocusNavigation.ReactFocusNavigation.FocusBehaviorHooks
-- Decompile time: 2.36 ms

local Parent = script.Parent.Parent
require(Parent.FocusNavigation)

local FocusBehaviors = require(Parent.FocusBehaviors)
local React = require(Parent.React)
local default = FocusBehaviors.default
local mostRecent = FocusBehaviors.mostRecent
local mostRecentOrDefault = FocusBehaviors.mostRecentOrDefault
local useContainerFocusBehavior = require(script.Parent.useContainerFocusBehavior)

return {
    useDefaultFocusBehavior = function(a1) -- Line: 15; upvalues: React (val), default (val), useContainerFocusBehavior (val)
        local u4, v1 = React.useState(nil)
        local v2 = {u4}

        return v1,
            (useContainerFocusBehavior(
                React.useMemo(
                    function() -- Line: 20; upvalues: default (upval), u4 (val)
                        return default(u4)
                    end,
                    v2
                ),
                a1
            ))
    end,
    useMostRecentFocusBehavior = function(a1) -- Line: 29; upvalues: React (val), mostRecent (val), useContainerFocusBehavior (val)
        return useContainerFocusBehavior(
            React.useMemo(
                mostRecent,
                {}
            ),
            a1
        )
    end,
    useMostRecentOrDefaultFocusBehavior = function(a1) -- Line: 35; upvalues: React (val), mostRecentOrDefault (val), useContainerFocusBehavior (val)
        local u4, v1 = React.useState(nil)
        local v2 = {u4}

        return v1,
            (useContainerFocusBehavior(
                React.useMemo(
                    function() -- Line: 40; upvalues: mostRecentOrDefault (upval), u4 (val)
                        return mostRecentOrDefault(u4)
                    end,
                    v2
                ),
                a1
            ))
    end,
}