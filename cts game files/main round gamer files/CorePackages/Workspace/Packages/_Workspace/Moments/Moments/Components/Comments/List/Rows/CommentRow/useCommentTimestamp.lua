-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.useCommentTimestamp
-- Decompile time: 3.54 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local commentTimestamp = require(script.Parent.commentTimestamp)
local useLocalization = Localization.Hooks.useLocalization
local u19 = {
    minutes = "Feature.Moments.Label.CommentTimestampMinutes",
    hours = "Feature.Moments.Label.CommentTimestampHours",
    days = "Feature.Moments.Label.CommentTimestampDays",
    weeks = "Feature.Moments.Label.CommentTimestampWeeks",
    months = "Feature.Moments.Label.CommentTimestampMonths",
    years = "Feature.Moments.Label.CommentTimestampYears",
}

return function(a1)
    -- Line: 25
    -- upvalues: React (val), commentTimestamp (val), useLocalization (val), u19 (val)
    -- types: a1: string
    local v1 = {a1}
    local u6 = React.useMemo(
        function() -- Line: 26; upvalues: commentTimestamp (upval), a1 (val)
            return commentTimestamp.parseTimestamp(a1)
        end,
        v1
    )
    local v2, u11 = React.useState(function() -- Line: 29
        return DateTime.now().UnixTimestampMillis
    end)
    local v3 = {u6}

    React.useEffect(
        function() -- Line: 33; upvalues: u11 (val), u6 (val), commentTimestamp (upval)
            local scheduleUpdate
            u11(DateTime.now().UnixTimestampMillis)

            if u6 == nil then
                return
            end

            local u6_2 = false
            local u7 = nil

            function scheduleUpdate()
                -- Line: 42
                -- upvalues: commentTimestamp (upval), u6 (upval), u7 (ref), u6_2 (ref), u11 (upval)
                -- upvalues: scheduleUpdate (val)
                local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
                local v1 = commentTimestamp.getNextChangeTimestamp(u6, UnixTimestampMillis)

                if v1 == nil then
                    u7 = nil
                    return
                end

                u7 = task.delay(
                    math.max(0, v1 - UnixTimestampMillis) / 1000,
                    function() -- Line: 50; upvalues: u7 (upval), u6_2 (upval), u11 (upval), scheduleUpdate (upval)
                        u7 = nil

                        if u6_2 then
                            return
                        end

                        u11(DateTime.now().UnixTimestampMillis)
                        scheduleUpdate()
                    end
                )
            end

            scheduleUpdate()

            return function() -- Line: 61; upvalues: u6_2 (ref), u7 (ref)
                u6_2 = true

                if u7 ~= nil then
                    task.cancel(u7)

                    u7 = nil
                end
            end
        end,
        v3
    )

    local v4 = commentTimestamp.getRelativeAge(u6, v2)
    local v5 = useLocalization({
        timestamp = if v4 == nil then
            nil
        else
            if v4.unit ~= "now" then
                {u19[v4.unit], count = v4.count}
            else
                "Feature.Moments.Label.CommentTimestampNow",
    })

    if v4 ~= nil then
        return v5.timestamp
    end

    return nil
end