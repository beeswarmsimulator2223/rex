-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay.Overlay
-- Decompile time: 12.98 ms

local UserInputService = game:GetService("UserInputService")
local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local canToggleForProbe = require(script.Parent.canToggleForProbe)
local format = require(script.Parent.format)
local isToggleChord = require(script.Parent.isToggleChord)

return function(a1)
    -- Line: 19
    -- upvalues: React (val), UserInputService (val), isToggleChord (val), canToggleForProbe (val), format (val)
    local u4, u5 = React.useState(false)
    local v1, u10 = React.useState("Waiting for first probe round…")
    local u13 = a1.failClosedOnProbeCheck == true
    local authorizeToggle = a1.authorizeToggle
    local authorizationVersion = a1.authorizationVersion
    local u19 = a1.deferServiceUntilToggle == true
    local u23 = React.useRef(nil)
    local u28 = React.useRef(os.clock())
    local u33 = React.useCallback(
        function() -- Line: 33; upvalues: u23 (val)
            if u23.current then
                return u23.current
            end

            local success, err = pcall(function() -- Line: 38
                return game:GetService("PopLatencyService")
            end)

            if not success or not err then
                warn("[PopLatencyOverlay] PopLatencyService not available in this build")
            else
                u23.current = err
            end

            return u23.current
        end,
        {}
    )
    local v2 = {u33, u19}

    React.useEffect(
        function() -- Line: 54; upvalues: u19 (val), u33 (val)
            if not u19 then
                u33()
            end
        end,
        v2
    )

    v2 = {u33, authorizeToggle, u13}
    React.useEffect(
        function()
            -- Line: 60
            -- upvalues: UserInputService (upval), isToggleChord (upval), u23 (val), u33 (val)
            -- upvalues: canToggleForProbe (upval), u13 (val), u5 (val), authorizeToggle (val)
            local u5_2 = UserInputService.InputBegan:Connect(function(a1)
                -- Line: 61
                -- upvalues: isToggleChord (upval), u23 (upval), u33 (upval), canToggleForProbe (upval), u13 (upval)
                -- upvalues: u5 (upval), authorizeToggle (upval)
                if not isToggleChord(a1) then
                    return
                end

                local current = u23.current or u33()

                if not canToggleForProbe(current, u13) then
                    return
                end

                local function toggle()
                    -- Line: 72
                    -- upvalues: canToggleForProbe (upval), u23 (upval), u13 (upval), u5 (upval)
                    if canToggleForProbe(u23.current, u13) then
                        u5(function(a1) -- Line: 74
                            return not a1
                        end)
                    end
                end

                if authorizeToggle then
                    task.spawn(function()
                        -- Line: 81
                        -- upvalues: authorizeToggle (upval), canToggleForProbe (upval), u23 (upval), u13 (upval)
                        -- upvalues: u5 (upval)
                        if authorizeToggle() and canToggleForProbe(u23.current, u13) then
                            u5(function(a1) -- Line: 74
                                return not a1
                            end)
                        end
                    end)
                    return
                end

                if canToggleForProbe(u23.current, u13) then
                    u5(function(a1) -- Line: 74
                        return not a1
                    end)
                end
            end)
            return function() -- Line: 90; upvalues: u5_2 (val)
                u5_2:Disconnect()
            end
        end,
        v2
    )

    v2 = {authorizationVersion}
    React.useEffect(
        function() -- Line: 95; upvalues: u5 (val)
            u5(false)
        end,
        v2
    )

    v2 = {u4}
    React.useEffect(
        function() -- Line: 105; upvalues: u4 (val), u23 (val), u10 (val), format (upval), u28 (val)
            if not u4 then
                return
            end

            local current = u23.current

            if not current then
                u10(format.colorTag(format.COLOR_RED, format.escapeRich("PopLatencyService not available in this build.")))
                return
            end

            local u14 = true
            task.spawn(function()
                -- Line: 117
                -- upvalues: u14 (ref), current (val), u10 (upval), format (upval), u28 (upval)
                local err, intervalMs, roundCount, success

                while u14 do
                    success, err = pcall(function() -- Line: 119; upvalues: current (upval)
                        return current:GetSnapshot()
                    end)

                    if u14 then
                        if not success then
                            if not success then
                                u10(format.colorTag(format.COLOR_RED, format.escapeRich("error: " .. tostring(err))))
                            end
                        elseif err then
                            intervalMs = err[1] and err[1].intervalMs or 0
                            roundCount = err[1] and err[1].roundCount or 0

                            u10(format.renderSnapshot(err, roundCount, os.clock() - u28.current, intervalMs))
                        elseif not success then
                            u10(format.colorTag(format.COLOR_RED, format.escapeRich("error: " .. tostring(err))))
                        end
                    end

                    task.wait(format.POLL_INTERVAL_SECONDS)
                end
            end)

            return function() -- Line: 138; upvalues: u14 (ref)
                u14 = false
            end
        end,
        v2
    )

    if not u4 then
        return nil
    end

    local createElement = React.createElement
    v2 = {
        Name = "Container",
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 960, 0, 660),
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = format.COLOR_BG,
    }
    local v3 = {
        Padding = React.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 6)}
        ),
        Stroke = React.createElement(
            "UIStroke",
            {Thickness = 1, Color = format.COLOR_BORDER}
        ),
        Panel = React.createElement(
            "TextLabel",
            {
                Name = "Panel",
                BackgroundTransparency = 1,
                RichText = true,
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.new(0, 8, 0, 6),
                Size = UDim2.new(0, 944, 0, 648),
                AutomaticSize = Enum.AutomaticSize.XY,
                Font = Enum.Font.Code,
                TextSize = format.TEXT_SIZE,
                TextColor3 = format.COLOR_HEADER,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Text = v1,
            }
        ),
    }
    local createElement_5 = React.createElement
    local v4 = {
        Name = "Close",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -2, 0, 4),
        Size = UDim2.new(0, 22, 0, 22),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 18,
        TextColor3 = format.COLOR_CLOSE,
        Text = "×",
        AutoButtonColor = false,
    }

    v4[React.Event.Activated] = function() -- Line: 198; upvalues: u5 (val)
        u5(false)
    end

    v3.Close = createElement_5("TextButton", v4)

    return createElement("Frame", v2, v3)
end