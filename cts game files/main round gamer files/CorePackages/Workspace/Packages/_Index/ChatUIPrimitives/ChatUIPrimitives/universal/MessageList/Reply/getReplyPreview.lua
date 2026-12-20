-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Reply.getReplyPreview
-- Decompile time: 1.42 ms

require(script.Parent.Parent.projectMessageEnvelope)

local function getReference(a1) -- Line: 4
    local repliesTo = a1.repliesTo

    if repliesTo ~= nil then
        return repliesTo[1]
    end

    return nil
end

return {
    getReplyText = function(a1) -- Line: 11
        local repliesTo = a1.repliesTo
        local v1 = if repliesTo == nil then nil else repliesTo[1]
        local preview = if v1 == nil then nil else v1.preview

        if preview ~= nil and preview.fallbackText ~= "" then
            return preview.fallbackText
        end

        return nil
    end,
    getReplyLabel = function(a1) -- Line: 21
        local repliesTo = a1.repliesTo
        local v1 = if repliesTo == nil then nil else repliesTo[1]

        if v1 ~= nil then
            local repliesTo_2 = a1.repliesTo
            local v2 = if repliesTo_2 == nil then nil else repliesTo_2[1]
            local preview = if v2 == nil then nil else v2.preview

            if (if preview == nil then
                nil
            else
                if preview.fallbackText ~= "" then preview.fallbackText else nil)
                ~= nil then
                local label = v1.label

                if label ~= nil and label ~= "" then
                    return label
                end

                return nil
            end
        end

        return nil
    end,
}