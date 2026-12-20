-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useStableSignal
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1) -- Line: 21; upvalues: React (val), Signals (val)
    local v1 = React.useRef(nil)

    if v1.current == nil then
        local v2, v3 = Signals.createSignal(a1)
        v1.current = {get = v2, set = v3}
    end

    local current = v1.current

    return current.get, current.set
end