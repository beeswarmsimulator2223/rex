-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.generateMomentText
-- Decompile time: 24.12 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Promise = require(Parent.Promise)
local MomentsCommon = require(Parent.MomentsCommon)
local isStudio = require(Parent.MomentsCommon.isStudio)
local GetFFlagEnableMomentTextGeneration = MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration
local GetFFlagMomentTextGenerationDisableCache = require(Moments.Flags.GetFFlagMomentTextGenerationDisableCache)
local FFlagMomentTextGenerationFilteredSignal = MomentsCommon.Flags.FFlagMomentTextGenerationFilteredSignal
local u24 = {}

local function log(a1, ...) -- Line: 60; types: a1: string
    if _G.__MOMENTS_DISABLE_GEN_TEXT_LOG__ then
        return
    end

    print((("[moments-gen] %*"):format((string.format(a1, ...)))))
end

local function mockResult() -- Line: 67
    return {
        summary = "insane save",
        description = "no way i pulled this off — clutch save on the last second, everyone was screaming lol",
    }
end

local function captureKey(a1) -- Line: 75
    local u1 = nil
    pcall(function() -- Line: 77; upvalues: u1 (ref), a1 (val)
        u1 = a1.LocalId
    end)

    if u1 ~= nil then
        return (("local:%*"):format(u1))
    end

    if typeof(a1) == "table" and a1.assetId ~= nil then
        return (("asset:%*"):format(a1.assetId))
    end

    return (("capture:%*"):format((tostring(a1))))
end

local function resultName(a1) -- Line: 92
    if a1 == nil then
        return nil
    end

    local success, err = pcall(function() -- Line: 96; upvalues: a1 (val)
        return a1.Name
    end)

    if success and typeof(err) == "string" then
        return err
    end

    return nil
end

local function runGeneration(a1, a2, a3, a4)
    -- Line: 105
    -- upvalues: Promise (val), log (val), isStudio (val), FFlagMomentTextGenerationFilteredSignal (val)
    -- upvalues: GetFFlagEnableMomentTextGeneration (val)
    -- types: a2: string, a3: string?, a4: table
    local captureService = a4.captureService

    if not captureService then
        captureService = game:GetService("CaptureService")
    end

    local u12 = a4.pollIntervalSeconds or 1
    local u14 = a4.maxPollAttempts or 30

    return Promise.new(function(a1_2, a2_2, a3_2)
        -- Line: 110
        -- upvalues: a3 (val), captureService (val), a1 (val), log (upval), a2 (val), isStudio (upval), u14 (val)
        -- upvalues: u12 (val), FFlagMomentTextGenerationFilteredSignal (upval)
        -- upvalues: GetFFlagEnableMomentTextGeneration (upval)
        local u5 = task.spawn(function()
            -- Line: 111
            -- upvalues: a3 (upval), captureService (upval), a1 (upval), log (upval), a2 (upval), isStudio (upval)
            -- upvalues: a1_2 (val), u14 (upval), u12 (upval), FFlagMomentTextGenerationFilteredSignal (upval)
            local success, err, u91 = pcall(function()
                -- Line: 112
                -- upvalues: a3 (upval), captureService (upval), a1 (upval)
                if a3 ~= nil then
                    return captureService:GenerateMomentTextAsync(a1, a3)
                end

                return captureService:GenerateMomentTextAsync(a1)
            end)

            if success then
                local v1

                if err ~= nil then
                    local success_2, err_3 = pcall(function() -- Line: 96; upvalues: err (val)
                        return err.Name
                    end)
                    v1 = if not success_2 then nil else if typeof(err_3) ~= "string" then nil else err_3
                else
                    v1 = nil
                end

                if v1 == "Success" and typeof(u91) == "string" and #u91 ~= 0 then
                    local err_4, success_3, success_4, v2, v3, v4
                    log("generation started for %s", a2)

                    v1 = u14

                    for i = 1, v1 do
                        task.wait(u12)

                        success_3, err_2, v3, v4 = pcall(function()
                            -- Line: 141
                            -- upvalues: captureService (upval), u91 (val)
                            return captureService:CheckMomentTextStatusAsync(u91)
                        end)

                        if success_3 then
                            if err_2 ~= nil then
                                success_4, err_4 = pcall(function() -- Line: 96; upvalues: err_2 (val)
                                    return err_2.Name
                                end)
                                v2 = if not success_4 then
                                    nil
                                else
                                    if typeof(err_4) ~= "string" then nil else err_4
                            else
                                v2 = nil
                            end

                            if v2 == "Success" then
                                log("generation succeeded for %s", a2)
                                a1_2({summary = v3, description = v4, generationToken = u91})

                                return
                            end

                            if FFlagMomentTextGenerationFilteredSignal and v2 == "Filtered" then
                                a1_2({error = "CONTENT_FILTERED"})
                                return
                            end

                            if v2 == "Failed" then
                                a1_2({error = "GENERATION_FAILED"})
                                return
                            end
                        end
                    end

                    a1_2({error = "TIMEOUT"})

                    return
                end
            end

            if not success then
                log("generation start failed for %s", a2)
            end

            if isStudio() then
                a1_2({
                    summary = "insane save",
                    description = "no way i pulled this off — clutch save on the last second, everyone was screaming lol",
                })
                return
            end

            a1_2({error = "REQUEST_FAILED"})
        end)

        if GetFFlagEnableMomentTextGeneration() then
            a3_2(function() -- Line: 171; upvalues: log (upval), a2 (upval), u5 (val)
                log("generation cancelled for %s", a2)
                task.cancel(u5)
            end)
        end
    end)
end

return function(a1, a2, a3)
    -- Line: 179
    -- upvalues: isStudio (val), Promise (val), captureKey (val), GetFFlagMomentTextGenerationDisableCache (val)
    -- upvalues: runGeneration (val), u24 (val), log (val), FFlagMomentTextGenerationFilteredSignal (val)
    -- upvalues: GetFFlagEnableMomentTextGeneration (val)
    -- types: a2: string?, a3: table?
    local v1 = a3 or {}
    local isEngineEnabled = v1.isEngineEnabled
        or function() -- Line: 182
            return game:GetEngineFeature("CaptureServiceGenerateMomentText")
        end

    if not isEngineEnabled() then
        if isStudio() then
            return Promise.resolve({
                summary = "insane save",
                description = "no way i pulled this off — clutch save on the last second, everyone was screaming lol",
            })
        end

        return Promise.resolve({error = "ENGINE_UNSUPPORTED"})
    end

    local u34 = captureKey(a1)

    if a2 ~= nil and a2 ~= "" then
        u34 = ("%*|tone:%*"):format(u34, a2)
    end

    if GetFFlagMomentTextGenerationDisableCache() then
        return (runGeneration(a1, u34, a2, v1))
    end

    if u24[u34] ~= nil then
        return u24[u34]
    end

    local u52 = u34
    local captureService = v1.captureService

    if not captureService then
        captureService = game:GetService("CaptureService")
    end

    local u61 = v1.pollIntervalSeconds or 1
    local u63 = v1.maxPollAttempts or 30
    local v2 = Promise.new(function(a1_2, a2_2, a3)
        -- Line: 110
        -- upvalues: a2 (val), captureService (val), a1 (val), log (upval), u52 (val), isStudio (upval), u63 (val)
        -- upvalues: u61 (val), FFlagMomentTextGenerationFilteredSignal (upval)
        -- upvalues: GetFFlagEnableMomentTextGeneration (upval)
        local u5 = task.spawn(function()
            -- Line: 111
            -- upvalues: a2 (upval), captureService (upval), a1 (upval), log (upval), u52 (upval), isStudio (upval)
            -- upvalues: a1_2 (val), u63 (upval), u61 (upval), FFlagMomentTextGenerationFilteredSignal (upval)
            local success, err, u91 = pcall(function()
                -- Line: 112
                -- upvalues: a2 (upval), captureService (upval), a1 (upval)
                if a2 ~= nil then
                    return captureService:GenerateMomentTextAsync(a1, a2)
                end

                return captureService:GenerateMomentTextAsync(a1)
            end)

            if success then
                local v1

                if err ~= nil then
                    local success_2, err_3 = pcall(function() -- Line: 96; upvalues: err (val)
                        return err.Name
                    end)
                    v1 = if not success_2 then nil else if typeof(err_3) ~= "string" then nil else err_3
                else
                    v1 = nil
                end

                if v1 == "Success" and typeof(u91) == "string" and #u91 ~= 0 then
                    local err_4, success_3, success_4, v2, v3, v4
                    log("generation started for %s", u52)

                    v1 = u63

                    for i = 1, v1 do
                        task.wait(u61)

                        success_3, err_2, v3, v4 = pcall(function()
                            -- Line: 141
                            -- upvalues: captureService (upval), u91 (val)
                            return captureService:CheckMomentTextStatusAsync(u91)
                        end)

                        if success_3 then
                            if err_2 ~= nil then
                                success_4, err_4 = pcall(function() -- Line: 96; upvalues: err_2 (val)
                                    return err_2.Name
                                end)
                                v2 = if not success_4 then
                                    nil
                                else
                                    if typeof(err_4) ~= "string" then nil else err_4
                            else
                                v2 = nil
                            end

                            if v2 == "Success" then
                                log("generation succeeded for %s", u52)
                                a1_2({summary = v3, description = v4, generationToken = u91})

                                return
                            end

                            if FFlagMomentTextGenerationFilteredSignal and v2 == "Filtered" then
                                a1_2({error = "CONTENT_FILTERED"})
                                return
                            end

                            if v2 == "Failed" then
                                a1_2({error = "GENERATION_FAILED"})
                                return
                            end
                        end
                    end

                    a1_2({error = "TIMEOUT"})

                    return
                end
            end

            if not success then
                log("generation start failed for %s", u52)
            end

            if isStudio() then
                a1_2({
                    summary = "insane save",
                    description = "no way i pulled this off — clutch save on the last second, everyone was screaming lol",
                })
                return
            end

            a1_2({error = "REQUEST_FAILED"})
        end)

        if GetFFlagEnableMomentTextGeneration() then
            a3(function() -- Line: 171; upvalues: log (upval), u52 (upval), u5 (val)
                log("generation cancelled for %s", u52)
                task.cancel(u5)
            end)
        end
    end)
    u24[u34] = v2

    v2:andThen(
        function(a1) -- Line: 216; upvalues: u24 (upval), u34 (ref); types: a1: table
            if a1 == nil or a1.error ~= nil then
                u24[u34] = nil
            end
        end,
        function() -- Line: 220; upvalues: u24 (upval), u34 (ref)
            u24[u34] = nil
        end
    )

    if GetFFlagEnableMomentTextGeneration() then
        v2:finally(function(a1) -- Line: 228; upvalues: Promise (upval), u24 (upval), u34 (ref)
            if a1 == Promise.Status.Cancelled then
                u24[u34] = nil
            end
        end)
    end

    return v2
end