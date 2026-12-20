-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Reducers.EmotesPage
-- Decompile time: 2.49 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local EmotesChanged = require(Actions.EmotesChanged)
local EquippedEmotesChanged = require(Actions.EquippedEmotesChanged)
local NumberEmotesLoadedChanged = require(Actions.NumberEmotesLoadedChanged)

local function createCurrentEmotes(a1, a2) -- Line: 24
    local Name, Slot
    local v1 = {}

    for i, v in ipairs(a2) do
        Slot = v.Slot
        Name = v.Name

        if Slot and Name and a1[Name] then
            v1[Slot] = Name
        end
    end

    return v1
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[EmotesChanged.name] = function(a1, a2) -- Line: 42; upvalues: Cryo (val), createCurrentEmotes (val)
    return Cryo.Dictionary.join(
        a1,
        {
            emotesInfo = a2.emotes,
            currentEmotes = createCurrentEmotes(a2.emotes, a1.equippedEmotes),
        }
    )
end

v1[EquippedEmotesChanged.name] = function(a1, a2) -- Line: 49; upvalues: Cryo (val), createCurrentEmotes (val)
    return Cryo.Dictionary.join(
        a1,
        {
            equippedEmotes = a2.equippedEmotes,
            currentEmotes = createCurrentEmotes(a1.emotesInfo, a2.equippedEmotes),
        }
    )
end

v1[NumberEmotesLoadedChanged.name] = function(a1, a2) -- Line: 56; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {numberEmotesLoaded = a2.numberEmotesLoaded}
    )
end

return createReducer(
    {numberEmotesLoaded = -1, emotesInfo = {}, equippedEmotes = {}, currentEmotes = {}},
    v1
)