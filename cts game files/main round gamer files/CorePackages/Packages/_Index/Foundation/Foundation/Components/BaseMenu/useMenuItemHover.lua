-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.useMenuItemHover
-- Decompile time: 2.05 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

return function(a1) -- Line: 28; upvalues: React (val); types: a1: table
    local useEffect = React.useEffect
    local v1 = {
        a1.isSubmenu,
        a1.isDisabled,
        a1.id,
        a1.depth,
        a1.hoverCloseAtDepth,
        a1.hoverOpenAtDepth,
        a1.itemRef,
    }

    useEffect(
        function() -- Line: 30; upvalues: a1 (val)
            if a1.itemRef.current == nil or typeof(a1.itemRef.current) ~= "Instance" then
                return
            end

            local u18 = (a1.itemRef.current:GetPropertyChangedSignal("GuiState")):Connect(function()
                -- Line: 38
                -- upvalues: a1 (upval)
                if not a1.isSubmenu then
                    if a1.itemRef.current.GuiState == Enum.GuiState.Hover
                        and a1.hoverCloseAtDepth then
                        a1.hoverCloseAtDepth(a1.depth)
                    end

                    return
                end

                if a1.isDisabled then
                    return
                end

                if a1.itemRef.current.GuiState == Enum.GuiState.Hover then
                    if not a1.hoverOpenAtDepth then
                        return
                    end

                    a1.hoverOpenAtDepth(a1.depth, a1.id)

                    return
                end

                if not a1.hoverCloseAtDepth then
                    return
                end

                a1.hoverCloseAtDepth(a1.depth)
            end)

            return function() -- Line: 64; upvalues: u18 (val)
                u18:Disconnect()
            end
        end,
        v1
    )
end