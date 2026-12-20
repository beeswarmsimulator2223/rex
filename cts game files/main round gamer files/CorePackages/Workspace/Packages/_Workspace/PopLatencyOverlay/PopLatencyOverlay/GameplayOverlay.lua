-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay.GameplayOverlay
-- Decompile time: 49.77 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")
local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local format = require(script.Parent.format)
local gameplay = require(script.Parent.gameplay)
local isToggleChord = require(script.Parent.isToggleChord)
local u41 = {"RRakRecvToAppPop", "RAppPopToDeserialize", "RDeserializeToPBQ", "RQToS", "RBscQ"}
local u47 = {"LQToS", "LBcsQ", "LRakRecvToAppPop", "LAppPopToSerialize", "LDeserializeToProcess"}

local function stageValue(a1, a2) -- Line: 31; types: a1: userdata, a2: string
    local u5 = a1:FindFirstChild(a2)

    if not u5 then
        return nil
    end

    local success, err = pcall(function() -- Line: 36; upvalues: u5 (val)
        return u5:GetValue()
    end)

    if success and typeof(err) == "number" then
        return err
    end

    return nil
end

local function sumStages(a1, a2, a3) -- Line: 42; types: a1: userdata, a2: table, a3: number
    local err, success, v1
    local v2 = 0
    local v3 = nil
    local v4 = nil
    local v5, v6 = a1, a3

    for i, j in a2, v3, v4 do
        local u19 = v5:FindFirstChild(j)

        if u19 then
            success, err = pcall(function() -- Line: 36; upvalues: u19 (val)
                return u19:GetValue()
            end)
            v1 = if not success then nil else if typeof(err) ~= "number" then nil else err
        else
            v1 = nil
        end

        if v1 and v1 >= 0 and v1 <= v6 then
            v2 = v2 + v1
        end
    end

    return v2
end

local function readSplit(a1) -- Line: 53; upvalues: sumStages (val), u41 (val), u47 (val)
    local success, err = pcall(function() -- Line: 54; upvalues: a1 (val)
        return a1.Network.ServerStatsItem.DataPingDetails
    end)

    if success and err then
        local v1
        local MeasuredTotal = err:FindFirstChild("MeasuredTotal")

        if MeasuredTotal then
            local success_2, err_2 = pcall(function() -- Line: 36; upvalues: MeasuredTotal (val)
                return MeasuredTotal:GetValue()
            end)
            v1 = if not success_2 then nil else if typeof(err_2) ~= "number" then nil else err_2
        else
            v1 = nil
        end

        if v1 and not (v1 <= 0) then
            local v2 = v1
            local v3 = sumStages(err, u41, v1)
            local v4 = sumStages(err, u47, v1)
            local RakPing = err:FindFirstChild("RakPing")

            if not RakPing then
                return v2, v3, v4, nil
            end

            local success_3, err_3 = pcall(function() -- Line: 36; upvalues: RakPing (val)
                return RakPing:GetValue()
            end)

            if success_3 and typeof(err_3) == "number" then
                return v2, v3, v4, err_3
            end

            return v2, v3, v4, nil
        end

        return nil, nil, nil, nil
    end

    return nil, nil, nil, nil
end

local function readPings(a1) -- Line: 70; upvalues: readSplit (val), Players (val), gameplay (val)
    local v1, v2, v3, v4
    local success, err = pcall(function() -- Line: 71; upvalues: a1 (val)
        return a1.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    local v5, v6, v7, v8 = readSplit(a1)
    local success_2, err_2 = pcall(function() -- Line: 76; upvalues: Players (upval)
        return Players.LocalPlayer:GetNetworkPing()
    end)
    local ServerStatsItem = a1.Network:FindFirstChild("ServerStatsItem")
    local Stats = if not ServerStatsItem then nil else ServerStatsItem:FindFirstChild("Stats")

    if not Stats then
        v1 = nil
    else
        local isLimitedByCongestionControl = Stats:FindFirstChild("isLimitedByCongestionControl")

        if isLimitedByCongestionControl then
            local success_3, err_3 = pcall(function() -- Line: 36; upvalues: isLimitedByCongestionControl (val)
                return isLimitedByCongestionControl:GetValue()
            end)
            v1 = if not success_3 then nil else if typeof(err_3) ~= "number" then nil else err_3
        else
            v1 = nil
        end
    end

    if not Stats then
        v2 = nil
    else
        local packetlossLastSecond = Stats:FindFirstChild("packetlossLastSecond")

        if packetlossLastSecond then
            local success_4, err_4 = pcall(function() -- Line: 36; upvalues: packetlossLastSecond (val)
                return packetlossLastSecond:GetValue()
            end)
            v2 = if not success_4 then nil else if typeof(err_4) ~= "number" then nil else err_4
        else
            v2 = nil
        end
    end

    if not Stats then
        v3 = nil
    else
        local messagesInResendQueue = Stats:FindFirstChild("messagesInResendQueue")

        if messagesInResendQueue then
            local success_5, err_5 = pcall(function() -- Line: 36; upvalues: messagesInResendQueue (val)
                return messagesInResendQueue:GetValue()
            end)
            v3 = if not success_5 then nil else if typeof(err_5) ~= "number" then nil else err_5
        else
            v3 = nil
        end
    end

    local v9 = gameplay.peerStatsPlausible(v2, v3)
    local v10 = {dataMs = if not success then nil else if typeof(err) ~= "number" then nil else err}
    v10.rakMs = if not success_2 then
        nil
    else
        if typeof(err_2) ~= "number" then nil else if not (err_2 >= 0) then nil else err_2 * 1000
    v10.lastMs = v5
    v10.serverMs = v6
    v10.clientMs = v7
    v10.splitRakMs = if not v9 then nil else v8
    v10.loss = if not v9 then nil else v2
    v10.resendMsgs = if not v9 then nil else v3

    if not Stats or not v9 then
        v4 = nil
    else
        local bytesInResendQueue = Stats:FindFirstChild("bytesInResendQueue")

        if bytesInResendQueue then
            local success_6, err_6 = pcall(function() -- Line: 36; upvalues: bytesInResendQueue (val)
                return bytesInResendQueue:GetValue()
            end)
            v4 = if not success_6 then nil else if typeof(err_6) ~= "number" then nil else err_6
        else
            v4 = nil
        end
    end

    v10.resendBytes = v4

    if not ServerStatsItem then
        v4 = nil
    else
        local u256 = ServerStatsItem:FindFirstChild("Send kBps")

        if u256 then
            local success_7, err_7 = pcall(function() -- Line: 36; upvalues: u256 (val)
                return u256:GetValue()
            end)
            v4 = if not success_7 then nil else if typeof(err_7) ~= "number" then nil else err_7
        else
            v4 = nil
        end
    end

    v10.sendKbps = v4

    if not ServerStatsItem then
        v4 = nil
    else
        local u276 = ServerStatsItem:FindFirstChild("Receive kBps")

        if u276 then
            local success_8, err_8 = pcall(function() -- Line: 36; upvalues: u276 (val)
                return u276:GetValue()
            end)
            v4 = if not success_8 then nil else if typeof(err_8) ~= "number" then nil else err_8
        else
            v4 = nil
        end
    end

    v10.receiveKbps = v4
    v10.congested = if not v1 then nil else if not v9 then nil else v1 ~= 0
    v10.peerStatsInvalid = not v9

    return v10
end

local function readAuthorityMode() -- Line: 104
    local success, err = pcall(function() -- Line: 105
        return workspace.AuthorityMode
    end)

    if success and typeof(err) == "EnumItem" then
        return err.Name
    end

    return nil
end

return function(a1)
    -- Line: 111
    -- upvalues: UserInputService (val), Stats (val), RunService (val), React (val), isToggleChord (val)
    -- upvalues: readPings (val), gameplay (val), format (val)
    local experienceService = a1.experienceService
    local authorizeToggle = a1.authorizeToggle
    local authorizationVersion = a1.authorizationVersion
    local userInputService = a1.userInputService

    if not userInputService then
        userInputService = UserInputService
    end

    local stats = a1.stats

    if not stats then
        stats = Stats
    end

    local runService = a1.runService

    if not runService then
        runService = RunService
    end

    local u15, u16 = React.useState(false)
    local v1, u21 = React.useState("")
    local v2 = {authorizeToggle, userInputService}

    React.useEffect(
        function()
            -- Line: 123
            -- upvalues: userInputService (val), isToggleChord (upval), u16 (val), authorizeToggle (val)
            local u5 = userInputService.InputBegan:Connect(function(a1)
                -- Line: 124
                -- upvalues: isToggleChord (upval), userInputService (upval), u16 (upval), authorizeToggle (upval)
                if isToggleChord(a1, userInputService) and userInputService:GetFocusedTextBox() == nil then
                    local function toggle() -- Line: 129; upvalues: u16 (upval)
                        u16(function(a1) -- Line: 130
                            return not a1
                        end)
                    end

                    if authorizeToggle then
                        task.spawn(function() -- Line: 135; upvalues: authorizeToggle (upval), u16 (upval)
                            if authorizeToggle() then
                                u16(function(a1) -- Line: 130
                                    return not a1
                                end)
                            end
                        end)
                        return
                    end

                    u16(function(a1) -- Line: 130
                        return not a1
                    end)
                end
            end)
            return function() -- Line: 144; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v2
    )

    v2 = {authorizationVersion}
    React.useEffect(
        function() -- Line: 149; upvalues: u16 (val)
            u16(false)
        end,
        v2
    )

    v2 = {u15}
    React.useEffect(
        function()
            -- Line: 153
            -- upvalues: u15 (val), runService (val), readPings (upval), stats (val), experienceService (val)
            -- upvalues: gameplay (upval), format (upval), u21 (val)
            if not u15 then
                return
            end

            local u1 = true
            local u2 = 0
            local u3 = 0
            local u9 = runService.Heartbeat:Connect(function(a1) -- Line: 161; upvalues: u2 (ref), u3 (ref)
                u2 = u2 + 1
                u3 = math.max(u3, a1)
            end)
            local u10 = {}
            local u11 = {}
            local u14 = os.clock() - 1

            task.spawn(function()
                -- Line: 169
                -- upvalues: readPings (upval), stats (upval), experienceService (upval), gameplay (upval), u10 (val)
                -- upvalues: u11 (val), format (upval), u14 (ref), u1 (ref), u2 (ref), u3 (ref), u21 (upval)
                local err, success

                local function poll()
                    -- Line: 170
                    -- upvalues: readPings (upval), stats (upval), experienceService (upval), gameplay (upval)
                    -- upvalues: u10 (upval), u11 (upval), format (upval), u14 (upval), u1 (upval), u2 (upval)
                    -- upvalues: u3 (upval), u21 (upval)
                    local lastSampleEpochMs, popCode, v1
                    local v2 = os.clock()
                    local v3 = readPings(stats)
                    local success, err = pcall(function() -- Line: 173; upvalues: experienceService (upval)
                        return experienceService:GetConnectedServerInfo()
                    end)
                    local success_2, err_2 = pcall(function() -- Line: 176; upvalues: experienceService (upval)
                        return experienceService:GetConnectedServerProbeSnapshot()
                    end)
                    local v4 = if not success then nil else err

                    if v4 and v4.popCode then
                        pcall(function() -- Line: 183; upvalues: experienceService (upval)
                            experienceService:SetConnectedServerProbingActive(true)
                        end)
                    end

                    local v5 = if not success_2 then {} else if not err_2 then {} else err_2
                    local v6 = gameplay.currentRegion(v4)
                    local v7 = if not v6 then nil else gameplay.recentProbe(v5, v6, 5)
                    v3.probeLoss = if not v7 then nil else v7.loss
                    v3.probeSilentPops = if not v7 then nil else v7.silentPops
                    v3.probeDown = if not v7 then nil else v7.allSilent
                    local v8 = {}
                    local v9 = nil
                    local v10 = nil

                    for i, j in v5, v9, v10 do
                        popCode = j.popCode

                        if v6
                            and typeof(popCode) == "string"
                            and string.upper((string.sub(popCode, 1, 3))) == v6 then
                            table.insert(v8, popCode)

                            lastSampleEpochMs = j.lastSampleEpochMs
                            v1 = u10[popCode]

                            if typeof(lastSampleEpochMs) == "number"
                                and lastSampleEpochMs > 0
                                and lastSampleEpochMs ~= v1 then
                                if v1 and v1 < lastSampleEpochMs then
                                    table.insert(u11, lastSampleEpochMs - v1)

                                    if #u11 > 20 then
                                        table.remove(u11, 1)
                                    end
                                end

                                u10[popCode] = lastSampleEpochMs
                            end
                        end
                    end

                    v3.probeIntervalMs = format.historyMedian(u11)
                    v3.probeTargets = v8
                    local v11 = v2 - u14

                    if u1 and v11 >= 1 then
                        v3.fps = if not (u2 > 0) then nil else u2 / v11
                        v3.worstFrameMs = if not (u2 > 0) then nil else u3 * 1000
                        u2 = 0
                        u3 = 0
                        u14 = v2
                        v9 = u21
                        local render = gameplay.render
                        local success_4, err_3 = pcall(function() -- Line: 105
                            return workspace.AuthorityMode
                        end)

                        v9(render(v4, v5, v3, if not success_4 then nil else if typeof(err_3) ~= "EnumItem" then nil else err_3.Name))
                    end
                end

                local v1 = false

                while u1 do
                    success, err = pcall(poll)

                    if not success and not v1 then
                        v1 = true
                        warn("[GameplayPopOverlay] poll failed: " .. tostring(err))
                    end

                    task.wait(0.2)
                end
            end)

            return function() -- Line: 234; upvalues: u1 (ref), u9 (val), experienceService (upval)
                u1 = false
                u9:Disconnect()

                pcall(function() -- Line: 237; upvalues: experienceService (upval)
                    experienceService:SetConnectedServerProbingActive(false)
                end)
            end
        end,
        v2
    )

    if not u15 then
        return nil
    end

    return React.createElement(
        "Frame",
        {
            Name = "GameplayPopOverlay",
            BackgroundTransparency = 0.15,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -12, 0, 64),
            Size = UDim2.fromOffset(460, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = format.COLOR_BG,
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 6)}
            ),
            Stroke = React.createElement(
                "UIStroke",
                {Thickness = 1, Color = format.COLOR_BORDER}
            ),
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10),
                }
            ),
            Panel = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    RichText = true,
                    TextWrapped = true,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Font = Enum.Font.Code,
                    TextSize = format.TEXT_SIZE,
                    TextColor3 = format.COLOR_HEADER,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Text = v1,
                }
            ),
        }
    )
end