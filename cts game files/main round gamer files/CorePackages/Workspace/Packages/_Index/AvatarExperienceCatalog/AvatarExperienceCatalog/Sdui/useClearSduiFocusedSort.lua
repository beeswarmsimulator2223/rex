-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.useClearSduiFocusedSort
-- Decompile time: 0.88 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch

return function(a1) -- Line: 27; upvalues: useDispatch (val), React (val); types: a1: table
    local u2 = useDispatch()
    return React.useCallback(
        function(a1_2) -- Line: 29; upvalues: u2 (val), a1 (val); types: a1_2: string?
            if not a1_2 then
                return
            end

            u2(a1.ClearWidgetInfo(nil, a1_2))
        end,
        {u2, a1.ClearWidgetInfo}
    )
end