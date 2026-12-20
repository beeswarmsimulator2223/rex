-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared["ErrorHandling.roblox"]
-- Decompile time: 7.97 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Error = LuauPolyfill.Error
local inspect = LuauPolyfill.util.inspect
local filterInternalStackFrames = (require(script.Parent.ReactFeatureFlags)).filterInternalStackFrames
local u15 = {
    "React",
    "ReactDevtoolsShared",
    "ReactNoopRenderer",
    "ReactReconciler",
    "ReactRefresh",
    "ReactRoblox",
    "RoactCompat",
    "Scheduler",
    "Shared",
}
local u25 = nil

local function getReactPackagePrefixes() -- Line: 52; upvalues: u25 (ref), u15 (val), Parent (val)
    local v1

    if _G.ENVIRONMENT == "PRODUCTION" then
        return {}
    end

    if u25 then
        return u25
    end

    local v2 = {}

    for i, j in u15 do
        v1 = Parent.Parent:FindFirstChild(j)

        if v1 then
            table.insert(v2, (v1:GetFullName():gsub("^game%.", "")))
        end
    end

    u25 = v2

    return v2
end

local function isInternalFrame(a1) -- Line: 85; upvalues: getReactPackagePrefixes (val); types: a1: string
    for i, j in (getReactPackagePrefixes()) do
        if string.sub(a1, 1, #j) == j then
            return true
        end
    end

    return false
end

local function buildStackString(a1) -- Line: 104; upvalues: getReactPackagePrefixes (val); types: a1: number
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local dispatch = 0

    while true do
        if not (dispatch < 19) then
            return (string.gsub(v1, "\n$", ""))
        end

        v1 = ""
        v6 = false
        v7 = false
        local dispatchExit = nil

        for i5 = a1 + 1, (1 / 0) do
            local dispatch2 = 1

            while true do
                if dispatch2 < 9 then
                    if dispatch2 < 3 then
                        if dispatch2 < 2 then
                            v8, v9, v10 = debug.info(i5, "sln")

                            if not v8 then
                                return (string.gsub(v1, "\n$", ""))
                            else
                                dispatch2 = 2
                            end
                        elseif v8 == "[C]" then
                            break
                        else
                            dispatch2 = 3
                        end
                    elseif dispatch2 < 4 then
                        dispatch2 = if v6 then 10 else 4
                    elseif dispatch2 < 8 then
                        v3 = getReactPackagePrefixes()
                        v4 = nil
                        v5 = nil
                        local dispatchExit2 = nil

                        for i6, i7 in v3, v4, v5 do
                            local dispatch3 = 5

                            while true do
                                if not (dispatch3 < 6) then
                                    v2 = true
                                    dispatchExit2 = 9
                                    break
                                end

                                if string.sub(v8, 1, #i7) ~= i7 then
                                    break
                                else
                                    dispatch3 = 6
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch2 = if dispatchExit2 == 9 then 9 else 8
                    else
                        v2 = false
                        dispatch2 = 9
                    end
                elseif dispatch2 < 15 then
                    if dispatch2 < 10 then
                        v7 = not v2
                        v6 = true
                        dispatch2 = 10
                    elseif dispatch2 < 11 then
                        dispatch2 = if not v7 then 17 else 11
                    else
                        v3 = getReactPackagePrefixes()
                        v4 = nil
                        v5 = nil
                        local dispatchExit3 = nil

                        for i8, i9 in v3, v4, v5 do
                            local dispatch4 = 12

                            while true do
                                if not (dispatch4 < 13) then
                                    v2 = true
                                    dispatchExit3 = 16
                                    break
                                end

                                if string.sub(v8, 1, #i9) ~= i9 then
                                    break
                                else
                                    dispatch4 = 13
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch2 = if dispatchExit3 == 16 then 16 else 15
                    end
                elseif dispatch2 < 16 then
                    v2 = false
                    dispatch2 = 16
                else
                    if not (dispatch2 < 17) then
                        v1 = v1 .. ("%*:%* function %*\n"):format(v8, v9, v10 or "?")
                        break
                    end

                    if v2 then
                        break
                    else
                        dispatch2 = 17
                    end
                end
            end

            if dispatchExit then
                break
            end
        end

        if not dispatchExit then end

        dispatch = 19
    end
end

return {
    __ERROR_DIVIDER = "\n------ Error caught by React ------\n",
    describeError = function(a1) -- Line: 147; upvalues: LuauPolyfill (val), filterInternalStackFrames (val), buildStackString (val)
        local v1

        if typeof(a1) ~= "string" then
            return a1
        end

        _, v1 = string.find(a1, ":[%d]+: ")
        local v2 = LuauPolyfill.Error.new(if not v1 then a1 else string.sub(a1, v1 + 1))

        if filterInternalStackFrames then
            v2.stack = buildStackString(2)
            return v2
        end

        v2.stack = debug.traceback(nil, 2)

        return v2
    end,
    errorToString = function(a1) -- Line: 171; upvalues: inspect (val)
        if typeof(a1) ~= "table" then
            return (inspect(a1))
        end

        if a1.message and a1.stack then
            return "\n------ Error caught by React ------\n"
                .. a1.message .. "\n------ Error caught by React ------\n" .. tostring(a1.stack)
        end

        return (inspect(a1))
    end,
    parseReactError = function(a1) -- Line: 197; upvalues: Error (val); types: a1: string
        local v1, v2, v3
        local v4 = string.split(a1, "\n------ Error caught by React ------\n")

        if #v4 ~= 3 then
            v1 = Error.new(a1)
            v1.stack = nil

            return v1, ""
        end

        v1, v2, v3 = table.unpack(v4)
        local v5 = Error.new(v2)
        v5.stack = v3

        return v5, v1
    end,
}