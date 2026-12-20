-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.clientDataModelCollector
-- Decompile time: 54.41 ms

local serializeValue

local function defaultDependencies() -- Line: 27
    local Players = game:GetService("Players")
    return {
        gameId = game.GameId,
        root = game,
        players = Players,
        localPlayer = Players.LocalPlayer,
        getService = function(a1) -- Line: 34; types: a1: string
            local success, err = pcall(game.GetService, game, a1)

            if success then
                return err
            end

            return game:FindFirstChild(a1)
        end,
        getReflectionProperties = function(a1) -- Line: 41; types: a1: string
            return game:GetService("ReflectionService"):GetPropertiesOfClass(
                a1,
                {}
            )
        end,
    }
end

local function safeGetChildren(a1) -- Line: 48
    local success, err = pcall(a1.GetChildren, a1)

    if success and typeof(err) == "table" then
        return err
    end

    return {}
end

local function escapePathSegment(a1) -- Line: 53; types: a1: string
    if a1 == "" then
        return "%00"
    end

    return (((a1:gsub("%%", "%%25")):gsub("%.", "%%2E")):gsub("%[", "%%5B")):gsub("%]", "%%5D")
end

local function unescapePathSegment(a1) -- Line: 60; types: a1: string
    if a1 == "%00" then
        return ""
    end

    return (((a1:gsub("%%2E", ".")):gsub("%%5B", "[")):gsub("%%5D", "]")):gsub("%%25", "%%")
end

local function getChildPathEntries(a1) -- Line: 72
    local Name, v1, v2
    local success, err = pcall(a1.GetChildren, a1)
    local v3 = if not success then {} else if typeof(err) ~= "table" then {} else err
    local v4 = {}

    for i, j in v3 do
        v4[j.Name] = (v4[j.Name] or 0) + 1
    end

    local v5 = {}
    local v6 = {}
    local v7 = nil
    local v8 = nil

    for k, n in v3, v7, v8 do
        Name = n.Name
        v1 = (v5[Name] or 0) + 1
        v5[Name] = v1
        v2 = if not (1 < v4[Name]) then "" else ("[%*]"):format(v1)

        table.insert(
            v6,
            {
                instance = n,
                segment = (if Name ~= "" then
                    (((Name:gsub("%%", "%%25")):gsub("%.", "%%2E")):gsub("%[", "%%5B")):gsub("%]", "%%5D")
                else
                    "%00")
                    .. v2,
            }
        )
    end

    return v6
end

local function formatChildSegment(a1) -- Line: 93; upvalues: getChildPathEntries (val), escapePathSegment (val)
    if a1.Parent ~= nil then
        for i, j in getChildPathEntries(a1.Parent) do
            if j.instance == a1 then
                return j.segment
            end
        end
    end

    return escapePathSegment(a1.Name)
end

local function appendPathSegment(a1, a2) -- Line: 104; types: a1: string, a2: string
    if a1 == "" then
        return a2
    end

    return (("%*.%*"):format(a1, a2))
end

local function splitPath(a1) -- Line: 108; types: a1: string
    local v1 = {}

    for i in string.gmatch((a1:gsub("^game%.", "")):gsub("^game$", ""), "[^%.]+") do
        if i ~= "" then
            table.insert(v1, i)
        end
    end

    return v1
end

local function parsePathSegment(a1) -- Line: 119; types: a1: string
    local v1, v2 = string.match(a1, "^(.*)%[(%d+)%]$")
    local v3 = v1 or a1

    return if v3 ~= "%00" then
        (((v3:gsub("%%2E", ".")):gsub("%%5B", "[")):gsub("%%5D", "]")):gsub("%%25", "%%")
    else
        "", tonumber(v2) or 1
end

local function findChild(a1, a2, a3) -- Line: 124; types: a2: string, a3: number
    local v1 = 0
    local success, err = pcall(a1.GetChildren, a1)

    for i, j in if not success then {} else if typeof(err) ~= "table" then {} else err do
        if j.Name == a2 then
            v1 = v1 + 1

            if v1 == a3 then
                return j
            end
        end
    end

    return nil
end

local function resolvePath(a1, a2)
    -- Line: 137
    -- upvalues: splitPath (val), getChildPathEntries (val)
    -- types: a1: string?, a2: table
    local Name, Name_2, err, localPlayer, segment, segment_2, success, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
        v12, v13, v14, v15
    local dispatch = 0

    while true do
        if dispatch < 9 then
            if dispatch < 4 then
                if dispatch < 2 then
                    dispatch = if dispatch < 1 then
                        if a1 == nil then 3 else 1
                    else
                        if a1 == "" then 3 else 2
                else
                    if not (dispatch < 3) then
                        return a2.root, ""
                    end

                    dispatch = if string.lower(a1) ~= "game" then 4 else 3
                end
            elseif dispatch < 6 then
                if not (dispatch < 5) then
                    return a2.root, ""
                end

                v9 = splitPath(a1)
                dispatch = if #v9 ~= 0 then 6 else 5
            elseif dispatch < 7 then
                v11 = v9[1]
                v12, v13 = string.match(v11, "^(.*)%[(%d+)%]$")
                v14 = v12 or v11
                dispatch = if v14 ~= "%00" then 8 else 7
            else
                v10 = if dispatch < 8 then
                    ""
                else
                    (((v14:gsub("%%2E", ".")):gsub("%%5B", "[")):gsub("%%5D", "]")):gsub("%%25", "%%")
                dispatch = 9
            end
        elseif dispatch < 17 then
            if dispatch < 11 then
                if not (dispatch < 10) then
                    return nil, nil
                end

                tonumber(v13)

                v11 = a2.getService(v10)
                dispatch = if v11 ~= nil then 11 else 10
            elseif dispatch < 12 then
                dispatch = if v11.Parent == nil then 16 else 12
            elseif dispatch < 16 then
                local dispatchExit = nil

                for i7, i8 in getChildPathEntries(v11.Parent) do
                    local dispatch2 = 13

                    while true do
                        if not (dispatch2 < 14) then
                            segment = i8.segment
                            dispatchExit = 19
                            break
                        end

                        if i8.instance ~= v11 then
                            break
                        else
                            dispatch2 = 14
                        end
                    end

                    if dispatchExit then
                        break
                    end
                end

                dispatch = if dispatchExit == 19 then 19 else 16
            else
                Name = v11.Name
                dispatch = if Name ~= "" then 18 else 17
            end
        elseif not (dispatch < 19) then
            if not (dispatch < 37) then
                if not (dispatch < 52) then
                    return v11, segment
                end

                return nil, nil
            end

            v13 = #v9
            local dispatchExit2 = nil

            for i9 = 2, v13 do
                local dispatch3 = 20

                while true do
                    if dispatch3 < 35 then
                        if dispatch3 < 25 then
                            if dispatch3 < 22 then
                                if dispatch3 < 21 then
                                    v3 = v9[i9]
                                    v4, v5 = string.match(v3, "^(.*)%[(%d+)%]$")
                                    v6 = v4 or v3
                                    dispatch3 = if v6 ~= "%00" then 22 else 21
                                else
                                    v15 = ""
                                    dispatch3 = 23
                                end
                            elseif dispatch3 < 23 then
                                v15 = (((v6:gsub("%%2E", ".")):gsub("%%5B", "[")):gsub("%%5D", "]")):gsub("%%25", "%%")
                                dispatch3 = 23
                            elseif dispatch3 < 24 then
                                v2 = tonumber(v5) or 1
                                dispatch3 = if v11 ~= v1.players then 26 else 24
                            else
                                dispatch3 = if v15 ~= "LocalPlayer" then 26 else 25
                            end
                        elseif dispatch3 < 28 then
                            if dispatch3 < 26 then
                                localPlayer = v1.localPlayer
                                dispatch3 = 36
                            elseif dispatch3 < 27 then
                                v5 = 0
                                success, err = pcall(v11.GetChildren, v11)
                                dispatch3 = if not success then 29 else 27
                            else
                                dispatch3 = if typeof(err) ~= "table" then 29 else 28
                            end
                        elseif dispatch3 < 29 then
                            v6 = err
                            dispatch3 = 30
                        elseif dispatch3 < 30 then
                            v6 = {}
                            dispatch3 = 30
                        else
                            v7 = nil
                            v8 = nil
                            local dispatchExit3 = nil

                            for i10, i11 in v6, v7, v8 do
                                local dispatch4 = 31

                                while true do
                                    if not (dispatch4 < 32) then
                                        if not (dispatch4 < 33) then
                                            localPlayer = i11
                                            dispatchExit3 = 36
                                            break
                                        end

                                        v5 = v5 + 1

                                        if v5 ~= v2 then
                                            break
                                        else
                                            dispatch4 = 33
                                        end
                                    elseif i11.Name ~= v15 then
                                        break
                                    else
                                        dispatch4 = 32
                                    end
                                end

                                if dispatchExit3 then
                                    break
                                end
                            end

                            dispatch3 = if dispatchExit3 == 36 then 36 else 35
                        end
                    elseif dispatch3 < 45 then
                        if dispatch3 < 39 then
                            if dispatch3 < 36 then
                                localPlayer = nil
                                dispatch3 = 36
                            elseif dispatch3 < 38 then
                                if localPlayer == nil then
                                    return nil, nil
                                end

                                dispatch3 = 38
                            else
                                v11 = localPlayer
                                dispatch3 = if v11 ~= v1.localPlayer then 40 else 39
                            end
                        elseif dispatch3 < 40 then
                            segment = ("%*.LocalPlayer"):format(segment)
                            break
                        elseif dispatch3 < 41 then
                            v4 = segment
                            dispatch3 = if v11.Parent == nil then 45 else 41
                        else
                            local dispatchExit4 = nil

                            for i12, i13 in getChildPathEntries(v11.Parent) do
                                local dispatch5 = 42

                                while true do
                                    if not (dispatch5 < 43) then
                                        segment_2 = i13.segment
                                        dispatchExit4 = 48
                                        break
                                    end

                                    if i13.instance ~= v11 then
                                        break
                                    else
                                        dispatch5 = 43
                                    end
                                end

                                if dispatchExit4 then
                                    break
                                end
                            end

                            if dispatchExit4 == 48 then
                                dispatch3 = 48
                            else
                                if not dispatchExit4 then end

                                dispatch3 = 45
                            end
                        end
                    elseif not (dispatch3 < 48) then
                        if not (dispatch3 < 49) then
                            if not (dispatch3 < 50) then
                                segment = ("%*.%*"):format(v4, segment_2)
                                break
                            end

                            segment = segment_2
                            break
                        end

                        dispatch3 = if v4 ~= "" then 50 else 49
                    elseif dispatch3 < 46 then
                        Name_2 = v11.Name
                        dispatch3 = if Name_2 ~= "" then 47 else 46
                    else
                        segment_2 = if dispatch3 < 47 then
                            "%00"
                        else
                            (((Name_2:gsub("%%", "%%25")):gsub("%.", "%%2E")):gsub("%[", "%%5B")):gsub("%]", "%%5D")
                        dispatch3 = 48
                    end
                end

                if dispatchExit2 then
                    break
                end
            end

            if not dispatchExit2 then end

            dispatch = 52
        else
            segment = if dispatch < 18 then
                "%00"
            else
                (((Name:gsub("%%", "%%25")):gsub("%.", "%%2E")):gsub("%[", "%%5B")):gsub("%]", "%%5D")
            dispatch = 19
        end
    end
end

local function getDisplayPath(a1, a2) -- Line: 174; upvalues: formatChildSegment (val); types: a2: table
    local v1 = {}
    local Parent = a1

    while Parent ~= nil do
        if Parent == a2.root then
            break
        end

        if Parent == a2.localPlayer then
            table.insert(v1, 1, "LocalPlayer")
            table.insert(v1, 1, "Players")

            return table.concat(v1, ".")
        end

        table.insert(v1, 1, (formatChildSegment(Parent)))

        Parent = Parent.Parent
    end

    if Parent == a2.root then
        return (table.concat(v1, "."))
    end

    return (tostring(a1))
end

local function truncateString(a1) -- Line: 201; types: a1: string
    local v1

    if #a1 <= 4096 then
        return a1
    end

    local v2 = 4082

    while v2 > 0 do
        v1 = string.byte(a1, v2)

        if v1 == nil or v1 < 128 or v1 >= 192 then
            break
        end

        v2 = v2 - 1
    end

    v1 = 4082
    local v3 = if not (v2 > 0) then nil else string.byte(a1, v2)

    if v3 ~= nil
        and 4082
            < v2
                + (if not (v3 < 128) then
                    if not (v3 < 224) then
                        if not (v3 < 240) then if not (v3 < 248) then 1 else 4 else 3
                    else
                        2
                else
                    1)
                - 1 then
        v1 = v2 - 1
    end

    return (string.sub(a1, 1, (math.max(v1, 0)))) .. "...<truncated>"
end

function serializeValue(a1, a2, a3)
    -- Line: 233
    -- upvalues: truncateString (val), getDisplayPath (val), serializeValue (val)
    -- types: a2: table, a3: number?
    local v1 = typeof(a1)

    if v1 ~= "nil" and v1 ~= "boolean" then
        local v2

        if v1 == "string" then
            return (truncateString(a1))
        end

        if v1 == "number" then
            if a1 == a1 and a1 ~= (1 / 0) and a1 ~= (-1 / 0) then
                return a1
            end

            return (tostring(a1))
        end

        if v1 == "Instance" then
            return getDisplayPath(a1, a2)
        end

        if v1 ~= "table" then
            local success, err = pcall(tostring, a1)

            if success then
                return (truncateString(err))
            end

            return (("<unserializable %*>"):format(v1))
        end

        local v3 = a3 or 0

        if v3 >= 2 then
            return "<table>"
        end

        local v4 = {}
        local v5 = 0

        for i, j in a1 do
            v5 = v5 + 1

            if v5 > 50 then
                v4.__truncated = true
                return v4
            end

            v2 = truncateString((tostring(i)))
            v4[v2] = (serializeValue(j, a2, v3 + 1))
        end

        return v4
    end

    return a1
end

local function countDescendants(a1) -- Line: 269
    local err_2, success_2
    local v1 = 10000
    local success, err = pcall(a1.GetChildren, a1)
    local v2 = if not success then {} else if typeof(err) ~= "table" then {} else err
    local v3 = {}
    local v4 = false
    local v5 = nil

    for i, j in v2, v5 do
        if v1 <= #v3 then
            v4 = true
            break
        end

        table.insert(v3, j)
    end

    local v6 = 0

    while #v3 > 0 do
        if not (v1 > 0) then
            break
        end

        v5 = table.remove(v3)
        v6 = v6 + 1
        v1 = v1 - 1
        success_2, err_2 = pcall(v5.GetChildren, v5)

        for k, n in if not success_2 then {} else if typeof(err_2) ~= "table" then {} else err_2 do
            if v1 <= #v3 then
                v4 = true
                break
            end

            table.insert(v3, n)
        end
    end

    return v6, v4 or #v3 > 0
end

local function countDescendantsByInstance(a1) -- Line: 299
    local err, instance, success, v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = {{expanded = false, instance = a1}}
    local v6 = 1
    local v7 = false

    while #v5 > 0 do
        v1 = table.remove(v5)

        if v1 == nil then
            break
        end

        if not v1.expanded then
            instance = v1.instance
            success, err = pcall(instance.GetChildren, instance)
            v2 = if not success then {} else if typeof(err) ~= "table" then {} else err
            v4[v1.instance] = v2

            table.insert(
                v5,
                {expanded = true, instance = v1.instance}
            )

            for i = #v2, 1, -1 do
                if v6 >= 10000 then
                    v7 = true
                    break
                end

                v6 = v6 + 1
                table.insert(
                    v5,
                    {expanded = false, instance = v2[i]}
                )
            end
        else
            v2 = 0

            for j, k in v4[v1.instance] or {} do
                v2 = v2 + (1 + (v3[k] or 0))
            end

            v3[v1.instance] = v2
        end
    end

    return v3, v7
end

local function summarizeChildren(a1, a2)
    -- Line: 347
    -- upvalues: getChildPathEntries (val), countDescendants (val)
    -- types: a2: string
    local segment, v1, v2
    local v3 = getChildPathEntries(a1)
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7 = a2

    for i, j in v3, v5, v6 do
        if i > 100 then
            break
        end

        v1 = {className = j.instance.ClassName}
        segment = j.segment
        v1.path = if v7 ~= "" then ("%*.%*"):format(v7, segment) else segment

        table.insert(v4, v1)
    end

    v2, v5 = countDescendants(v8)
    v6 = true
    local v9 = #v3

    if not (#v4 < v9) then
        v6 = v5
    end

    return {immediateChildren = v4, childrenCount = #v3, totalDescendants = v2, truncated = v6}, v6
end

local function getPropertyNames(a1, a2) -- Line: 371; types: a2: table
    local Name
    local u2 = {}
    local u3 = {}

    local function addName(a1) -- Line: 375; upvalues: u3 (val), u2 (val)
        if typeof(a1) == "string" and a1 ~= "" and not u3[a1] and #u2 < 256 then
            u3[a1] = true
            table.insert(u2, a1)
        end
    end

    for i, j in a2.getReflectionProperties(a1.ClassName) do
        if typeof(j) == "table" then
            Name = j.Name

            if typeof(Name) == "string" and Name ~= "" and not u3[Name] and #u2 < 256 then
                u3[Name] = true
                table.insert(u2, Name)
            end
        end
    end

    table.sort(u2)

    return u2
end

local function collectProperties(a1, a2)
    -- Line: 392
    -- upvalues: getPropertyNames (val), serializeValue (val)
    -- types: a2: table
    local err, success
    local v1 = {}

    for i, j in getPropertyNames(a1, a2) do
        success, err = pcall(function() -- Line: 395; upvalues: a1 (val), j (val)
            return a1[j]
        end)

        if success and err ~= nil then
            v1[j] = (serializeValue(err, a2))
        end
    end

    return v1
end

local function collectAttributes(a1, a2) -- Line: 405; upvalues: serializeValue (val); types: a2: table
    local success, err = pcall(a1.GetAttributes, a1)

    if success and typeof(err) == "table" then
        local v1 = {}
        local v2 = {}

        for i in err do
            table.insert(v2, i)
        end

        table.sort(v2)

        for j, k in v2 do
            if j > 100 then
                break
            end

            v1[k] = (serializeValue(err[k], a2))
        end

        return v1
    end

    return {}
end

local function invalidInput(a1) -- Line: 427; types: a1: string
    return {status = "invalid_input", message = a1}
end

local function notInGame() -- Line: 434
    return {status = "not_in_game", message = "The user is not in the game."}
end

local function notFound(a1) -- Line: 441; types: a1: string
    return {status = "not_found", message = "No instance exists at the requested path.", path = a1}
end

local function getOptionalString(a1, a2) -- Line: 449; types: a2: string
    if typeof(a1) ~= "table" then
        return nil
    end

    local v1 = a1[a2]

    if typeof(v1) == "string" and v1 ~= "" then
        return v1
    end

    return nil
end

local function getBoundedInteger(a1, a2, a3, a4, a5)
    -- Line: 457
    -- types: a2: string, a3: number, a4: number, a5: number
    if typeof(a1) == "table" and typeof(a1[a2]) == "number" then
        return (math.clamp(math.floor(a1[a2]), a4, a5))
    end

    return a3
end

local function getKeywords(a1) -- Line: 470
    local v1

    if typeof(a1) == "table" then
        local keywords = a1.keywords
        v1 = if typeof(keywords) ~= "string" then nil else if keywords == "" then nil else keywords
    else
        v1 = nil
    end

    if v1 == nil then
        return {}
    end

    local v2 = {}

    for i in string.gmatch(string.lower(v1), "[^,%s]+") do
        table.insert(v2, i)
    end

    return v2
end

local function matchesFilters(a1, a2, a3) -- Line: 483; types: a2: string?, a3: table
    local v1

    if a2 == nil then
        v1 = string.lower(a1.Name)

        for k, n in a3 do
            if not string.find(v1, n, 1, true) then
                return false
            end
        end

        return true
    end

    local success, err = pcall(a1.IsA, a1, a2)

    if success and err then
        v1 = string.lower(a1.Name)

        for i, j in a3 do
            if not string.find(v1, j, 1, true) then
                return false
            end
        end

        return true
    end

    return false
end

local function makeSearchMatch(a1, a2) -- Line: 500; types: a2: string
    local Parent = a1.Parent
    local v1 = {_instance = a1, name = a1.Name, className = a1.ClassName, path = a2}
    v1.parentName = if Parent == nil then nil else Parent.Name
    local success, err = pcall(a1.GetChildren, a1)
    v1.childrenCount = #(if not success then {} else if typeof(err) ~= "table" then {} else err)

    return v1
end

return {
    NOT_IN_GAME_MESSAGE = "The user is not in the game.",
    NOT_FOUND_MESSAGE = "No instance exists at the requested path.",
    getInstancePath = function(a1, a2) -- Line: 189; upvalues: getDisplayPath (val), defaultDependencies (val); types: a2: table?
        return getDisplayPath(a1, a2 or defaultDependencies())
    end,
    resolveInstancePath = function(a1, a2, a3)
        -- Line: 193
        -- upvalues: resolvePath (val), defaultDependencies (val)
        -- types: a1: string, a2: string, a3: table?
        local v1, v2 = resolvePath(a1, a3 or defaultDependencies())

        if v1 ~= nil and v1.ClassName == a2 then
            return v2
        end

        return nil
    end,
    searchClientDataModel = function(a1, a2)
        -- Line: 512
        -- upvalues: defaultDependencies (val), resolvePath (val), getKeywords (val), getChildPathEntries (val)
        -- upvalues: matchesFilters (val), makeSearchMatch (val), countDescendantsByInstance (val)
        -- types: a2: table?
        local v1
        local v2 = a2 or defaultDependencies()

        if v2.gameId == 0 then
            return {status = "not_in_game", message = "The user is not in the game."}
        end

        if typeof(a1) == "table" then
            local path = a1.path
            v1 = if typeof(path) ~= "string" then nil else if path == "" then nil else path
        else
            v1 = nil
        end

        local v3, v4 = resolvePath(v1, v2)

        if v3 ~= nil and v4 ~= nil then
            local path_3, segment, v5, v6, v7
            local v8 = if typeof(a1) ~= "table" then
                3
            else
                if typeof(a1.max_depth) == "number" then
                    math.clamp(math.floor(a1.max_depth), 0, 10)
                else
                    3
            local v9 = if typeof(a1) ~= "table" then
                200
            else
                if typeof(a1.head_limit) == "number" then
                    math.clamp(math.floor(a1.head_limit), 1, 200)
                else
                    200

            if typeof(a1) == "table" then
                local instance_type = a1.instance_type
                v7 = if typeof(instance_type) ~= "string" then
                    nil
                else
                    if instance_type == "" then nil else instance_type
            else
                v7 = nil
            end

            local v10 = getKeywords(a1)
            local v11 = {}

            if v4 ~= "" then
                table.insert(
                    v11,
                    {depth = 0, instance = v3, path = v4}
                )
            else
                for i, j in getChildPathEntries(v3) do
                    table.insert(
                        v11,
                        {depth = 1, instance = j.instance, path = j.segment}
                    )
                end
            end

            local v12 = {}
            local v13 = 0
            local v14 = 0
            local v15 = 1
            local v16 = false

            while v15 <= #v11 do
                if v14 >= 10000 then
                    v16 = true
                    break
                end

                v5 = v11[v15]
                v15 = v15 + 1
                v14 = v14 + 1

                if matchesFilters(v5.instance, v7, v10) then
                    v13 = v13 + 1

                    if not (#v12 < v9) then
                        v16 = true
                    else
                        table.insert(v12, (makeSearchMatch(v5.instance, v5.path)))
                    end
                end

                if v5.depth < v8 then
                    for k, n in getChildPathEntries(v5.instance) do
                        if 10000 <= v14 + (#v11 - v15 + 1) then
                            v16 = true
                            break
                        end

                        v6 = {instance = n.instance}
                        path_3 = v5.path
                        segment = n.segment
                        v6.path = if path_3 ~= "" then ("%*.%*"):format(path_3, segment) else segment
                        v6.depth = v5.depth + 1

                        table.insert(v11, v6)
                    end
                end
            end

            if #v12 > 0 then
                local v17
                v5, v17 = countDescendantsByInstance(v3)

                for m, i5 in v12 do
                    i5.totalDescendants = v5[i5._instance] or 0
                    i5._instance = nil
                end

                v16 = v16 or v17
            end

            return {
                status = "ok",
                matches = v12,
                count = #v12,
                totalFound = v13,
                truncated = v16,
            }
        end

        return {
            status = "not_found",
            message = "No instance exists at the requested path.",
            path = v1 or "",
        }
    end,
    inspectClientInstance = function(a1, a2)
        -- Line: 605
        -- upvalues: defaultDependencies (val), resolvePath (val), summarizeChildren (val), collectProperties (val)
        -- upvalues: collectAttributes (val)
        -- types: a2: table?
        local v1
        local v2 = a2 or defaultDependencies()

        if v2.gameId == 0 then
            return {status = "not_in_game", message = "The user is not in the game."}
        end

        if typeof(a1) == "table" then
            local path = a1.path
            v1 = if typeof(path) ~= "string" then nil else if path == "" then nil else path
        else
            v1 = nil
        end

        if v1 == nil then
            return {status = "invalid_input", message = "path is required"}
        end

        local v3, v4 = resolvePath(v1, v2)

        if v3 ~= nil and v4 ~= nil then
            local v5 = summarizeChildren(v3, v4)
            return {
                status = "ok",
                instance = {
                    name = v3.Name,
                    className = v3.ClassName,
                    path = v4,
                    properties = collectProperties(v3, v2),
                    attributes = collectAttributes(v3, v2),
                    children = v5,
                },
            }
        end

        return {status = "not_found", message = "No instance exists at the requested path.", path = v1}
    end,
}