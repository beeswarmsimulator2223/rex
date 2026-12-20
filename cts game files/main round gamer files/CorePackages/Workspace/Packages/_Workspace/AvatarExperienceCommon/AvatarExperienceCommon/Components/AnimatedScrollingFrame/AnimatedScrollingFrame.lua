-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.AnimatedScrollingFrame.AnimatedScrollingFrame
-- Decompile time: 3.72 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local React = require(Parent.React)
local useAXAnimateScrollFrame = require(script.Parent.useAXAnimateScrollFrame)

return React.forwardRef(function(a1, a2) -- Line: 8; upvalues: React (val), useAXAnimateScrollFrame (val)
    local u5 = React.useRef(nil)
    useAXAnimateScrollFrame(u5)

    local v1 = {a2}
    local v2 = React.useCallback(
        function(a1) -- Line: 11; upvalues: u5 (val), a2 (val); types: a1: userdata?
            u5.current = a1

            if typeof(a2) == "table" then
                a2.current = a1
                return
            end

            if typeof(a2) == "function" then
                a2(a1)
            end
        end,
        v1
    )
    local v3 = table.clone(a1)
    v3.children = nil
    v3.ref = v2

    return React.createElement("ScrollingFrame", v3, a1.children)
end)