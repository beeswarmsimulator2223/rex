-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.voiceCatalog
-- Decompile time: 2.43 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local GetFIntMomentsTTSDefaultVoiceId = require(MomentsCreation.Flags.GetFIntMomentsTTSDefaultVoiceId)
local u9 = {
    {id = 9, name = "Retro voice #1", language = "English", gender = "male"},
    {id = 10, name = "Retro voice #2", language = "English", gender = "male"},
    {id = 1, name = "British male", language = "English (UK)", gender = "male"},
    {id = 2, name = "British female", language = "English (UK)", gender = "female"},
    {id = 3, name = "United States male #1", language = "English (US)", gender = "male"},
    {id = 4, name = "United States female #1", language = "English (US)", gender = "female"},
    {id = 5, name = "United States male #2", language = "English (US)", gender = "male"},
    {id = 6, name = "United States female #2", language = "English (US)", gender = "female"},
    {id = 7, name = "Australian male", language = "English (AU)", gender = "male"},
    {id = 8, name = "Australian female", language = "English (AU)", gender = "female"},
    {id = 11, name = "Host voice", language = "English", gender = "female"},
    {id = 101, name = "Spanish male", language = "Spanish", gender = "male"},
    {id = 102, name = "Spanish female", language = "Spanish", gender = "female"},
    {id = 201, name = "German male", language = "German", gender = "male"},
    {id = 202, name = "German female", language = "German", gender = "female"},
    {id = 301, name = "Italian male", language = "Italian", gender = "male"},
    {id = 302, name = "Italian female", language = "Italian", gender = "female"},
    {id = 401, name = "French male", language = "French", gender = "male"},
    {id = 402, name = "French female", language = "French", gender = "female"},
}
local u29 = {}

for i, j in u9 do
    u29[j.id] = j
end

local u40 = {}

function u40.getDefaultVoiceId() -- Line: 53; upvalues: GetFIntMomentsTTSDefaultVoiceId (val)
    return GetFIntMomentsTTSDefaultVoiceId()
end

function u40.getVoiceById(a1) -- Line: 57; upvalues: u29 (val); types: a1: number
    return u29[a1]
end

function u40.getOrderedVoices() -- Line: 62; upvalues: u40 (val), u29 (val), u9 (val)
    local v1 = u40.getDefaultVoiceId()
    local v2 = {}
    local v3 = u29[v1]

    if v3 ~= nil then
        table.insert(v2, v3)
    end

    for i, j in u9 do
        if j.id ~= v1 then
            table.insert(v2, j)
        end
    end

    return v2
end

return u40