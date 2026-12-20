-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleMessageLog
-- Decompile time: 3.81 ms

local v1
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local Components = script.Parent.Parent.Parent.Components
local InfoBanner = require(Components.InfoBanner)
local VirtualList = require(Components.VirtualList)
local Constants = require(script.Parent.Parent.Parent.Constants)
local CollapsibleSection = require(script.Parent.CollapsibleSection)
local MainViewRemoteOperationsPanel = require(script.Parent.MainViewRemoteOperationsPanel)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleAccess = require(script.Parent.VoiceDebugRoleAccess)
local VoiceDebugRoleLabels = require(script.Parent.VoiceDebugRoleLabels)
local VoiceDebugRoleLogRow = require(script.Parent.VoiceDebugRoleLogRow)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local u68 = {[VoiceDebugRoleConstants.EventName.VoiceSetupFailed] = true}

return function(a1)
    -- Line: 37
    -- upvalues: ShouldShowVoiceDebugRoleViews (val), MainViewRemoteOperationsPanel (val), VoiceDebugRoleAccess (val)
    -- upvalues: VoiceDebugViewerRole (val), VoiceDebugRoleLabels (val), VoiceDebugRoleConstants (val), Roact (val)
    -- upvalues: CollapsibleSection (val), InfoBanner (val), VirtualList (val), VoiceDebugRoleLogRow (val), u68 (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    local v1

    if not ShouldShowVoiceDebugRoleViews() then
        return nil
    end

    local remoteOperations = a1.remoteOperations or {}
    local viewerRole = a1.viewerRole
    local v2 = MainViewRemoteOperationsPanel._mergeChronologically(
        remoteOperations.sent or {},
        remoteOperations.received or {}
    )
    local v3 = {}
    local v4 = {}

    for i = #v2, 1, -1 do
        v1 = v2[i]
        v4[#v4 + 1] = v1.name

        if VoiceDebugRoleAccess.canSeeEvent(viewerRole, v1.name) then
            v3[#v3 + 1] = v1
        end
    end

    local v5 = false

    if viewerRole == VoiceDebugViewerRole.Player then
        v5 = VoiceDebugRoleLabels.isReconnecting(v4)
    end

    local v6 = false

    if remoteOperations.sent ~= nil then
        v6 = remoteOperations.receivedCaptureEnabled ~= true
    end

    local MessageCaptureOffBanner = if not v6 then
        if not v5 then nil else VoiceDebugRoleConstants.Text.ReconnectingBanner
    else
        VoiceDebugRoleConstants.Text.MessageCaptureOffBanner
    local LOG_ROW_HEIGHT = VoiceDebugRoleConstants.LOG_ROW_HEIGHT

    return Roact.createElement(
        CollapsibleSection,
        {
            title = VoiceDebugRoleConstants.Text.MessageLogTitle,
            layoutOrder = v7.layoutOrder,
        },
        {
            Banner = if not MessageCaptureOffBanner then
                nil
            else
                Roact.createElement(
                    InfoBanner,
                    {layoutOrder = 1, text = MessageCaptureOffBanner}
                ),
            List = Roact.createElement(
                VirtualList,
                {
                    layoutOrder = 2,
                    items = v3,
                    rowHeight = LOG_ROW_HEIGHT,
                    renderItem = function(a1, a2)
                        -- Line: 88
                        -- upvalues: Roact (upval), VoiceDebugRoleLogRow (upval), VoiceDebugRoleLabels (upval)
                        -- upvalues: viewerRole (val), u68 (upval), Constants (upval)
                        return Roact.createElement(
                            VoiceDebugRoleLogRow,
                            {
                                text = VoiceDebugRoleLabels.labelForEvent(viewerRole, a1.name),
                                textColor = if not u68[a1.name] then nil else Constants.Color.ErrorRed,
                                layoutOrder = a2,
                            }
                        )
                    end,
                    size = UDim2.new(1, 0, 0, if not (#v3 > 0) then LOG_ROW_HEIGHT * VoiceDebugRoleConstants.EMPTY_LIST_ROW_COUNT else math.min(#v3 * LOG_ROW_HEIGHT, VoiceDebugRoleConstants.MAX_MESSAGE_LOG_HEIGHT)),
                    emptyText = VoiceDebugRoleConstants.Text.NoMessagesYet,
                }
            ),
        }
    )
end