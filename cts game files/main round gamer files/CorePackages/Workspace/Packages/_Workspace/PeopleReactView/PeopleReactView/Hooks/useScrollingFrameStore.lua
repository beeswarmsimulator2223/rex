-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.useScrollingFrameStore
-- Decompile time: 1.23 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetScrollingFrameStore = require(PeopleReactView.Stores.GetScrollingFrameStore)

return function(a1)
    -- Line: 9
    -- upvalues: SignalsReact (val), GetScrollingFrameStore (val), React (val)
    -- types: a1: userdata?
    local u4 = SignalsReact.useSignalState(GetScrollingFrameStore)
    local v1 = React.useRef(false)

    if not v1.current and a1 then
        u4.setScrollingFrame(a1)

        v1.current = true
    end

    local v2 = {u4}
    React.useEffect(
        function() -- Line: 18; upvalues: u4 (val)
            return function() -- Line: 19; upvalues: u4 (upval)
                u4.cleanUp()
            end
        end,
        v2
    )

    return u4
end