-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsProfiler.CoreScriptsProfiler.ProfilerDataParser
-- Decompile time: 9.23 ms

local ScriptProfilerService = game:GetService("ScriptProfilerService")
local FFlagCoreScriptsProfilerGuardMissingNodes = require(script.Parent.Flags.FFlagCoreScriptsProfilerGuardMissingNodes)
local u11 = {}
u11.__index = u11

function u11.new(a1) -- Line: 54; upvalues: u11 (val), ScriptProfilerService (val); types: a1: string
    local v1 = setmetatable(
        {},
        u11
    )
    local success, err = pcall(function() -- Line: 60; upvalues: ScriptProfilerService (upval), a1 (val)
        return ScriptProfilerService:DeserializeJSON(a1)
    end)

    if success then
        v1._data = err
        return v1
    end

    warn("[ProfilerDataParser] Failed to deserialize JSON:", err)

    return v1
end

function u11.getFunctionById(a1, a2) -- Line: 74; types: a1: table, a2: number
    if not a1._data then
        return nil
    end

    return a1._data.Functions[a2]
end

function u11.getNodeById(a1, a2) -- Line: 82; types: a1: table, a2: number
    local _data = a1._data

    if not _data then
        return nil
    end

    return _data.Nodes[a2]
end

function u11.getSessionDuration(a1) -- Line: 91
    local _data = a1._data

    if not _data then
        return nil
    end

    local SessionStartTime = _data.SessionStartTime
    local SessionEndTime = _data.SessionEndTime

    if SessionStartTime and SessionEndTime then
        return SessionEndTime - SessionStartTime
    end

    return nil
end

function u11.getTotalFunctions(a1) -- Line: 105
    if not a1._data then
        return 0
    end

    return #a1._data.Functions
end

function u11.getTotalNodes(a1) -- Line: 113
    local _data = a1._data

    if not _data then
        return 0
    end

    return #_data.Nodes
end

function u11.parsePackageName(a1) -- Line: 129; types: a1: string?
    if a1 and a1 ~= "" then
        local v1 = string.match(a1, "^CorePackages%.Packages%._Index%.([^%.%-]+)")

        if v1 then
            return v1
        end

        v1 = string.match(a1, "^CorePackages%.Workspace%.Packages%._Workspace%.([^%.]+)")

        if v1 then
            return v1
        end

        if string.match(a1, "^CoreGui%.RobloxGui") then
            return a1:match("^CoreGui%.RobloxGui%.(.*)")
        end

        if not string.match(a1, "^Players%.") then
            return "Unknown"
        end

        if string.match(a1, "CameraModule") then
            return "CameraModule"
        end

        if string.match(a1, "ControlModule") then
            return "ControlModule"
        end

        return "Players"
    end

    return "Unknown"
end

function u11.getPackageStatistics(a1)
    -- Line: 169
    -- upvalues: FFlagCoreScriptsProfilerGuardMissingNodes (val), u11 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8

    if not a1._data then
        return {}
    end

    local v9 = {}
    local v10 = nil
    local v11 = nil
    local v12 = a1

    for i, j in a1._data.Categories, v10, v11 do
        v7 = v12._data.Nodes[j.NodeId]

        if not FFlagCoreScriptsProfilerGuardMissingNodes then
            v8 = nil
            v1 = nil

            for k, n in v7.Children, v8, v1 do
                v2 = v12._data.Nodes[n]

                if not FFlagCoreScriptsProfilerGuardMissingNodes then
                    for m, i5 in v2.Children do
                        v3 = tonumber(m)

                        if not v3 then
                            break
                        end

                        v4 = v12._data.Functions[v3]

                        if not v4 then
                            break
                        end

                        v5 = u11.parsePackageName(v4.Source)

                        if not v5 then
                            break
                        end

                        if not v9[v5] then
                            v9[v5] = {count = 0, totalDuration = 0}
                        end

                        v6 = v9[v5]
                        v6.count = v6.count + 1
                        v6 = v9[v5]
                        v6.totalDuration = v6.totalDuration + v2.TotalDuration
                        break
                    end
                elseif v2 ~= nil and v2.Children ~= nil then
                    for i6, i7 in v2.Children do
                        v3 = tonumber(i6)

                        if not v3 then
                            break
                        end

                        v4 = v12._data.Functions[v3]

                        if not v4 then
                            break
                        end

                        v5 = u11.parsePackageName(v4.Source)

                        if not v5 then
                            break
                        end

                        if not v9[v5] then
                            v9[v5] = {count = 0, totalDuration = 0}
                        end

                        v6 = v9[v5]
                        v6.count = v6.count + 1
                        v6 = v9[v5]
                        v6.totalDuration = v6.totalDuration + v2.TotalDuration
                        break
                    end
                end
            end
        elseif v7 ~= nil and v7.Children ~= nil then
            v8 = nil
            v1 = nil

            for i8, i9 in v7.Children, v8, v1 do
                v2 = v12._data.Nodes[i9]

                if not FFlagCoreScriptsProfilerGuardMissingNodes then
                    for i10, i11 in v2.Children do
                        v3 = tonumber(i10)

                        if not v3 then
                            break
                        end

                        v4 = v12._data.Functions[v3]

                        if not v4 then
                            break
                        end

                        v5 = u11.parsePackageName(v4.Source)

                        if not v5 then
                            break
                        end

                        if not v9[v5] then
                            v9[v5] = {count = 0, totalDuration = 0}
                        end

                        v6 = v9[v5]
                        v6.count = v6.count + 1
                        v6 = v9[v5]
                        v6.totalDuration = v6.totalDuration + v2.TotalDuration
                        break
                    end
                elseif v2 ~= nil and v2.Children ~= nil then
                    for i12, i13 in v2.Children do
                        v3 = tonumber(i12)

                        if not v3 then
                            break
                        end

                        v4 = v12._data.Functions[v3]

                        if not v4 then
                            break
                        end

                        v5 = u11.parsePackageName(v4.Source)

                        if not v5 then
                            break
                        end

                        if not v9[v5] then
                            v9[v5] = {count = 0, totalDuration = 0}
                        end

                        v6 = v9[v5]
                        v6.count = v6.count + 1
                        v6 = v9[v5]
                        v6.totalDuration = v6.totalDuration + v2.TotalDuration
                        break
                    end
                end
            end
        end
    end

    return v9
end

return u11