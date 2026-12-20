-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Hooks.useTooltipDismissal
-- Decompile time: 3.65 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local Packages = CorePackages.Packages
local React = require(Packages.React)
local LuauPolyfill = require(Packages.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout

local function isClickOrTap(a1) -- Line: 12; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = a1.UserInputType == Enum.UserInputType.Touch
    end

    return v1
end

return function(a1)
    -- Line: 17
    -- upvalues: React (val), clearTimeout (val), setTimeout (val), UserInputService (val)
    -- types: a1: number
    local v1, u5 = React.useState("")
    local v2, u10 = React.useState("")
    local v3, u15 = React.useState(false)
    local u19 = React.useRef(nil)
    local u23 = React.useRef(nil)
    local v4 = {u23, u19}
    local u30 = React.useCallback(
        function() -- Line: 23; upvalues: u23 (val), clearTimeout (upval), u19 (val)
            if u23.current then
                clearTimeout(u23.current)
            end

            if u19.current then
                u19.current:Disconnect()

                u19.current = nil
            end
        end,
        v4
    )
    local v5 = {u23, u19}
    local u37 = React.useCallback(
        function()
            -- Line: 32
            -- upvalues: u30 (val), u15 (val), u23 (val), setTimeout (upval), a1 (val), u19 (val)
            -- upvalues: UserInputService (upval)
            u30()
            u15(true)

            u23.current = setTimeout(
                function() -- Line: 39; upvalues: u30 (upval), u15 (upval)
                    u30()
                    u15(false)
                end,
                a1
            )
            u19.current = UserInputService.InputBegan:Connect(function(a1, a2)
                -- Line: 44
                -- upvalues: u30 (upval), u15 (upval)
                -- types: a1: userdata
                local v1 = true

                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = a1.UserInputType == Enum.UserInputType.Touch
                end

                if not v1 then
                    return
                end

                u30()
                u15(false)
            end)
        end,
        v5
    )

    React.useEffect(
        function() -- Line: 54; upvalues: u30 (val)
            return u30
        end,
        {}
    )

    return v1, v2, v3,
        (React.useCallback(
            function(a1, a2) -- Line: 58; upvalues: u5 (val), u10 (val), u37 (val); types: a1: string, a2: string
                u5(a1)
                u10(a2)
                u37()
            end,
            {}
        ))
end