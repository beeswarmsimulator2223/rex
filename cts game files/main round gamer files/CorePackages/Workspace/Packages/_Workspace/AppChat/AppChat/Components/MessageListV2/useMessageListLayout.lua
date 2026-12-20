-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.useMessageListLayout
-- Decompile time: 2.55 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local ViewRecycler = require(Parent.ViewRecycler)
local FIntAppChatMessageListV2EstimatedRowHeight = require(AppChat.Flags.FIntAppChatMessageListV2EstimatedRowHeight)
local u18 = table.freeze({accepted = false, geometryChanged = false})

local function rejectEmptyMeasurements(a1, a2) -- Line: 14; upvalues: u18 (val); types: a2: function
    local v1 = table.clone(a1)

    function v1.updateItemMeasurement(a1_2) -- Line: 16; upvalues: u18 (upval), a1 (val), a2 (val)
        if a1_2.length <= 0 then
            return u18
        end

        local v1 = a1.updateItemMeasurement(a1_2)
        a2()

        return v1
    end

    return v1
end

return function(a1)
    -- Line: 29
    -- upvalues: React (val), ViewRecycler (val), FIntAppChatMessageListV2EstimatedRowHeight (val), u18 (val)
    -- types: a1: function?
    local u4 = React.useRef(a1)
    u4.current = a1
    local u8 = React.useState(function()
        -- Line: 32
        -- upvalues: ViewRecycler (upval), FIntAppChatMessageListV2EstimatedRowHeight (upval), u4 (val), u18 (upval)
        local u0 = false
        local u6 = ViewRecycler.Layout.measured({estimatedItemLength = FIntAppChatMessageListV2EstimatedRowHeight})

        local function u7() -- Line: 38; upvalues: u0 (ref), u4 (upval)
            if u0 then
                return
            end

            u0 = true
            task.defer(function() -- Line: 45; upvalues: u4 (upval)
                local current = u4.current

                if current ~= nil then
                    current()
                end
            end)
        end

        local v1 = table.clone(u6)

        function v1.updateItemMeasurement(a1) -- Line: 16; upvalues: u18 (upval), u6 (val), u7 (val)
            if a1.length <= 0 then
                return u18
            end

            local v1 = u6.updateItemMeasurement(a1)
            u7()

            return v1
        end

        return v1
    end)
    local v1 = {u8}

    React.useEffect(
        function() -- Line: 54; upvalues: u4 (val), u8 (val)
            return function() -- Line: 55; upvalues: u4 (upval), u8 (upval)
                u4.current = nil
                u8.destroy()
            end
        end,
        v1
    )

    return u8
end