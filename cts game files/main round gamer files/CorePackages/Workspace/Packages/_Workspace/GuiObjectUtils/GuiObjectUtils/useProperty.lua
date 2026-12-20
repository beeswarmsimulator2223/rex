-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GuiObjectUtils.GuiObjectUtils.useProperty
-- Decompile time: 4.28 ms

local Parent = (script:FindFirstAncestor("GuiObjectUtils")).Parent
local React = require(Parent.React)

local function getRefValue(a1) -- Line: 10
    if typeof(a1) == "table" then
        return a1.current
    end

    return a1
end

return function(a1, a2) -- Line: 47; upvalues: React (val); types: a2: string
    local current = if typeof(a1) ~= "table" then a1 else a1.current
    local v1, u13 = React.useState(function() -- Line: 50; upvalues: current (val), a2 (val)
        if current then
            return current[a2]
        end

        return nil
    end)
    local v2 = {a1, a2}
    local u21 = React.useCallback(
        function() -- Line: 55; upvalues: a1 (val), a2 (val), u13 (val)
            local current = if typeof(a1) ~= "table" then a1 else a1.current

            if current then
                u13(current[a2])
            end
        end,
        v2
    )
    local v3 = {current, a2, u21}

    React.useEffect(
        function() -- Line: 66; upvalues: a1 (val), a2 (val), u21 (val)
            local u16 = nil
            local current = if typeof(a1) ~= "table" then a1 else a1.current

            if current then
                u16 = (current:GetPropertyChangedSignal(a2)):Connect(u21)
                u21()
            end

            return function() -- Line: 76; upvalues: u16 (ref)
                if u16 then
                    u16:Disconnect()
                end
            end
        end,
        v3
    )

    return v1
end