-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.FocusNavigation.useInitialFocusOnTag
-- Decompile time: 4.23 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local CollectionService = game:GetService("CollectionService")
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local FFlagLuaAppMediaGalleryGamepadSupport = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryGamepadSupport

return function(a1, a2)
    -- Line: 13
    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (val), Responsive (val), ReactFocusNavigation (val), React (val)
    -- upvalues: CollectionService (val)
    -- types: a1: string, a2: table
    local u10 = if not FFlagLuaAppMediaGalleryGamepadSupport then
        Responsive.usePreferredInput() == Responsive.Input.Directional
    else
        Responsive.useLastInput() == Responsive.Input.Directional
    local u21 = ReactFocusNavigation.useFocusGuiObject()
    local u25 = React.useRef(false)
    local v1 = {u10, a1, u21}

    React.useEffect(
        function()
            -- Line: 20
            -- upvalues: u10 (val), a2 (val), CollectionService (upval), a1 (val), u25 (val), u21 (val)
            if not u10 then
                return
            end

            local current = a2.current

            if not current then
                return
            end

            for i, j in CollectionService:GetTagged(a1) do
                if not u25.current and j:IsDescendantOf(current) then
                    u25.current = true
                    u21(j)

                    return
                end
            end

            local u26 = (CollectionService:GetInstanceAddedSignal(a1)):Connect(function(a1)
                -- Line: 38
                -- upvalues: u25 (upval), current (val), u21 (upval)
                if not u25.current and current and a1:IsDescendantOf(current) then
                    u25.current = true
                    u21(a1)
                end
            end)

            return function() -- Line: 45; upvalues: u26 (val)
                u26:Disconnect()
            end
        end,
        v1
    )
end