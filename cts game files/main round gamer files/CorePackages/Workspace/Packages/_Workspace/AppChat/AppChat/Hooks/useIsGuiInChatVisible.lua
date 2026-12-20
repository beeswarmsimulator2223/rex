-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsGuiInChatVisible
-- Decompile time: 15.68 ms

local CoreGui = game:GetService("CoreGui")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useChatIsVisible = require(script.Parent.useChatIsVisible)
local setTimeout = (require(Parent.LuauPolyfill)).setTimeout
local getGuiObjectBackgroundTransparency = require(AppChat.Utils.getGuiObjectBackgroundTransparency)
local FFlagAppChatGuiVisibleUsesStyledTransparency = require(AppChat.Flags.FFlagAppChatGuiVisibleUsesStyledTransparency)
local u39 = game:DefineFastInt("AppChat.GuiVisibleBatchUpdateIntervalMs", 1000)

local function getGuiObjectIsObscuredAtPosition(a1, a2, a3)
    -- Line: 26
    -- upvalues: CoreGui (val), FFlagAppChatGuiVisibleUsesStyledTransparency (val)
    -- upvalues: getGuiObjectBackgroundTransparency (val)
    -- types: a1: userdata, a2: number, a3: number
    local BackgroundTransparency
    local v1 = CoreGui:GetGuiObjectsAtPosition(a2, a3)
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in v1, v2, v3 do
        if j:IsA("GuiObject") then
            BackgroundTransparency = if not FFlagAppChatGuiVisibleUsesStyledTransparency then
                j.BackgroundTransparency
            else
                getGuiObjectBackgroundTransparency(j)

            if j == v4 then
                return false
            end

            if j.Visible ~= false
                and not (BackgroundTransparency > 0.95)
                and not j:IsDescendantOf(v4) then
                return true
            end
        end
    end

    return false
end

local function getGuiObjectIsObscured(a1)
    -- Line: 48
    -- upvalues: getGuiObjectIsObscuredAtPosition (val)
    -- types: a1: userdata
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = AbsolutePosition + AbsoluteSize * 0.5
    local v2 = AbsolutePosition + AbsoluteSize
    local v3 = AbsolutePosition + Vector2.new(AbsoluteSize.X, 0)
    local v4 = AbsolutePosition + Vector2.new(0, AbsoluteSize.Y)
    local v5 = 1
    local UICorner = a1:FindFirstChildOfClass("UICorner")

    if UICorner and UICorner:IsA("UICorner") then
        local Offset = UICorner.CornerRadius.Offset

        if Offset > 0 then
            v5 = math.ceil(Offset * 0.3) + 1
        end
    end

    local v6 = getGuiObjectIsObscuredAtPosition(a1, v1.X, v1.Y)
    local v7 = getGuiObjectIsObscuredAtPosition(a1, AbsolutePosition.X + v5, AbsolutePosition.Y + v5)
    local v8 = getGuiObjectIsObscuredAtPosition(a1, v4.X + v5, v4.Y - v5)
    local v9 = getGuiObjectIsObscuredAtPosition(a1, v3.X - v5, v3.Y + v5)
    local v10 = getGuiObjectIsObscuredAtPosition(a1, v2.X - v5, v2.Y - v5)

    return v6 or v7 or v8 or v9 or v10
end

return function(a1, a2)
    -- Line: 88
    -- upvalues: useChatIsVisible (val), React (val), getGuiObjectIsObscured (val), setTimeout (val), u39 (val)
    -- upvalues: Cryo (val)
    -- types: a1: table, a2: table
    local u3 = useChatIsVisible()
    local v1, u8 = React.useState(false)
    local u12 = React.useRef(nil)
    local v2 = {u3}

    React.useEffect(
        function()
            -- Line: 98
            -- upvalues: a1 (val), getGuiObjectIsObscured (upval), u8 (val), u12 (val), setTimeout (upval), u39 (upval)
            -- upvalues: u3 (val)
            local function updateIsGuiVisible()
                -- Line: 99
                -- upvalues: a1 (upval), getGuiObjectIsObscured (upval), u8 (upval)
                if a1.current and a1.current:IsA("GuiObject") then
                    local IsNotOccluded = a1.current.IsNotOccluded
                    local v1 = getGuiObjectIsObscured(a1.current)

                    u8(IsNotOccluded and not v1)

                    return
                end

                u8(false)
            end

            local function onDescendantEvent(a1_2)
                -- Line: 118
                -- upvalues: u12 (upval), setTimeout (upval), a1 (upval), getGuiObjectIsObscured (upval), u8 (upval)
                -- upvalues: u39 (upval)
                if not a1_2:IsA("GuiObject") or u12.current then
                    return
                end

                u12.current = setTimeout(
                    function()
                        -- Line: 113
                        -- upvalues: u12 (upval), a1 (upval), getGuiObjectIsObscured (upval), u8 (upval)
                        u12.current = nil

                        if a1.current and a1.current:IsA("GuiObject") then
                            local IsNotOccluded = a1.current.IsNotOccluded
                            local v1 = getGuiObjectIsObscured(a1.current)

                            u8(IsNotOccluded and not v1)

                            return
                        end

                        u8(false)
                    end,
                    u39
                )
            end

            if not u12.current then
                u12.current = setTimeout(
                    function()
                        -- Line: 113
                        -- upvalues: u12 (upval), a1 (upval), getGuiObjectIsObscured (upval), u8 (upval)
                        u12.current = nil

                        if a1.current and a1.current:IsA("GuiObject") then
                            local IsNotOccluded = a1.current.IsNotOccluded
                            local v1 = getGuiObjectIsObscured(a1.current)

                            u8(IsNotOccluded and not v1)

                            return
                        end

                        u8(false)
                    end,
                    u39
                )
            end

            local u10 = {}

            if a1.current and a1.current:IsA("GuiObject") and u3 then
                table.insert(
                    u10,
                    ((a1.current:GetPropertyChangedSignal("IsNotOccluded")):Connect(function()
                        -- Line: 109
                        -- upvalues: u12 (upval), setTimeout (upval), a1 (upval), getGuiObjectIsObscured (upval)
                        -- upvalues: u8 (upval), u39 (upval)
                        if u12.current then
                            return
                        end

                        u12.current = setTimeout(
                            function()
                                -- Line: 113
                                -- upvalues: u12 (upval), a1 (upval), getGuiObjectIsObscured (upval), u8 (upval)
                                u12.current = nil

                                if a1.current and a1.current:IsA("GuiObject") then
                                    local IsNotOccluded = a1.current.IsNotOccluded
                                    local v1 = getGuiObjectIsObscured(a1.current)

                                    u8(IsNotOccluded and not v1)

                                    return
                                end

                                u8(false)
                            end,
                            u39
                        )
                    end))
                )

                local v1 = a1.current:FindFirstAncestorWhichIsA("LayerCollector")

                if v1 then
                    table.insert(u10, (v1.DescendantAdded:Connect(onDescendantEvent)))
                    table.insert(u10, (v1.DescendantRemoving:Connect(onDescendantEvent)))
                end
            end

            return function() -- Line: 139; upvalues: u10 (val)
                for i, j in u10 do
                    j:Disconnect()
                end
            end
        end,
        Cryo.List.join(a2, v2)
    )

    return u3 and v1
end