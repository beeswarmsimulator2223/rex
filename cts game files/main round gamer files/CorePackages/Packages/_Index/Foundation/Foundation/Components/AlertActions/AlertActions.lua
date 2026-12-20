-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.AlertActions.AlertActions
-- Decompile time: 4.65 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local Button = require(Foundation.Components.Button)
local InputSize = require(Foundation.Enums.InputSize)
local Logger = require(Foundation.Utility.Logger)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local MAX_ACTION_COUNT = (require(script.Parent.AlertConstants)).MAX_ACTION_COUNT
local u46 = {testId = "--foundation-alert-actions"}

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: withDefaults (val), u46 (val), React (val), MAX_ACTION_COUNT (val), Logger (val), Dash (val)
    -- upvalues: InputSize (val), Button (val), View (val), withCommonProps (val)
    -- types: a1: table
    local u4 = withDefaults(a1, u46)
    local useEffect = React.useEffect
    local v1 = {u4.actions}

    useEffect(
        function() -- Line: 35; upvalues: u4 (val), MAX_ACTION_COUNT (upval), Logger (upval)
            if u4.actions then
                local v1 = #u4.actions

                if MAX_ACTION_COUNT < v1 then
                    Logger:warning((("Alert components only support up to %* actions"):format(MAX_ACTION_COUNT)))
                end
            end
        end,
        v1
    )

    local useMemo = React.useMemo
    v1 = {u4.actions, u4.testId}
    local v2 = useMemo(
        function()
            -- Line: 41
            -- upvalues: u4 (val), MAX_ACTION_COUNT (upval), Dash (upval), InputSize (upval), React (upval)
            -- upvalues: Button (upval)
            if u4.actions then
                local v1 = #u4.actions

                if v1 > 0 then
                    local join, v2, v3, v4
                    v1 = {}

                    for i, j in u4.actions do
                        if MAX_ACTION_COUNT < i then
                            break
                        end

                        join = Dash.join
                        v4 = {
                            LayoutOrder = i,
                            size = InputSize.Small,
                            testId = ("%*--action-%*"):format(u4.testId, i),
                        }
                        v2 = join(j, v4)
                        v3 = "ActionButton" .. i
                        v1[v3] = (React.createElement(Button, v2))
                    end

                    return v1
                end
            end

            return nil
        end,
        v1
    )

    if not v2 then
        return nil
    end

    return React.createElement(
        View,
        withCommonProps(
            u4,
            {tag = u4.tag or "auto-xy row gap-small", padding = u4.padding}
        ),
        v2
    )
end)