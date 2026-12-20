-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.getMessageFadeSequence
-- Decompile time: 2.41 ms

return function(a1, a2, a3) -- Line: 3; types: a1: number, a2: number, a3: number
    if a2 <= 0 then
        return NumberSequence.new(0)
    end

    local v1 = math.clamp(a3, 0, 1)
    local v2 = math.clamp(a1 / a2, 0, 1)

    if v1 ~= 0 and v2 ~= 0 then
        if v2 == 1 then
            return NumberSequence.new(v1)
        end

        if v2 <= 0.001 then
            return NumberSequence.new({
                NumberSequenceKeypoint.new(0, v1),
                NumberSequenceKeypoint.new(v2, 0),
                (NumberSequenceKeypoint.new(1, 0)),
            })
        end

        return NumberSequence.new({
            NumberSequenceKeypoint.new(0, v1),
            NumberSequenceKeypoint.new(v2 - 0.001, v1),
            NumberSequenceKeypoint.new(v2, 0),
            (NumberSequenceKeypoint.new(1, 0)),
        })
    end

    return NumberSequence.new(0)
end