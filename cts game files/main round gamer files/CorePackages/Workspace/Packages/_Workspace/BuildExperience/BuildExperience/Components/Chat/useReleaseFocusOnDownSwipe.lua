-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useReleaseFocusOnDownSwipe
-- Decompile time: 9.65 ms

local UserInputService = game:GetService("UserInputService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.useChatSessionCore)

local function getInputPosition(a1) -- Line: 15; types: a1: userdata
    return Vector2.new(a1.Position.X, a1.Position.Y)
end

local function isPositionHorizontallyInsideGuiObject(a1, a2) -- Line: 19; types: a1: userdata, a2: userdata
    local v1 = a1.X - a2.AbsolutePosition.X
    local v2 = false

    if v1 >= 0 then
        v2 = v1 <= a2.AbsoluteSize.X
    end

    return v2
end

local function isDownSwipe(a1) -- Line: 24; types: a1: userdata
    local v1 = false

    if 24 <= a1.Y then
        local Y = a1.Y
        v1 = math.abs(a1.X) < Y
    end

    return v1
end

local function didDownSwipeCrossGuiObject(a1, a2, a3) -- Line: 28; types: a1: userdata, a2: userdata, a3: userdata
    local v1 = a2 - a1
    local v2 = false

    if 24 <= v1.Y then
        local Y = v1.Y
        v2 = math.abs(v1.X) < Y
    end

    if not v2 then
        return false
    end

    local X_2 = a3.AbsolutePosition.X
    local v3 = X_2 + a3.AbsoluteSize.X
    local v4 = math.min(a1.X, a2.X)
    local v5 = math.max(a1.X, a2.X)
    local Y_2 = a3.AbsolutePosition.Y
    local v6 = Y_2 + a3.AbsoluteSize.Y
    local v7 = false

    if X_2 <= v5 then
        v7 = false

        if v4 <= v3 then
            v7 = false

            if a1.Y <= v6 then
                v7 = Y_2 <= a2.Y
            end
        end
    end

    return v7
end

return function(a1, a2) -- Line: 51; upvalues: React (val), didDownSwipeCrossGuiObject (val), UserInputService (val)
    local u5 = React.useRef(nil)
    local u9 = React.useRef(nil)
    local u13 = React.useRef(nil)
    local u18 = React.useCallback(
        function() -- Line: 56; upvalues: u13 (val), u5 (val), u9 (val)
            if u13.current then
                u13.current:Disconnect()

                u13.current = nil
            end

            u5.current = nil
            u9.current = nil
        end,
        {}
    )
    local v1 = {a2}
    local u24 = React.useCallback(
        function() -- Line: 65; upvalues: a2 (val)
            local current = if not a2 then nil else a2.current

            if current then
                current.releaseFocus()
            end
        end,
        v1
    )
    local v2 = {a1, a2, u18, u24}

    React.useEffect(
        function()
            -- Line: 72
            -- upvalues: u9 (val), u5 (val), a1 (val), didDownSwipeCrossGuiObject (upval), u18 (val), u24 (val)
            -- upvalues: UserInputService (upval), a2 (val), u13 (val)
            local function maybeReleaseFocus(a1_2)
                -- Line: 73
                -- upvalues: u9 (upval), u5 (upval), a1 (upval), didDownSwipeCrossGuiObject (upval), u18 (upval)
                -- upvalues: u24 (upval)
                -- types: a1_2: userdata
                local current = u9.current

                if u5.current == a1_2 and current ~= nil then
                    local current_2 = a1.current
                    local v1 = Vector2.new(a1_2.Position.X, a1_2.Position.Y)

                    if current_2 ~= nil and didDownSwipeCrossGuiObject(current, v1, current_2) then
                        u18()
                        u24()

                        return true
                    end

                    return false
                end

                return false
            end

            local function handleInputChanged(a1_2)
                -- Line: 91
                -- upvalues: u9 (upval), u5 (upval), a1 (upval), didDownSwipeCrossGuiObject (upval), u18 (upval)
                -- upvalues: u24 (upval)
                -- types: a1_2: userdata
                local v1
                local current = u9.current

                if u5.current ~= a1_2 then
                    v1 = false
                elseif current ~= nil then
                    local current_2 = a1.current
                    local v2 = Vector2.new(a1_2.Position.X, a1_2.Position.Y)

                    if current_2 == nil or not didDownSwipeCrossGuiObject(current, v2, current_2) then
                        v1 = false
                    else
                        u18()
                        u24()

                        v1 = true
                    end
                else
                    v1 = false
                end

                if v1 then
                    return
                end

                if a1_2.UserInputState == Enum.UserInputState.End
                    or a1_2.UserInputState == Enum.UserInputState.Cancel then
                    u18()
                end
            end

            local u7 = UserInputService.TouchStarted:Connect(function(a1_2)
                -- Line: 102
                -- upvalues: u18 (upval), a1 (upval), a2 (upval), u5 (upval), u9 (upval), u13 (upval)
                -- upvalues: didDownSwipeCrossGuiObject (upval), u24 (upval)
                -- types: a1_2: userdata
                u18()

                local current = a1.current
                local current_2 = if not a2 then nil else a2.current

                if current ~= nil and current_2 ~= nil then
                    local v1 = Vector2.new(a1_2.Position.X, a1_2.Position.Y)
                    local v2 = v1.X - current.AbsolutePosition.X
                    local v3 = false

                    if v2 >= 0 then
                        v3 = v2 <= current.AbsoluteSize.X
                    end

                    if v3 then
                        local Y = v1.Y

                        if not (current.AbsolutePosition.Y + current.AbsoluteSize.Y < Y) then
                            u5.current = a1_2
                            u9.current = v1
                            u13.current = a1_2.Changed:Connect(function()
                                -- Line: 121
                                -- upvalues: a1_2 (val), u9 (upval), u5 (upval), a1 (upval)
                                -- upvalues: didDownSwipeCrossGuiObject (upval), u18 (upval), u24 (upval)
                                local v1
                                local v2 = a1_2
                                local current = u9.current

                                if u5.current ~= v2 then
                                    v1 = false
                                elseif current ~= nil then
                                    local current_2 = a1.current
                                    local v3 = Vector2.new(v2.Position.X, v2.Position.Y)

                                    if current_2 == nil
                                        or not didDownSwipeCrossGuiObject(current, v3, current_2) then
                                        v1 = false
                                    else
                                        u18()
                                        u24()

                                        v1 = true
                                    end
                                else
                                    v1 = false
                                end

                                if v1 then
                                    return
                                end

                                if v2.UserInputState == Enum.UserInputState.End
                                    or v2.UserInputState == Enum.UserInputState.Cancel then
                                    u18()
                                end
                            end)
                        end
                    end
                end
            end)
            local u13_2 = UserInputService.TouchEnded:Connect(function(a1_2)
                -- Line: 126
                -- upvalues: u5 (upval), u9 (upval), a1 (upval), didDownSwipeCrossGuiObject (upval), u18 (upval)
                -- upvalues: u24 (upval)
                -- types: a1_2: userdata
                if u5.current == a1_2 then
                    local v1
                    local current = u9.current

                    if u5.current ~= a1_2 then
                        v1 = false
                    elseif current ~= nil then
                        local current_2 = a1.current
                        local v2 = Vector2.new(a1_2.Position.X, a1_2.Position.Y)

                        if current_2 == nil or not didDownSwipeCrossGuiObject(current, v2, current_2) then
                            v1 = false
                        else
                            u18()
                            u24()

                            v1 = true
                        end
                    else
                        v1 = false
                    end

                    if not v1 then
                        u18()
                    end
                end
            end)

            return function() -- Line: 134; upvalues: u7 (val), u13_2 (val), u18 (upval)
                u7:Disconnect()
                u13_2:Disconnect()
                u18()
            end
        end,
        v2
    )
end