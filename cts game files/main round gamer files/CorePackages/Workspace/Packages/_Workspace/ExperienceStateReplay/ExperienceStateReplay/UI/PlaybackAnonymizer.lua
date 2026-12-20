-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.PlaybackAnonymizer
-- Decompile time: 38.33 ms

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local v1 = {}
local u16 = {}
local u17 = nil

local function isNameCharacter(a1) -- Line: 34; types: a1: string
    return string.match(a1, "[%w_]") ~= nil
end

local function findWholeName(a1, a2, a3) -- Line: 38; types: a1: string, a2: string, a3: number
    local v1, v2, v3, v4, v5, v6

    if a2 == "" then
        return nil, nil
    end

    local v7 = string.lower(a1)
    local v8 = string.lower(a2)
    local v9, v10 = a3, a1

    while true do
        v2, v3 = string.find(v7, v8, v9, true)

        if v2 == nil or v3 == nil then
            break
        end

        v4 = if not (v2 > 1) then "" else string.sub(v10, v2 - 1, v2 - 1)
        v5 = if not (v3 < #v10) then "" else string.sub(v10, v3 + 1, v3 + 1)
        v6 = true

        if v4 ~= "" then
            v6 = not (string.match(v4, "[%w_]") ~= nil)
        end

        v1 = true

        if v5 ~= "" then
            v1 = not (string.match(v5, "[%w_]") ~= nil)
        end

        if v6 and v1 then
            return v2, v3
        end

        v9 = v2 + 1
    end

    return nil, nil
end

function v1.resolveName(a1) -- Line: 63; upvalues: u16 (ref); types: a1: string
    return u16[a1]
end

function v1.failureReason() -- Line: 67; upvalues: u17 (ref)
    return u17
end

function v1.start(a1)
    -- Line: 71
    -- upvalues: Workspace (val), Players (val), CoreGui (val), u16 (ref), u17 (ref), findWholeName (val)
    -- types: a1: table?
    local v1, v2, v3
    local roots = if not a1 then
        if not a1 or not a1.roots then {Workspace, Players, CoreGui} else a1.roots
    else
        if a1.root then
            {a1.root}
        else
            if not a1 or not a1.roots then {Workspace, Players, CoreGui} else a1.roots
    local players = if not a1 then
        Players:GetPlayers()
    else
        if not a1.players then Players:GetPlayers() else a1.players
    local connectPlayerAdded = if not a1 then
        function(a1) -- Line: 90; upvalues: Players (upval); types: a1: function
            local u6 = Players.PlayerAdded:Connect(a1)
            return function() -- Line: 92; upvalues: u6 (val)
                u6:Disconnect()
            end
        end
    else
        if not a1.connectPlayerAdded then
            function(a1) -- Line: 90; upvalues: Players (upval); types: a1: function
                local u6 = Players.PlayerAdded:Connect(a1)
                return function() -- Line: 92; upvalues: u6 (val)
                    u6:Disconnect()
                end
            end
        else
            a1.connectPlayerAdded
    local u234 = {}
    local u235 = {}
    local u236 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u237 = {}
    local u224 = {}
    local u238 = {}
    local u239 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u240 = {}
    local u241 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u242 = {}
    local u243 = 1
    local u244 = false
    local u245 = false
    u16 = u234
    u17 = nil
    local v4 = nil
    local v5 = nil

    for i, j in players, v4, v5 do
        if type(j.Name) == "string" and j.Name ~= "" then
            u224[(string.lower(j.Name))] = true
        end

        if type(j.DisplayName) == "string" and j.DisplayName ~= "" then
            u224[(string.lower(j.DisplayName))] = true
        end
    end

    local function anonymizeText(a1)
        -- Line: 124
        -- upvalues: u235 (val), findWholeName (upval), u234 (val)
        -- types: a1: string
        local v1, v2, v3, v4, v5, v6, v7
        local v8 = {}
        local v9 = 1
        local v10 = a1

        while v9 <= #v10 do
            v3 = nil
            v4 = nil
            v5 = nil
            v6 = nil
            v7 = nil

            for i, j in u235, v6, v7 do
                v1, v2 = findWholeName(v10, j, v9)

                if v1 ~= nil then
                    if v3 == nil or v1 < v3 then
                        v3 = v1
                        v4 = v2
                        v5 = u234[j]
                    end
                end
            end

            if v3 ~= nil and v4 ~= nil and v5 ~= nil then
                table.insert(v8, (string.sub(v10, v9, v3 - 1)))
                table.insert(v8, v5)

                v9 = v4 + 1
                continue
            end

            table.insert(v8, (string.sub(v10, v9)))
            break
        end

        return table.concat(v8)
    end

    local function anonymizeRichText(a1) -- Line: 153; upvalues: anonymizeText (val); types: a1: string
        local v1, v2
        local v3 = {}
        local v4 = 1

        while v4 <= #a1 do
            v1, v2 = string.find(a1, "<[^<>]*>", v4)

            if v1 ~= nil and v2 ~= nil then
                table.insert(v3, (anonymizeText((string.sub(a1, v4, v1 - 1)))))
                table.insert(v3, (string.sub(a1, v1, v2)))

                v4 = v2 + 1
                continue
            end

            table.insert(v3, (anonymizeText((string.sub(a1, v4)))))
            break
        end

        return table.concat(v3)
    end

    local function isRichText(a1, a2) -- Line: 169; types: a2: string
        if a2 ~= "Text" then
            return false
        end

        local success, err = pcall(function() -- Line: 173; upvalues: a1 (val)
            return a1.RichText
        end)

        return success and err == true
    end

    local function sanitizeProperty(a1, a2)
        -- Line: 179
        -- upvalues: u239 (val), anonymizeRichText (val), anonymizeText (val), u16 (upval), u234 (val), u17 (upval)
        -- types: a2: string
        local v1 = u239[a1]
        local v2 = v1 and v1[a2]

        if v2 ~= nil and not v2.applying then
            local success, err = pcall(function() -- Line: 186; upvalues: a1 (val), a2 (val)
                return a1[a2]
            end)

            if success and type(err) == "string" then
                local lastSource = err

                if err ~= v2.lastApplied or v2.lastSource == nil then
                    v2.lastSource = err
                else
                    lastSource = v2.lastSource
                end

                local replacement = v2.replacement

                if not replacement then
                    local v3

                    if a2 == "Text" then
                        local success_2, err_2 = pcall(function() -- Line: 173; upvalues: a1 (val)
                            return a1.RichText
                        end)
                        v3 = success_2 and err_2 == true
                    else
                        v3 = false
                    end

                    replacement = if not v3 then
                        anonymizeText(lastSource)
                    else
                        anonymizeRichText(lastSource)
                end

                if replacement == err then
                    return
                end

                v2.applying = true
                local success_3 = pcall(function() -- Line: 209; upvalues: a1 (val), a2 (val), replacement (val)
                    a1[a2] = replacement
                end)
                v2.applying = false

                if success_3 then
                    v2.lastApplied = replacement
                    return
                end

                if not v2.writeFailureWarned then
                    v2.writeFailureWarned = true
                    local ClassName = if typeof(a1) ~= "Instance" then
                        typeof(a1)
                    else
                        a1.ClassName
                    local v4 = "write-failed property=" .. a2 .. " instanceType=" .. ClassName

                    warn("[PLAYBACKANON] " .. v4)

                    if u16 == u234 then
                        u17 = v4
                    end
                end
            end
        end
    end

    local function trackConnection(a1, a2) -- Line: 226; upvalues: u240 (val), u241 (val); types: a1: userdata
        u240[a1] = true

        if a2 ~= nil then
            local v1 = u241[a2]

            if v1 == nil then
                u241[a2] = {}
            end

            v1[a1] = true
        end
    end

    local function unwatchInstance(a1) -- Line: 238; upvalues: u239 (val), u236 (val), u241 (val), u240 (val)
        u239[a1] = nil
        u236[a1] = nil
        local v1 = u241[a1]

        if v1 == nil then
            return
        end

        u241[a1] = nil

        for i in v1 do
            i:Disconnect()

            u240[i] = nil
        end
    end

    local function ensureInstanceCleanup(a1)
        -- Line: 255
        -- upvalues: u241 (val), roots (ref), u239 (val), u236 (val), u240 (val)
        if typeof(a1) == "Instance" and u241[a1] == nil then
            u241[a1] = {}
            local v1 = a1.AncestryChanged:Connect(function()
                -- Line: 261
                -- upvalues: roots (upval), a1 (val), u239 (upval), u236 (upval), u241 (upval), u240 (upval)
                local v1 = false
                local v2 = nil

                for i, j in roots, v2 do
                    if a1 ~= j and not a1:IsDescendantOf(j) then
                        continue
                    end

                    v1 = true
                    break
                end

                if not v1 then
                    u239[a1] = nil
                    u236[a1] = nil
                    v2 = u241[a1]

                    if v2 == nil then
                        return
                    end

                    u241[a1] = nil

                    for k in v2 do
                        k:Disconnect()

                        u240[k] = nil
                    end
                end
            end)
            u240[v1] = true

            if a1 ~= nil then
                local v2 = u241[a1]

                if v2 == nil then
                    u241[a1] = {}
                end

                v2[v1] = true
            end
        end
    end

    local function watchProperty(a1, a2, a3, a4)
        -- Line: 278
        -- upvalues: u239 (val), sanitizeProperty (val), ensureInstanceCleanup (val), u240 (val), u241 (val)
        -- types: a2: string, a3: function?, a4: string?
        local v1 = u239[a1]

        if v1 == nil then
            u239[a1] = {}
        end

        local v2 = v1[a2]

        if v2 ~= nil then
            if a4 ~= nil then
                v2.replacement = a4
            end

            if a3 ~= nil then
                v2.onChanged = a3
                a3()

                return
            end

            if a4 ~= nil then
                sanitizeProperty(a1, a2)
            end

            return
        end

        v1[a2] = {applying = false, writeFailureWarned = false, onChanged = a3, replacement = a4}
        ensureInstanceCleanup(a1)

        local success, err = pcall(function() -- Line: 315; upvalues: a1 (val), a2 (val)
            return a1:GetPropertyChangedSignal(a2)
        end)

        if success then
            local v3 = err:Connect(function()
                -- Line: 320
                -- upvalues: u239 (upval), a1 (val), a2 (val), sanitizeProperty (upval)
                local v1 = u239[a1]
                local v2 = v1 and v1[a2]

                if v2 ~= nil and v2.onChanged ~= nil then
                    v2.onChanged()
                    return
                end

                sanitizeProperty(a1, a2)
            end)
            u240[v3] = true

            if a1 ~= nil then
                local v4 = u241[a1]

                if v4 == nil then
                    u241[a1] = {}
                end

                v4[v3] = true
            end
        end

        if a3 ~= nil then
            a3()
            return
        end

        sanitizeProperty(a1, a2)
    end

    local function u183() -- Line: 339; upvalues: u239 (val), sanitizeProperty (val)
        local v1 = {}

        for k, v in pairs(u239) do
            for k2 in pairs(v) do
                table.insert(
                    v1,
                    {instance = k, property = k2}
                )
            end
        end

        for i, j in v1 do
            sanitizeProperty(j.instance, j.property)
        end
    end

    local function scheduleSanitizeAll() -- Line: 351; upvalues: u244 (ref), u245 (ref), u183 (ref)
        if u244 then
            return
        end

        u244 = true
        task.defer(function() -- Line: 356; upvalues: u244 (upval), u245 (upval), u183 (upval)
            if not u244 then
                return
            end

            u244 = false

            if not u245 then
                u183()
            end
        end)
    end

    local function rememberName(a1, a2)
        -- Line: 367
        -- upvalues: u234 (val), u238 (val), u235 (val)
        -- types: a2: string
        if type(a1) == "string" and a1 ~= "" and a1 ~= a2 and u234[a1] == nil then
            if u238[string.lower(a1)] then
                return false
            end

            u234[a1] = a2
            table.insert(u235, a1)

            table.sort(
                u235,
                function(a1, a2) -- Line: 376
                    local v1 = #a1
                    return #a2 < v1
                end
            )

            return true
        end

        return false
    end

    local function watchIdentityProperty(a1, a2, a3)
        -- Line: 382
        -- upvalues: u239 (val), rememberName (val), sanitizeProperty (val), u244 (ref), u245 (ref), u183 (ref)
        -- upvalues: watchProperty (val)
        -- types: a2: string, a3: string
        watchProperty(
            a1,
            a2,
            function()
                -- Line: 383
                -- upvalues: u239 (upval), a1 (val), a2 (val), rememberName (upval), a3 (val), sanitizeProperty (upval)
                -- upvalues: u244 (upval), u245 (upval), u183 (upval)
                local v1 = u239[a1]
                local v2 = v1 and v1[a2]

                if v2 ~= nil and not v2.applying then
                    local success, err = pcall(function() -- Line: 390; upvalues: a1 (upval), a2 (upval)
                        return a1[a2]
                    end)
                    local v3 = false

                    if success and err ~= v2.lastApplied then
                        v3 = rememberName(err, a3)
                    end

                    sanitizeProperty(a1, a2)

                    if v3 then
                        if u244 then
                            return
                        end

                        u244 = true
                        task.defer(function() -- Line: 356; upvalues: u244 (upval), u245 (upval), u183 (upval)
                            if not u244 then
                                return
                            end

                            u244 = false

                            if not u245 then
                                u183()
                            end
                        end)
                    end
                end
            end,
            a3
        )
    end

    local function watchVisibleInstance(a1) -- Line: 408; upvalues: watchProperty (val); types: a1: userdata
        if not a1:IsA("TextLabel") and not a1:IsA("TextButton") and not a1:IsA("TextBox") then
            if a1:IsA("StringValue") then
                watchProperty(a1, "Value")
                return
            end

            if a1:IsA("Humanoid") then
                watchProperty(a1, "DisplayName")
                watchProperty(a1, "InternalDisplayName")

                local Parent = a1.Parent

                if Parent and Parent:IsA("Model") then
                    watchProperty(Parent, "Name")
                end
            end

            return
        end

        watchProperty(a1, "Text")
    end

    local function watchCharacterIdentity(a1, a2)
        -- Line: 425
        -- upvalues: u239 (val), rememberName (val), sanitizeProperty (val), u244 (ref), u245 (ref), u183 (ref)
        -- upvalues: watchProperty (val)
        -- types: a2: string
        local u2 = "Name"
        watchProperty(
            a1,
            "Name",
            function()
                -- Line: 383
                -- upvalues: u239 (upval), a1 (val), u2 (val), rememberName (upval), a2 (val), sanitizeProperty (upval)
                -- upvalues: u244 (upval), u245 (upval), u183 (upval)
                local v1 = u239[a1]
                local v2 = v1 and v1[u2]

                if v2 ~= nil and not v2.applying then
                    local success, err = pcall(function() -- Line: 390; upvalues: a1 (upval), u2 (upval)
                        return a1[u2]
                    end)
                    local v3 = false

                    if success and err ~= v2.lastApplied then
                        v3 = rememberName(err, a2)
                    end

                    sanitizeProperty(a1, u2)

                    if v3 then
                        if u244 then
                            return
                        end

                        u244 = true
                        task.defer(function() -- Line: 356; upvalues: u244 (upval), u245 (upval), u183 (upval)
                            if not u244 then
                                return
                            end

                            u244 = false

                            if not u245 then
                                u183()
                            end
                        end)
                    end
                end
            end,
            a2
        )

        if typeof(a1) ~= "Instance" then
            return
        end

        local Humanoid = a1:FindFirstChildOfClass("Humanoid")

        if Humanoid ~= nil then
            local u17 = "DisplayName"
            watchProperty(
                Humanoid,
                "DisplayName",
                function()
                    -- Line: 383
                    -- upvalues: u239 (upval), Humanoid (val), u17 (val), rememberName (upval), a2 (val)
                    -- upvalues: sanitizeProperty (upval), u244 (upval), u245 (upval), u183 (upval)
                    local v1 = u239[Humanoid]
                    local v2 = v1 and v1[u17]

                    if v2 ~= nil and not v2.applying then
                        local success, err = pcall(function() -- Line: 390; upvalues: Humanoid (upval), u17 (upval)
                            return Humanoid[u17]
                        end)
                        local v3 = false

                        if success and err ~= v2.lastApplied then
                            v3 = rememberName(err, a2)
                        end

                        sanitizeProperty(Humanoid, u17)

                        if v3 then
                            if u244 then
                                return
                            end

                            u244 = true
                            task.defer(function() -- Line: 356; upvalues: u244 (upval), u245 (upval), u183 (upval)
                                if not u244 then
                                    return
                                end

                                u244 = false

                                if not u245 then
                                    u183()
                                end
                            end)
                        end
                    end
                end,
                a2
            )

            local u25 = "InternalDisplayName"
            watchProperty(
                Humanoid,
                "InternalDisplayName",
                function()
                    -- Line: 383
                    -- upvalues: u239 (upval), Humanoid (val), u25 (val), rememberName (upval), a2 (val)
                    -- upvalues: sanitizeProperty (upval), u244 (upval), u245 (upval), u183 (upval)
                    local v1 = u239[Humanoid]
                    local v2 = v1 and v1[u25]

                    if v2 ~= nil and not v2.applying then
                        local success, err = pcall(function() -- Line: 390; upvalues: Humanoid (upval), u25 (upval)
                            return Humanoid[u25]
                        end)
                        local v3 = false

                        if success and err ~= v2.lastApplied then
                            v3 = rememberName(err, a2)
                        end

                        sanitizeProperty(Humanoid, u25)

                        if v3 then
                            if u244 then
                                return
                            end

                            u244 = true
                            task.defer(function() -- Line: 356; upvalues: u244 (upval), u245 (upval), u183 (upval)
                                if not u244 then
                                    return
                                end

                                u244 = false

                                if not u245 then
                                    u183()
                                end
                            end)
                        end
                    end
                end,
                a2
            )
        end
    end

    local function watchPlayer(a1)
        -- Line: 437
        -- upvalues: u236 (val), u224 (val), u237 (val), u243 (ref), u238 (val), rememberName (val), u239 (val)
        -- upvalues: sanitizeProperty (val), u244 (ref), u245 (ref), u183 (ref), watchProperty (val)
        -- upvalues: watchCharacterIdentity (val), u240 (val), u241 (val)
        local u38

        if u236[a1] ~= nil then
            return
        end

        local v1 = tonumber(a1.UserId)

        if type(a1.Name) == "string" and a1.Name ~= "" then
            u224[(string.lower(a1.Name))] = true
        end

        if type(a1.DisplayName) == "string" and a1.DisplayName ~= "" then
            u224[(string.lower(a1.DisplayName))] = true
        end

        local v2 = if v1 == nil then nil else if not (v1 > 0) then nil else u237[v1]

        if v2 == nil then
            repeat
                u38 = "Player" .. tostring(u243)
                u243 = u243 + 1
            until not u224[string.lower(u38)]

            if v1 ~= nil and v1 > 0 then
                u237[v1] = u38
            end
        else
            u38 = v2
        end

        u236[a1] = u38
        u238[(string.lower(u38))] = true

        rememberName(a1.Name, u38)
        rememberName(a1.DisplayName, u38)

        local u71 = u38
        local u72 = "Name"

        watchProperty(
            a1,
            "Name",
            function()
                -- Line: 383
                -- upvalues: u239 (upval), a1 (val), u72 (val), rememberName (upval), u71 (val)
                -- upvalues: sanitizeProperty (upval), u244 (upval), u245 (upval), u183 (upval)
                local v1 = u239[a1]
                local v2 = v1 and v1[u72]

                if v2 ~= nil and not v2.applying then
                    local success, err = pcall(function() -- Line: 390; upvalues: a1 (upval), u72 (upval)
                        return a1[u72]
                    end)
                    local v3 = false

                    if success and err ~= v2.lastApplied then
                        v3 = rememberName(err, u71)
                    end

                    sanitizeProperty(a1, u72)

                    if v3 then
                        if u244 then
                            return
                        end

                        u244 = true
                        task.defer(function() -- Line: 356; upvalues: u244 (upval), u245 (upval), u183 (upval)
                            if not u244 then
                                return
                            end

                            u244 = false

                            if not u245 then
                                u183()
                            end
                        end)
                    end
                end
            end,
            u71
        )

        local u80 = u38
        local u81 = "DisplayName"

        watchProperty(
            a1,
            "DisplayName",
            function()
                -- Line: 383
                -- upvalues: u239 (upval), a1 (val), u81 (val), rememberName (upval), u80 (val)
                -- upvalues: sanitizeProperty (upval), u244 (upval), u245 (upval), u183 (upval)
                local v1 = u239[a1]
                local v2 = v1 and v1[u81]

                if v2 ~= nil and not v2.applying then
                    local success, err = pcall(function() -- Line: 390; upvalues: a1 (upval), u81 (upval)
                        return a1[u81]
                    end)
                    local v3 = false

                    if success and err ~= v2.lastApplied then
                        v3 = rememberName(err, u80)
                    end

                    sanitizeProperty(a1, u81)

                    if v3 then
                        if u244 then
                            return
                        end

                        u244 = true
                        task.defer(function() -- Line: 356; upvalues: u244 (upval), u245 (upval), u183 (upval)
                            if not u244 then
                                return
                            end

                            u244 = false

                            if not u245 then
                                u183()
                            end
                        end)
                    end
                end
            end,
            u80
        )

        local Character = a1.Character

        if Character then
            watchCharacterIdentity(Character, u38)
        end

        local success, err = pcall(function() -- Line: 474; upvalues: a1 (val)
            return a1.CharacterAdded
        end)

        if success and err then
            local v3 = err:Connect(function(a1) -- Line: 479; upvalues: watchCharacterIdentity (upval), u38 (ref)
                watchCharacterIdentity(a1, u38)
            end)
            u240[v3] = true

            if a1 ~= nil then
                local v4 = u241[a1]

                if v4 == nil then
                    u241[a1] = {}
                end

                v4[v3] = true
            end
        end

        if not u244 then
            u244 = true
            task.defer(function() -- Line: 356; upvalues: u244 (upval), u245 (upval), u183 (upval)
                if not u244 then
                    return
                end

                u244 = false

                if not u245 then
                    u183()
                end
            end)
        end
    end

    table.sort(
        players,
        function(a1, a2) -- Line: 489
            local v1 = tonumber(a1.UserId) or 0
            local v2 = tonumber(a2.UserId) or 0

            if v1 == v2 then
                return (tostring(a1.Name)) < tostring(a2.Name)
            end

            return v1 < v2
        end
    )

    for k, n in players do
        watchPlayer(n)
    end

    local v6 = nil
    local v7 = nil

    for m, i5 in roots, v6, v7 do
        for i6, i7 in i5:GetDescendants() do
            watchVisibleInstance(i7)
        end

        v1, v2 = i5.DescendantAdded:Connect(watchVisibleInstance)
        u240[v1] = true

        if v2 ~= nil then
            v3 = u241[v2]

            if v3 == nil then
                u241[v2] = {}
            end

            v3[v1] = true
        end
    end

    table.insert(u242, (connectPlayerAdded(watchPlayer)))
    u183()

    u244 = false
    print("[PLAYBACKANON] enabled source=lua")

    return function()
        -- Line: 513
        -- upvalues: u245 (ref), u244 (ref), u240 (val), u242 (val), u16 (upval), u234 (val), u17 (upval)
        u245 = true
        u244 = false

        for i in u240 do
            i:Disconnect()
        end

        for j, k in u242 do
            k()
        end

        if u16 == u234 then
            u16 = {}
            u17 = nil
        end
    end
end

return v1