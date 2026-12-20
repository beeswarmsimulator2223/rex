-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.useMessageListLayout
-- Decompile time: 2.07 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local ViewRecycler = require(Parent.ViewRecycler)
local MessageInlineItemMetrics = require(script.Parent.Inline.MessageInlineItemMetrics)
local u20 = table.freeze({accepted = false, geometryChanged = false})

local function rejectEmptyMeasurements(a1) -- Line: 11; upvalues: u20 (val)
    local v1 = table.clone(a1)

    function v1.updateItemMeasurement(a1_2) -- Line: 13; upvalues: u20 (upval), a1 (val)
        if a1_2.length <= 0 then
            return u20
        end

        return a1.updateItemMeasurement(a1_2)
    end

    return v1
end

return function(a1)
    -- Line: 24
    -- upvalues: MessageInlineItemMetrics (val), React (val), ViewRecycler (val), u20 (val)
    -- types: a1: number?
    local MIN_HEIGHT = if a1 == nil then MessageInlineItemMetrics.MIN_HEIGHT else a1
    local v1 = {MIN_HEIGHT}
    local u10 = React.useMemo(
        function() -- Line: 26; upvalues: ViewRecycler (upval), MIN_HEIGHT (val), u20 (upval)
            local u5 = ViewRecycler.Layout.measured({estimatedItemLength = MIN_HEIGHT})
            local v1 = table.clone(u5)

            function v1.updateItemMeasurement(a1) -- Line: 13; upvalues: u20 (upval), u5 (val)
                if a1.length <= 0 then
                    return u20
                end

                return u5.updateItemMeasurement(a1)
            end

            return v1
        end,
        v1
    )
    local v2 = {u10}

    React.useEffect(
        function() -- Line: 31; upvalues: u10 (val)
            return function() -- Line: 32; upvalues: u10 (upval)
                u10.destroy()
            end
        end,
        v2
    )

    return u10
end