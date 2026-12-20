-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useGlobalDefaultSelectionCursor
-- Decompile time: 1.69 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local React = require(Parent.React)
local useCursor = require(Parent.UIBlox).App.SelectionCursor.useCursor
local useDesignTokens = require(Parent.Style).useDesignTokens

return function() -- Line: 10; upvalues: useDesignTokens (val), useCursor (val), React (val), CoreGui (val)
    local v1 = useDesignTokens(function(a1) -- Line: 11
        return {
            width = a1.Size.Size_50,
            radius = UDim.new(0, a1.Radius.Medium),
            offset = a1.Size.Size_50,
        }
    end)
    local v2 = useCursor(v1.radius, v1.offset, v1.width)
    local current = if not v2 then nil else v2.current
    local v3 = {current}

    React.useEffect(
        function() -- Line: 22; upvalues: CoreGui (upval), current (val)
            if CoreGui.SelectionImageObject == nil and current ~= nil then
                CoreGui.SelectionImageObject = current
                return function() -- Line: 26; upvalues: CoreGui (upval)
                    CoreGui.SelectionImageObject = nil
                end
            end

            return nil
        end,
        v3
    )
end