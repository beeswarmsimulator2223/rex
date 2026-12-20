-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppSplitView.AppSplitView.Components.PaneResizer
-- Decompile time: 6.43 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AppSplitView").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

local function VisualPaneResizer(a1) -- Line: 22; upvalues: useTokens (val), React (val); types: a1: table
    local v1 = useTokens()
    local v2 = a1.Name or "PaneResizer"
    local v3 = a1.lineTopInset or 0

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = false,
            Name = v2,
            Position = a1.position,
            Size = UDim2.new(0, a1.hitWidth, 1, 0),
            ZIndex = a1.ZIndex,
        },
        {
            Line = React.createElement(
                "Frame",
                {
                    Name = "Line",
                    BorderSizePixel = 0,
                    Active = false,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 0, v3),
                    Size = UDim2.new(0, 1, 1, -v3),
                    BackgroundColor3 = v1.Color.Stroke.Emphasis.Color3,
                    BackgroundTransparency = v1.Color.Stroke.Emphasis.Transparency,
                }
            ),
        }
    )
end

local function InteractivePaneResizer(a1)
    -- Line: 49
    -- upvalues: useTokens (val), React (val), UserInputService (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1 = a1.Name or "PaneResizer"
    local v2 = a1.lineTopInset or 0
    local v3, u11 = React.useBinding(false)
    local u15 = React.useRef(a1.onDrag)
    local u19 = React.useRef(a1.onDragStart)
    local u23 = React.useRef(a1.onDragEnd)
    u15.current = a1.onDrag
    u19.current = a1.onDragStart
    u23.current = a1.onDragEnd
    local u30 = React.useRef(false)
    local u34 = React.useRef(false)
    local u39 = React.useCallback(
        function() -- Line: 65; upvalues: u11 (val), u30 (val), u34 (val)
            u11(u30.current or u34.current)
        end,
        {}
    )

    return React.createElement(
        "TextButton",
        {
            Name = v1,
            Text = "",
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = true,
            Position = a1.position,
            Size = UDim2.new(0, a1.hitWidth, 1, 0),
            ZIndex = a1.ZIndex,
            [React.Event.InputBegan] = React.useCallback(
                function(a1, a2)
                    -- Line: 69
                    -- upvalues: u30 (val), u39 (val), u19 (val), UserInputService (upval), u15 (val), u23 (val)
                    -- types: a2: userdata
                    if a2.UserInputType ~= Enum.UserInputType.MouseButton1
                        and a2.UserInputType ~= Enum.UserInputType.Touch then
                        return
                    end

                    local Position = a2.Position
                    u30.current = true

                    u39()

                    if u19.current then
                        u19.current()
                    end

                    local u18 = nil
                    local u26 = UserInputService.InputChanged:Connect(function(a1)
                        -- Line: 87
                        -- upvalues: u15 (upval), Position (ref)
                        -- types: a1: userdata
                        if a1.UserInputType ~= Enum.UserInputType.MouseMovement
                            and a1.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end

                        if u15.current then
                            local v1 = a1.Position - Position
                            Position = a1.Position

                            u15.current(Vector2.new(v1.X, v1.Y))
                        end
                    end)
                    u18 = (a2.Changed:Connect(function(a1)
                        -- Line: 101
                        -- upvalues: a2 (val), u26 (ref), u18 (ref), u30 (upval), u39 (upval), u23 (upval)
                        -- types: a1: string
                        if a1 == "UserInputState"
                            and a2.UserInputState == Enum.UserInputState.End then
                            if u26 then
                                u26:Disconnect()
                            end

                            if u18 then
                                u18:Disconnect()
                            end

                            u30.current = false
                            u39()

                            if u23.current then
                                u23.current()
                            end
                        end
                    end))
                end,
                {u39}
            ),
            [React.Event.MouseEnter] = React.useCallback(
                function(a1, a2) -- Line: 118; upvalues: u34 (val), u39 (val); types: a2: userdata
                    u34.current = true
                    u39()
                end,
                {u39}
            ),
            [React.Event.MouseLeave] = React.useCallback(
                function(a1, a2) -- Line: 122; upvalues: u34 (val), u39 (val); types: a2: userdata
                    u34.current = false
                    u39()
                end,
                {u39}
            ),
        },
        {
            Line = React.createElement(
                "Frame",
                {
                    Name = "Line",
                    BorderSizePixel = 0,
                    Active = false,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 0, v2),
                    Size = UDim2.new(0, 1, 1, -v2),
                    BackgroundColor3 = v3:map(function(a1) -- Line: 127; upvalues: u2 (val)
                        if a1 then
                            return u2.Color.System.Emphasis.Color3
                        end

                        return u2.Color.Stroke.Emphasis.Color3
                    end),
                    BackgroundTransparency = v3:map(function(a1) -- Line: 130; upvalues: u2 (val)
                        if a1 then
                            return u2.Color.System.Emphasis.Transparency
                        end

                        return u2.Color.Stroke.Emphasis.Transparency
                    end),
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 161
    -- upvalues: React (val), VisualPaneResizer (val), InteractivePaneResizer (val)
    -- types: a1: table
    if a1.interactive == false then
        return React.createElement(VisualPaneResizer, a1)
    end

    return React.createElement(InteractivePaneResizer, a1)
end)