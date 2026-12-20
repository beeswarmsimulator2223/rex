-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.Adornees.byUserId
-- Decompile time: 2.46 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local ExpChatShared = require(Parent.ExpChatShared)
local Actions = ExpChat.Actions
local AdorneeAdded = require(Actions.AdorneeAdded)
local PlayerRemoved = ExpChatShared.Actions.PlayerRemoved
local HumanoidDied = require(Actions.HumanoidDied)

local function findFirstChildByNameAndClass(a1, a2, a3) -- Line: 16; types: a1: userdata, a2: string, a3: string
    for i, v in ipairs(a1:GetChildren()) do
        if v.Name == a2 and v:IsA(a3) then
            return v
        end
    end

    return nil
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[AdorneeAdded.name] = function(a1, a2)
    -- Line: 27
    -- upvalues: findFirstChildByNameAndClass (val), Dictionary (val)
    -- types: a1: table
    return Dictionary.join(
        a1,
        {
            [a2.userId] = if a2.humanoid.Health ~= 0 then
                a2.character
            else
                (findFirstChildByNameAndClass(a2.character, "Head", "BasePart")),
        }
    )
end

v1[HumanoidDied.name] = function(a1, a2)
    -- Line: 36
    -- upvalues: findFirstChildByNameAndClass (val), Dictionary (val)
    -- types: a1: table
    local v1 = a1[a2.userId]
    local v2 = nil

    if v1 then
        v2 = findFirstChildByNameAndClass(v1, "Head", "BasePart") or v1
    end

    return Dictionary.join(
        a1,
        {[a2.userId] = v2}
    )
end

v1[PlayerRemoved.name] = function(a1, a2) -- Line: 48; upvalues: Dictionary (val); types: a1: table
    return Dictionary.removeKey(a1, a2.userId)
end

return createReducer(
    {},
    v1
)