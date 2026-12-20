-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.joinDictatedPhrase
-- Decompile time: 14.06 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local joinPhrase = require(Parent.DictationCore.joinPhrase)
local u10 = {
    [46] = true,
    [33] = true,
    [63] = true,
    [65294] = true,
    [65281] = true,
    [65311] = true,
    [12290] = true,
    [65377] = true,
    [8230] = true,
    [10] = true,
    [13] = true,
}

local function codepointAt(a1, a2) -- Line: 35; types: a1: string, a2: number
    local success, err = pcall(utf8.codepoint, a1, a2)

    if success then
        return err
    end

    return nil
end

local function firstCodepoint(a1) -- Line: 40; types: a1: string
    local success, err = pcall(utf8.codepoint, a1, 1)

    if success then
        return err
    end

    return nil
end

local function lastCodepoint(a1) -- Line: 44; types: a1: string
    local success, err = pcall(utf8.offset, a1, -1)

    if success and err ~= nil then
        local success_2, err_2 = pcall(utf8.codepoint, a1, err)

        if success_2 then
            return err_2
        end

        return nil
    end

    return nil
end

local function isUnspacedScript(a1) -- Line: 53; types: a1: number?
    local v1
    local dispatch = 0

    while true do
        if dispatch < 13 then
            if dispatch < 6 then
                if dispatch < 3 then
                    if dispatch < 1 then
                        dispatch = if a1 ~= nil then 2 else 1
                    elseif dispatch < 2 then
                        return false
                    else
                        dispatch = if not (a1 >= 12288) then 4 else 3
                    end
                elseif dispatch < 4 then
                    v1 = true
                    dispatch = if a1 <= 12351 then 26 else 4
                elseif dispatch < 5 then
                    dispatch = if not (a1 >= 12352) then 6 else 5
                else
                    v1 = true
                    dispatch = if a1 <= 12543 then 26 else 6
                end
            elseif dispatch < 9 then
                if dispatch < 7 then
                    dispatch = if not (a1 >= 12784) then 8 else 7
                elseif dispatch < 8 then
                    v1 = true
                    dispatch = if a1 <= 12799 then 26 else 8
                else
                    dispatch = if not (a1 >= 13312) then 10 else 9
                end
            elseif dispatch < 11 then
                if dispatch < 10 then
                    v1 = true
                    dispatch = if a1 <= 19903 then 26 else 10
                else
                    dispatch = if not (a1 >= 19968) then 12 else 11
                end
            elseif dispatch < 12 then
                v1 = true
                dispatch = if a1 <= 40959 then 26 else 12
            else
                dispatch = if not (a1 >= 63744) then 14 else 13
            end
        elseif dispatch < 20 then
            if dispatch < 16 then
                if dispatch < 14 then
                    v1 = true
                    dispatch = if a1 <= 64255 then 26 else 14
                elseif dispatch < 15 then
                    dispatch = if not (a1 >= 65281) then 16 else 15
                else
                    v1 = true
                    dispatch = if a1 <= 65295 then 26 else 16
                end
            elseif dispatch < 18 then
                if dispatch < 17 then
                    dispatch = if not (a1 >= 65306) then 18 else 17
                else
                    v1 = true
                    dispatch = if a1 <= 65312 then 26 else 18
                end
            elseif dispatch < 19 then
                dispatch = if not (a1 >= 65339) then 20 else 19
            else
                v1 = true
                dispatch = if a1 <= 65344 then 26 else 20
            end
        elseif dispatch < 23 then
            if dispatch < 21 then
                dispatch = if not (a1 >= 65371) then 22 else 21
            elseif dispatch < 22 then
                v1 = true
                dispatch = if a1 <= 65439 then 26 else 22
            else
                v1 = false
                dispatch = if not (a1 >= 131072) then 26 else 23
            end
        elseif not (dispatch < 25) then
            if not (dispatch < 26) then
                return v1
            end

            v1 = true
            dispatch = 26
        elseif dispatch < 24 then
            dispatch = if a1 <= 195103 then 25 else 24
        else
            v1 = false
            dispatch = 26
        end
    end
end

local u32 = {
    [34] = true,
    [39] = true,
    [41] = true,
    [93] = true,
    [187] = true,
    [8217] = true,
    [8221] = true,
    [12301] = true,
    [12303] = true,
    [65289] = true,
}

local function lastVisibleCodepoint(a1) -- Line: 87; types: a1: string
    local v1 = string.match(a1, "^(.-)[ \t]*$") or a1
    local success, err = pcall(utf8.offset, v1, -1)

    if success and err ~= nil then
        local success_2, err_2 = pcall(utf8.codepoint, v1, err)

        if success_2 then
            return err_2
        end

        return nil
    end

    return nil
end

local function endsSentence(a1) -- Line: 94; upvalues: u32 (val), u10 (val); types: a1: string
    local err, err_2, success, success_2, v1
    local v2 = string.match(a1, "^(.-)[ \t]*$") or a1

    while true do
        success, err = pcall(utf8.offset, v2, -1)

        if not success then
            v1 = nil
        elseif err ~= nil then
            success_2, err_2 = pcall(utf8.codepoint, v2, err)
            v1 = if not success_2 then nil else err_2
        else
            v1 = nil
        end

        if v1 == nil then
            return false
        end

        if not u32[v1] then
            break
        end

        v2 = string.sub(v2, 1, (utf8.offset(v2, -1)) - 1)
    end

    return u10[v1] == true
end

local function lowerFirstLetter(a1) -- Line: 110; types: a1: string
    local v1 = string.match(a1, "^%a+")

    if v1 ~= nil and v1 ~= "I" then
        local v2 = string.sub(v1, 1, 1)

        if v2 == string.upper(v2) and v2 ~= string.lower(v2) then
            if string.find(v1, "%u", 2) ~= nil then
                return a1
            end

            local v3 = string.sub(a1, #v1 + 1, #v1 + 2)

            if string.find(v3, "^%d") == nil and string.find(v3, "^%.%a") == nil then
                return (string.lower(v2)) .. string.sub(a1, 2)
            end

            return a1
        end

        return a1
    end

    return a1
end

local u51 = {"。", "！", "？", "．", "｡", "…"}
local u58 = {"。", "．", "｡"}

local function dropClosingFullStop(a1) -- Line: 135; upvalues: u58 (val), u51 (val); types: a1: string
    local v1 = nil

    if string.sub(a1, -1) ~= "." then
        for i, j in u58 do
            if string.sub(a1, -#j) == j then
                v1 = string.sub(a1, 1, -#j - 1)
                break
            end
        end
    elseif string.sub(a1, -2, -2) == "." then
        for k, n in u58 do
            if string.sub(a1, -#n) == n then
                v1 = string.sub(a1, 1, -#n - 1)
                break
            end
        end
    else
        v1 = string.sub(a1, 1, -2)
    end

    if v1 ~= nil and string.find(v1, "%S") ~= nil then
        if string.find(v1, "[%.!%?]%s+%S") == nil and string.find(v1, "[!%?][^%s]") == nil then
            for m, i5 in u51 do
                if string.find(v1, i5, 1, true) ~= nil then
                    return a1
                end
            end

            return v1
        end

        return a1
    end

    return a1
end

local function attach(a1, a2)
    -- Line: 165
    -- upvalues: isUnspacedScript (val), joinPhrase (val)
    -- types: a1: string, a2: string
    local v1 = string.byte(a1, -1)
    local v2 = true

    if v1 ~= 32 then
        v2 = false

        if v1 ~= nil then
            v2 = false

            if v1 >= 9 then
                v2 = v1 <= 13
            end
        end
    end

    if not v2 then
        local v3
        local success, err = pcall(utf8.offset, a1, -1)

        if not success then
            v3 = nil
        elseif err ~= nil then
            local success_2, err_2 = pcall(utf8.codepoint, a1, err)
            v3 = if not success_2 then nil else err_2
        else
            v3 = nil
        end

        if isUnspacedScript(v3) then
            local success_3, err_3 = pcall(utf8.codepoint, a2, 1)

            if isUnspacedScript(if not success_3 then nil else err_3) then
                return a1 .. a2
            end
        end
    end

    return joinPhrase(a1, a2)
end

return function(a1, a2)
    -- Line: 174
    -- upvalues: joinPhrase (val), endsSentence (val), attach (val), isUnspacedScript (val), lowerFirstLetter (val)
    -- upvalues: dropClosingFullStop (val)
    -- types: a1: string, a2: string
    if string.find(a1, "%S") == nil then
        return joinPhrase(a1, a2)
    end

    local v1 = joinPhrase("", a2)

    if v1 == "" then
        return a1
    end

    if string.find(v1, "^[%.!%?]+$") == nil and v1 ~= utf8.char(12290) then
        local v2

        if endsSentence(a1) then
            return attach(a1, v1)
        end

        local v3 = string.match(a1, "^(.-)[ \t]*$") or a1
        local success, err = pcall(utf8.offset, v3, -1)

        if not success then
            v2 = nil
        elseif err ~= nil then
            local success_2, err_2 = pcall(utf8.codepoint, v3, err)
            v2 = if not success_2 then nil else err_2
        else
            v2 = nil
        end

        return attach(a1, (dropClosingFullStop(if not isUnspacedScript(v2) then lowerFirstLetter(v1) else v1)))
    end

    if endsSentence(a1) then
        return a1
    end

    return (string.gsub(a1, "[ \t]+$", "")) .. v1
end