-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Utils.mapProfileCTAToRowCTA
-- Decompile time: 2.07 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local ButtonTypes = require(Parent.UserList).Enums.ButtonTypes

require(SocialTabsPage.Common.Types)

local FFlagUserListActionsV2 = (require(Parent.SharedFlags)).FFlagUserListActionsV2

local function u19() -- Line: 15
end

local u20 = {
    JoinExperience = ButtonTypes.Join,
    Chat = ButtonTypes.Chat,
    AddFriend = ButtonTypes.Add,
    AcceptFriendRequest = ButtonTypes.Accept,
    PendingFriendRequest = ButtonTypes.Pending,
}

return function(a1, a2, a3)
    -- Line: 25
    -- upvalues: u20 (val), ButtonTypes (val), FFlagUserListActionsV2 (val), u19 (val)
    -- types: a3: string
    if a1 and a1.buttons then
        local u19_2, v1, v2

        for i, j in a1.buttons do
            v2 = u20[j.type]

            if v2 then
                u19_2 = a2[v2]
                v1 = if v2 ~= ButtonTypes.Pending then nil else true

                if FFlagUserListActionsV2 and j.disabledReason ~= nil then
                    v1 = true
                end

                return {
                    type = v2,
                    onActivated = if not u19_2 then
                        u19
                    else
                        function() -- Line: 45; upvalues: u19_2 (val), a3 (val)
                            u19_2(a3)
                        end,
                    isDisabled = v1,
                    disabledReason = j.disabledReason,
                }
            end
        end

        return nil
    end

    return nil
end