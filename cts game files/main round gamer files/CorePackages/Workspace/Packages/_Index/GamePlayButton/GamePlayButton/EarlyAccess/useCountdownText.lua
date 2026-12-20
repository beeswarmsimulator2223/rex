-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.EarlyAccess.useCountdownText
-- Decompile time: 4.92 ms

local Parent = (script:FindFirstAncestor("GamePlayButton")).Parent
local RunService = game:GetService("RunService")
local React = require(Parent.React)

local function formatRemaining(a1) -- Line: 13; types: a1: number
    local v1 = math.max(math.floor(a1), 0)
    local v2 = math.floor(v1 / 86400)
    local v3 = math.floor(v1 % 86400 / 3600)
    local v4 = math.floor(v1 % 3600 / 60)
    local v5 = {}

    if v2 > 0 then
        table.insert(v5, (string.format("%dd", v2)))
    end

    if v3 > 0 then
        table.insert(v5, (string.format("%dh", v3)))
    end

    if v4 > 0 then
        table.insert(v5, (string.format("%dm", v4)))
    end

    table.insert(v5, (string.format("%ds", v1 % 60)))

    return table.concat(v5, " ")
end

local function computeText(a1) -- Line: 34; upvalues: formatRemaining (val); types: a1: number?
    if a1 == nil then
        return ""
    end

    local v1 = a1 - DateTime.now().UnixTimestamp

    if v1 <= 0 then
        return ""
    end

    return formatRemaining(v1)
end

return function(a1) -- Line: 46; upvalues: React (val), computeText (val), RunService (val); types: a1: number?
    local v1, u5 = React.useState(function() -- Line: 47; upvalues: computeText (upval), a1 (val)
        return computeText(a1)
    end)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 51; upvalues: u5 (val), computeText (upval), a1 (val), RunService (upval)
            u5(computeText(a1))

            if a1 ~= nil and not (a1 - DateTime.now().UnixTimestamp <= 0) then
                local u12 = nil
                local u13 = 0
                u12 = RunService.Heartbeat:Connect(function()
                    -- Line: 60
                    -- upvalues: u13 (ref), u5 (upval), computeText (upval), a1 (upval), u12 (ref)
                    local v1 = os.clock()

                    if v1 - u13 < 1 then
                        return
                    end

                    u13 = v1
                    u5(computeText(a1))

                    if a1 - DateTime.now().UnixTimestamp <= 0 and u12 then
                        u12:Disconnect()

                        u12 = nil
                    end
                end)

                return function() -- Line: 73; upvalues: u12 (ref)
                    if u12 then
                        u12:Disconnect()

                        u12 = nil
                    end
                end
            end
        end,
        v2
    )

    return v1
end