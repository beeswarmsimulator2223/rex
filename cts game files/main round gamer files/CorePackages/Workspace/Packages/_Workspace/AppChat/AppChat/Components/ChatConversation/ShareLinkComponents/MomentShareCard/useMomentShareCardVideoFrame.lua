-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.useMomentShareCardVideoFrame
-- Decompile time: 1.66 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local sampleMomentShareCardVideoFrame = require(script.Parent.sampleMomentShareCardVideoFrame)

return function(a1) -- Line: 8; upvalues: React (val), sampleMomentShareCardVideoFrame (val); types: a1: userdata?
    local v1, u5 = React.useState(function() -- Line: 9
        return nil
    end)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 13; upvalues: u5 (val), a1 (val), sampleMomentShareCardVideoFrame (upval)
            u5(nil)

            if a1 == nil then
                return
            end

            local u4 = false
            task.spawn(function()
                -- Line: 20
                -- upvalues: sampleMomentShareCardVideoFrame (upval), a1 (upval), u4 (ref), u5 (upval)
                local v1 = sampleMomentShareCardVideoFrame(a1)

                if not u4 and v1 ~= nil then
                    u5(v1)
                end
            end)

            return function() -- Line: 27; upvalues: u4 (ref)
                u4 = true
            end
        end,
        v2
    )

    return v1
end