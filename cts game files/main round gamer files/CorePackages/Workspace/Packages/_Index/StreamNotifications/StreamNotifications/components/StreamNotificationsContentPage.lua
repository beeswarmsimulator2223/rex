-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.components.StreamNotificationsContentPage
-- Decompile time: 8.83 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local ContentPageConstants = require(StreamNotifications.ContentPage.ContentPageConstants)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local ConfigKey = ContentPageConstants.ConfigKey

return function(a1)
    -- Line: 23
    -- upvalues: usePageScopeRef (val), ConfigKey (val), SignalsReact (val), getSduiApiStore (val)
    -- upvalues: ContentPageConstants (val), React (val), SduiFeatureEntryPoint (val)
    -- types: a1: table
    usePageScopeRef(ConfigKey)

    local v1 = SignalsReact.useSignalState(getSduiApiStore().getData(ConfigKey).data)
    local v2 = {}

    if v1 then
        for i, j in v1 do
            if j.identifier
                and j.identifier ~= ""
                and j.identifier ~= ContentPageConstants.FeedEntryIdentifier
                and j.config then
                table.insert(v2, j)
            end
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 43
            return a1.identifier < a2.identifier
        end
    )

    local v3 = {}

    for k, n in v2 do
        v3[n.identifier] = (React.createElement(
            SduiFeatureEntryPoint,
            {
                shouldDisplayLoading = false,
                shouldDisplayError = false,
                configKey = ConfigKey,
                identifier = n.identifier,
                appPage = ConfigKey,
                LayoutOrder = k,
            }
        ))
    end

    if not (#v2 > 0) then
        return nil
    end

    v3.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.LayoutOrder,
            Position = a1.Position,
        },
        v3
    )
end