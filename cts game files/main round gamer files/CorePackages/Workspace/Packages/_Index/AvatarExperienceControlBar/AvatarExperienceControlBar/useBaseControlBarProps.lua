-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.useBaseControlBarProps
-- Decompile time: 4.93 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RoactGamepad = require(Parent.RoactGamepad)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local useTokens = Foundation.Hooks.useTokens
local debounce = AvatarExperienceCommon.Utils.debounce
local FFlagAXFixVRControlBarFlicker = require(Parent.AvatarExperienceFlags).FFlagAXFixVRControlBarFlicker

require(AvatarExperienceControlBar.ControlBarTypes)

local u29 = {
    [Enum.KeyCode.Up] = true,
    [Enum.KeyCode.Down] = true,
    [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Right] = true,
    [Enum.KeyCode.DPadDown] = true,
    [Enum.KeyCode.DPadUp] = true,
    [Enum.KeyCode.DPadLeft] = true,
    [Enum.KeyCode.DPadRight] = true,
    [Enum.KeyCode.Thumbstick1] = true,
}

return function(a1)
    -- Line: 39
    -- upvalues: useTokens (val), React (val), RoactGamepad (val), debounce (val), u29 (val)
    -- upvalues: FFlagAXFixVRControlBarFlicker (val)
    local v1
    local u2 = useTokens()
    local u6 = React.useRef(false)
    local u10 = React.useRef(nil)
    local u14 = React.useRef(nil)
    local u17 = RoactGamepad.useRefCache()
    local useCallback = React.useCallback
    local v2 = {a1.config}
    local u23 = useCallback(
        function() -- Line: 58; upvalues: a1 (val), u17 (val)
            local v1 = {}
            local v2 = {}

            if a1.config then
                local v3 = nil
                local v4 = nil

                for i, j in a1.config, v3, v4 do
                    if j.children then
                        v2[j.id] = j.children
                    end

                    j.ref = u17[j.id]
                    table.insert(v1, j)
                end
            end

            return v1, v2
        end,
        v2
    )
    v1, v2 = u23()
    local v3, u31 = React.useState(v1)
    local u35, u36 = React.useState(v2)
    local u40, u41 = React.useState("")
    local v4 = {u23}

    React.useEffect(
        function() -- Line: 85; upvalues: u23 (val), u31 (val), u36 (val)
            local v1, v2 = u23()
            u31(v1)
            u36(v2)
        end,
        v4
    )

    v4 = {u40, u35}
    React.useEffect(
        function() -- Line: 91; upvalues: a1 (val), u40 (val), u35 (val)
            if a1.onActiveMenuItemChanged then
                a1.onActiveMenuItemChanged(u40, u35[u40] ~= nil)
            end
        end,
        v4
    )

    v4 = {u40, u35}
    local v5 = React.useMemo(
        function() -- Line: 97; upvalues: u35 (val), u40 (val)
            return u35[u40]
        end,
        v4
    )
    local v6 = {u40}
    local v7 = React.useMemo(
        function() -- Line: 101; upvalues: u17 (val), u40 (val), u10 (val), u14 (val), u2 (val)
            local v1 = u17[u40]

            if v1 and v1.current and u10.current and u14.current then
                local AbsolutePosition = v1.current.AbsolutePosition
                local AbsolutePosition_2 = u10.current.AbsolutePosition
                local AbsoluteSize = u14.current.AbsoluteSize
                local v2 = AbsolutePosition - AbsolutePosition_2
                    + Vector2.new(AbsoluteSize.X + u2.Size.Size_50, 0)

                return UDim2.new(0, v2.X, 0, v2.Y)
            end

            return nil
        end,
        v6
    )
    local u75 = React.useCallback(
        debounce(
            function() -- Line: 118; upvalues: u6 (val)
                u6.current = false
            end,
            0.1
        ),
        {}
    )
    local v8 = {u40}
    local v9 = {u40}

    return {
        activeMenuItemId = u40,
        menus = v3,
        submenus = u35,
        submenuItems = v5,
        submenuPosition = v7,
        onMenuItemActivated = React.useCallback(
            function(a1) -- Line: 124; upvalues: u41 (val), u40 (val), u6 (val), u75 (val); types: a1: string
                u41(if a1 ~= u40 then a1 else "")

                u6.current = true
                u75()
            end,
            v8
        ),
        onSubmenuItemActivated = React.useCallback(
            function(a1) -- Line: 130; upvalues: u41 (val), u6 (val), u75 (val); types: a1: string
                u41("")

                u6.current = true
                u75()
            end,
            {}
        ),
        onInputEnded = React.useCallback(
            function(a1)
                -- Line: 140
                -- upvalues: u40 (val), u6 (val), u29 (upval), u41 (val), FFlagAXFixVRControlBarFlicker (upval)
                -- types: a1: userdata
                if u40 ~= "" and not u6.current and not u29[a1.KeyCode] then
                    u41("")
                end

                if not FFlagAXFixVRControlBarFlicker then
                    u6.current = false
                end
            end,
            v9
        ),
        containerRef = u10,
        iconMenuRef = u14,
        menuItemsRefCache = u17,
        LayoutOrder = a1.LayoutOrder,
    }
end