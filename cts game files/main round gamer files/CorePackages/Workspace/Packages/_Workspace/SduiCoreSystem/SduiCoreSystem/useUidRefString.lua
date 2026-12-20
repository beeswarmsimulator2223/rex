-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.useUidRefString
-- Decompile time: 1.53 ms

local Parent = (script:FindFirstAncestor("SduiCoreSystem")).Parent
local React = require(Parent.React)
local u9 = 0

local function getNextUidKey() -- Line: 8; upvalues: u9 (ref)
    u9 = u9 + 1
    return (tostring(u9))
end

return function() -- Line: 13; upvalues: React (val), u9 (ref)
    local v1 = React.useRef(nil)

    if v1.current == nil then
        u9 = u9 + 1
        v1.current = tostring(u9)
    end

    return v1
end