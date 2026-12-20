-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.actionFactories
-- Decompile time: 2.80 ms

local v1, v2
local JoinExperienceAction = require(script.Parent.JoinExperienceAction)
local PlayExperienceAction = require(script.Parent.PlayExperienceAction)
local ChatAction = require(script.Parent.ChatAction)
local ViewProfileAction = require(script.Parent.ViewProfileAction)
local UnlockExperienceAction = require(script.Parent.UnlockExperienceAction)

require(script.Parent.Types)

local v3 = {}
local v4 = {
    JoinExperienceAction,
    PlayExperienceAction,
    ChatAction,
    ViewProfileAction,
    UnlockExperienceAction,
}
local v5 = nil
local v6 = nil

for i, j in v4, v5, v6 do
    v1 = nil
    v2 = nil

    for k, n in j, v1, v2 do
        assert(v3[k] == nil, "Duplicate GameJoinCard action key: " .. (tostring(k)))

        v3[k] = n
    end
end

return v3