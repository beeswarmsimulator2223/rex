-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.useCommentsListReveal
-- Decompile time: 2.32 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)

require(Parent.ViewRecycler)
require(script.Parent.Parent.Rows.CommentRowTypes)

local createCommentsListRevealTracker = require(script.Parent.createCommentsListRevealTracker)

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: React (val), createCommentsListRevealTracker (val)
    -- types: a2: table, a3: function?
    local u6 = React.useRef(a2)
    u6.current = a2
    local u10 = React.useRef(a3)
    u10.current = a3
    local u14 = React.useState(function()
        -- Line: 24
        -- upvalues: createCommentsListRevealTracker (upval), a1 (val), u6 (val), u10 (val)
        return createCommentsListRevealTracker({
            layout = a1,
            getItemKey = function(a1) -- Line: 27; upvalues: u6 (upval); types: a1: number
                local v1 = u6.current[a1]

                if v1 ~= nil then
                    return v1.key
                end

                return nil
            end,
            onReady = function() -- Line: 31; upvalues: u10 (upval)
                local current = u10.current

                if current ~= nil then
                    current()
                end
            end,
        })
    end)
    local v1 = {u14}

    React.useEffect(
        function() -- Line: 40; upvalues: u14 (val)
            local u4 = task.delay(1, u14.reveal)
            return function() -- Line: 42; upvalues: u14 (upval), u4 (val)
                u14.destroy()
                pcall(task.cancel, u4)
            end
        end,
        v1
    )

    return u14
end