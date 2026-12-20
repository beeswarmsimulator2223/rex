-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChannelBar.UI.ChannelTab.useTabImpression
-- Decompile time: 2.93 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local ExpChatShared = require(Parent.ExpChatShared)
local Cryo = require(Parent.Cryo)
local FFlagGlobalTextChatAddPlaySessionField = require(ExpChat.Flags.FFlagGlobalTextChatAddPlaySessionField)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local Analytics = ExpChatShared.Analytics
local u36 = Cryo.List.join(
    Analytics.DefaultStandardizedFields,
    {Enum.TelemetryStandardizedField.AddPlaceInstanceId},
    if not FFlagGlobalTextChatAddPlaySessionField then
        {}
    else
        {Enum.TelemetryStandardizedField.AddPlaySessionId}
)

return function(a1)
    -- Line: 32
    -- upvalues: React (val), Analytics (val), FFlagExpChatGlobalTabDefault (val), u36 (val)
    -- types: a1: table
    local u2 = a1.tabType or "Unknown"
    local u5 = if not a1.hasUnreadMessages then 0 else 1
    local useEffect = React.useEffect
    local v1 = {}
    local enabled = a1.enabled
    local name = a1.name
    local index = a1.index
    local inOverflow = a1.inOverflow
    local visible = a1.visible
    local isSelected = if not FFlagExpChatGlobalTabDefault then nil else a1.isSelected
    v1[1] = enabled
    v1[2] = name
    v1[3] = u2
    v1[4] = index
    v1[5] = inOverflow
    v1[6] = visible
    v1[7] = u5
    v1[8] = isSelected

    useEffect(
        function()
            -- Line: 37
            -- upvalues: a1 (val), Analytics (upval), u2 (val), u5 (val), FFlagExpChatGlobalTabDefault (upval)
            -- upvalues: u36 (upval)
            if not a1.enabled then
                return
            end

            local v1 = Analytics
            local ExpChatTabImpressionConfig = Analytics.ExpChatTabImpressionConfig
            local v2 = {
                name = a1.name,
                type = u2,
                index = a1.index,
                in_overflow = a1.inOverflow,
                visible = a1.visible,
                badge_count = u5,
            }
            v2.is_selected = if not FFlagExpChatGlobalTabDefault then nil else a1.isSelected == true

            v1:TelemetryLogEvent(ExpChatTabImpressionConfig, v2, u36)
        end,
        v1
    )
end