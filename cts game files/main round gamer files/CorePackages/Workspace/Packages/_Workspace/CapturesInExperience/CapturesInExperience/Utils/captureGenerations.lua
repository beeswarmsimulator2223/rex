-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.captureGenerations
-- Decompile time: 2.52 ms

local Parent_2 = script.Parent.Parent
local Constants = require(Parent_2.Constants)
local u6 = 0
local u7 = nil
local u8 = nil
local u9 = {}
local u10 = {}

local function dropLapsed(a1) -- Line: 27; upvalues: Constants (val); types: a1: table
    while #a1 > 0 do
        if not (Constants.CaptureSaveTimeout < os.clock() - a1[1].expectedAt) then
            break
        end

        table.remove(a1, 1)
    end
end

local function expectSave(a1, a2) -- Line: 33; upvalues: dropLapsed (val); types: a1: table, a2: number?
    dropLapsed(a1)

    table.insert(
        a1,
        {captureGeneration = a2, expectedAt = os.clock()}
    )
end

return {
    startScreenshot = function() -- Line: 43; upvalues: u6 (ref), u7 (ref), u9 (val), dropLapsed (val)
        u6 = u6 + 1
        u7 = u6
        local v1 = u6

        dropLapsed(u9)

        table.insert(
            u9,
            {captureGeneration = v1, expectedAt = os.clock()}
        )

        return u6
    end,
    getLatestScreenshot = function() -- Line: 49; upvalues: u7 (ref)
        return u7
    end,
    startRecording = function() -- Line: 52; upvalues: u6 (ref), u8 (ref)
        u6 = u6 + 1
        u8 = u6

        return u6
    end,
    endRecording = function() -- Line: 60; upvalues: u8 (ref), u10 (val), dropLapsed (val)
        local v1 = u8
        u8 = nil

        dropLapsed(u10)

        table.insert(
            u10,
            {captureGeneration = v1, expectedAt = os.clock()}
        )

        return v1
    end,
    takeExpectedSave = function(a1) -- Line: 66; upvalues: u10 (val), u9 (val), dropLapsed (val); types: a1: boolean
        local v1
        dropLapsed(if not a1 then u9 else u10)

        local v2 = table.remove(v1, 1)

        if v2 then
            return v2.captureGeneration
        end

        return nil
    end,
}