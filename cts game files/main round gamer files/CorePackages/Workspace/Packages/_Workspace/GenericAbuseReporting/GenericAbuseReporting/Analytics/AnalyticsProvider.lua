-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Analytics.AnalyticsProvider
-- Decompile time: 3.32 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)
local submitAnalytics = require(script.Parent.submitAnalytics)
local AnalyticsSubmitContext = require(script.Parent.AnalyticsSubmitContext)
local AnalyticsStateContext = require(script.Parent.AnalyticsStateContext)
local AnalyticsDispatchContext = require(script.Parent.AnalyticsDispatchContext)
local AnalyticsReducer = require(script.Parent.AnalyticsReducer)

return function(a1)
    -- Line: 22
    -- upvalues: React (val), AnalyticsReducer (val), submitAnalytics (val), AnalyticsSubmitContext (val)
    -- upvalues: AnalyticsStateContext (val), AnalyticsDispatchContext (val)
    -- types: a1: table
    local u7, v1 = React.useReducer(AnalyticsReducer.reducer, AnalyticsReducer.initialState)
    return React.createElement(
        AnalyticsSubmitContext.Provider,
        {
            value = React.useCallback(
                function(a1_2) -- Line: 25; upvalues: a1 (val), u7 (val), submitAnalytics (upval)
                    local v1 = if not a1.onBeforeSubmitAnalytics then
                        u7
                    else
                        a1.onBeforeSubmitAnalytics(u7)

                    if v1 then
                        if a1.onSubmitAnalytics then
                            a1.onSubmitAnalytics(v1, a1_2)
                            return
                        end

                        submitAnalytics(v1, a1_2)
                    end
                end,
                {u7, a1.onBeforeSubmitAnalytics, a1.onSubmitAnalytics}
            ),
        },
        {
            stateProvider = React.createElement(
                AnalyticsStateContext.Provider,
                {value = u7},
                {
                    dispatchProvider = React.createElement(
                        AnalyticsDispatchContext.Provider,
                        {value = v1},
                        a1.children
                    ),
                }
            ),
        }
    )
end