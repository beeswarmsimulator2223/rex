-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRowLookup
-- Decompile time: 3.06 ms

local function isInVisibleWindow(a1, a2) -- Line: 24; types: a1: userdata, a2: userdata
    local Parent = a1
    local v1 = a2

    while Parent ~= nil do
        if Parent == v1 then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    if v1.AbsoluteWindowSize.Y <= 0 then
        return true
    end

    local Y = v1.AbsolutePosition.Y
    local v2 = Y + v1.AbsoluteWindowSize.Y
    local Y_2 = v3.AbsolutePosition.Y
    local v4 = false

    if Y < Y_2 + (math.max(v3.AbsoluteSize.Y, 1)) then
        v4 = Y_2 < v2
    end

    return v4
end

return table.freeze({
    findVisibleRow = function(a1, a2) -- Line: 47; upvalues: isInVisibleWindow (val); types: a1: userdata, a2: string
        local Attribute
        local v1, v2 = a2, a1

        for i, j in a1:GetDescendants() do
            if j:IsA("GuiObject") then
                Attribute = j:GetAttribute("ConversationId")

                if (if type(Attribute) ~= "string" then nil else Attribute) == v1
                    and isInVisibleWindow(j, v2) then
                    return j
                end
            end
        end

        return nil
    end,
    getConversationId = function(a1) -- Line: 12; types: a1: userdata
        local Attribute = a1:GetAttribute("ConversationId")

        if type(Attribute) == "string" then
            return Attribute
        end

        return nil
    end,
    mark = function(a1, a2) -- Line: 8; types: a1: userdata, a2: string?
        a1:SetAttribute("ConversationId", a2)
    end,
    onConversationChanged = function(a1, a2) -- Line: 17; types: a1: userdata, a2: function
        local u9 = (a1:GetAttributeChangedSignal("ConversationId")):Connect(a2)
        return function() -- Line: 19; upvalues: u9 (val)
            u9:Disconnect()
        end
    end,
})