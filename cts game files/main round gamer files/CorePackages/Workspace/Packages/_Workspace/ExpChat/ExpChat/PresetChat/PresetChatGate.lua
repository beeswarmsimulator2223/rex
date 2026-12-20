-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetChatGate
-- Decompile time: 1.23 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

require(script.Parent.Constants)

local useLayoutMode = require(script.Parent.useLayoutMode)
local usePresetSurfaceAvailable = require(script.Parent.usePresetSurfaceAvailable)

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: usePresetSurfaceAvailable (val), useLayoutMode (val), React (val)
    -- types: a1: table
    local v1 = usePresetSurfaceAvailable(a1.targetTextChannel)
    local v2 = useLayoutMode()

    if not v1 then
        return nil
    end

    if a1.layoutMode ~= nil and v2 ~= a1.layoutMode then
        return nil
    end

    return React.createElement(React.Fragment, nil, a1.children)
end)