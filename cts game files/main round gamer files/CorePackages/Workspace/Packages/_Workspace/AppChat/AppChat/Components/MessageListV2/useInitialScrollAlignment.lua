-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.useInitialScrollAlignment
-- Decompile time: 1.12 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local ViewRecycler = require(Parent.ViewRecycler)

return function(a1, a2, a3, a4)
    -- Line: 9
    -- upvalues: React (val), ViewRecycler (val)
    -- types: a1: boolean, a2: boolean, a3: table, a4: userdata?
    local v1 = React.useRef(nil)
    local u11 = React.useRef(false)

    if v1.current == nil and not a2 then
        local Start = if not a1 then
            ViewRecycler.ScrollAlignment.End
        else
            ViewRecycler.ScrollAlignment.Start
        v1.current = Start
    end

    local current = v1.current
    local v2 = {a2, current, a4}

    React.useEffect(
        function() -- Line: 27; upvalues: a2 (val), u11 (val), current (val), ViewRecycler (upval), a3 (val)
            if a2 then
                u11.current = false
                return
            end

            if not u11.current and current == ViewRecycler.ScrollAlignment.Start then
                local current_2 = a3.current

                if current_2 == nil then
                    return
                end

                u11.current = true
                current_2.scrollToStart()
            end
        end,
        v2
    )

    return current
end