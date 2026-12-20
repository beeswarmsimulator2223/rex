-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.useRevealProgress
-- Decompile time: 10.22 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local React = require(Parent.React)

local function fill(a1, a2) -- Line: 35; types: a1: table, a2: number
    local v1 = {}

    for i, j in a1 do
        v1[j] = a2
    end

    return v1
end

return function(a1) -- Line: 43; upvalues: RunService (val), React (val), TweenService (val); types: a1: table
    local u49, u66, v1, v2
    local runService = a1.runService

    if not runService then
        runService = RunService
    end

    local isShown = a1.isShown
    local u7 = a1.isInstant == true
    local u10 = a1.staggerSeconds or 0
    local u14 = table.concat(a1.ids, "\000")
    local u18 = React.useRef(nil)

    if u18.current == nil then
        v2 = if not isShown then 0 else if not u7 then 0 else 1
        v1 = {}

        for i, j in a1.ids do
            v1[j] = v2
        end

        u18.current = v1
    end

    v1, u49 = React.useBinding(u18.current)
    v2, u66 = React.useState(function() -- Line: 55; upvalues: isShown (val), a1 (val), u7 (val)
        local v1

        if not isShown then
            v1 = {}

            for k, n in a1.ids do
                v1[n] = 0
            end

            return v1
        end

        if not u7 then
            return {}
        end

        v1 = {}

        for i, j in a1.ids do
            v1[j] = 1
        end

        return v1
    end)
    local v3 = {u14, isShown, u7, u10, runService}

    React.useEffect(
        function()
            -- Line: 62
            -- upvalues: u14 (val), isShown (val), u18 (val), u7 (val), u10 (val), u49 (val), u66 (val)
            -- upvalues: runService (val), TweenService (upval)
            local v1, v2, v3
            local u85 = if u14 ~= "" then string.split(u14, "\000") else {}
            local u8 = if not isShown then 0 else 1
            local current = u18.current
            local v4 = {}
            local v5 = {}
            local u75 = {}
            local v6 = nil
            local v7 = nil

            for i, j in u85, v6, v7 do
                v1 = current[j] or 0

                if u7 then
                    v4[j] = u8
                    v5[j] = u8
                elseif v1 ~= u8 then
                    v4[j] = v1
                    v2 = {id = j, from = v1, delay = if not isShown then 0 else (i - 1) * u10}
                    v3 = if not isShown then 0.12 else 0.18
                    v2.duration = (math.abs(u8 - v1)) * v3

                    table.insert(u75, v2)
                else
                    v4[j] = u8
                    v5[j] = u8
                end
            end

            u18.current = v4
            u49(v4)
            u66(v5)

            if #u75 == 0 then
                return nil
            end

            local u38 = 0
            local u39 = nil
            u39 = runService.RenderStepped:Connect(function(a1)
                -- Line: 94
                -- upvalues: u38 (ref), u18 (upval), u75 (val), TweenService (upval), u8 (val), u49 (upval), u39 (ref)
                -- upvalues: u66 (upval), u85 (val)
                -- types: a1: number
                local Value, v1
                u38 = u38 + a1
                local v2 = table.clone(u18.current)
                local v3 = true
                local v4 = u75
                local v5 = nil
                local v6 = nil

                for i, j in v4, v5, v6 do
                    v1 = math.clamp((u38 - j.delay) / j.duration, 0, 1)

                    if v1 < 1 then
                        v3 = false
                    end

                    Value = TweenService:GetValue(v1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
                    v2[j.id] = j.from + (u8 - j.from) * Value
                end

                u18.current = v2
                u49(v2)

                if v3 then
                    u39:Disconnect()

                    v4 = u66
                    v5 = {}

                    for k, n in u85 do
                        v5[n] = u8
                    end

                    v4(v5)
                end
            end)

            return function() -- Line: 113; upvalues: u39 (ref)
                u39:Disconnect()
            end
        end,
        v3
    )

    return {progress = v1, settled = v2}
end