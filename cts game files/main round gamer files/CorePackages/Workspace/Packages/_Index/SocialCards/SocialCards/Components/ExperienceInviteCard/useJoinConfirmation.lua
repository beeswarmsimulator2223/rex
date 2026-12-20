-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.useJoinConfirmation
-- Decompile time: 2.34 ms

local Parent = script.Parent
local Parent_2 = (Parent:FindFirstAncestor("SocialCards")).Parent
local React = require(Parent_2.React)

require(Parent.InviteTypes)

local JoinConfirmationDialog = require(Parent.JoinConfirmationDialog)
local willLeaveCurrentExperience = require(Parent.willLeaveCurrentExperience)

return function(a1, a2)
    -- Line: 18
    -- upvalues: React (val), willLeaveCurrentExperience (val), JoinConfirmationDialog (val)
    -- types: a1: function?
    local u7 = ("%*:%*"):format(a2.universeId, a2.actorId)
    local v1, u12 = React.useState(nil)
    local u16 = React.useRef(false)
    local v2 = {u7}
    local v3 = React.useCallback(
        function() -- Line: 24; upvalues: u16 (val), u12 (val), u7 (val)
            u16.current = false
            u12(u7)
        end,
        v2
    )
    local v4 = React.useCallback(
        function() -- Line: 28; upvalues: u12 (val)
            u12(nil)
        end,
        {}
    )
    local v5 = {a1}
    v2 = React.useCallback(
        function() -- Line: 31; upvalues: u16 (val), a1 (val), u12 (val)
            if not u16.current and a1 ~= nil then
                u16.current = true
                u12(nil)
                a1()
            end
        end,
        v5
    )
    local v6 = {a1}

    React.useEffect(
        function() -- Line: 42; upvalues: a1 (val), u12 (val)
            if a1 == nil then
                u12(nil)
            end
        end,
        v6
    )

    v6 = {u7}
    React.useEffect(
        function() -- Line: 47; upvalues: u12 (val)
            u12(nil)
        end,
        v6
    )

    if a1 ~= nil and willLeaveCurrentExperience() then
        local v7 = {onJoin = v3}
        v7.dialog = if v1 ~= u7 then
            nil
        else
            React.createElement(
                JoinConfirmationDialog,
                {
                    isSameExperience = (string.format("%d", game.GameId)) == a2.universeId,
                    onConfirm = v2,
                    onCancel = v4,
                }
            )

        return v7
    end

    return {onJoin = a1}
end