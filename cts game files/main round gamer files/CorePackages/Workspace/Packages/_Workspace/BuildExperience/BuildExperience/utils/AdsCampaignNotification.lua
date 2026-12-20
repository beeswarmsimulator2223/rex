-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.AdsCampaignNotification
-- Decompile time: 2.33 ms

local HttpService = game:GetService("HttpService")

local function getDeepLink(a1) -- Line: 6
    if typeof(a1) == "table"
        and typeof(a1.type) == "string"
        and string.lower(a1.type) == "ads" then
        local universeId = a1.universeId
        local v1 = if typeof(universeId) == "number" then
            tonumber(universeId)
        else
            if typeof(universeId) ~= "string" then nil else tonumber(universeId)

        if v1 ~= nil and not (v1 <= 0) and v1 % 1 == 0 then
            return (("roblox://navigation/build?universeId=%*&type=ads"):format(v1))
        end

        return nil
    end

    return nil
end

return {
    NotificationType = "BuildAdsCampaign",
    EventName = "BuildAdsCampaign",
    getDeepLink = getDeepLink,
    connect = function(a1, a2, a3)
        -- Line: 18
        -- upvalues: HttpService (val), getDeepLink (val)
        -- types: a2: function, a3: function
        return a1:RegisterCallback(
            a1.ToastEvents.UserAction,
            "BuildAdsCampaign",
            function(a1) -- Line: 22; upvalues: HttpService (upval), getDeepLink (upval), a3 (val), a2 (val)
                if typeof(a1) == "table"
                    and a1.userActionType == "click"
                    and typeof(a1.visualItem) == "table"
                    and a1.visualItem.eventName == "BuildAdsCampaign"
                    and typeof(a1.visualItem.actionEventParams) == "string"
                    and typeof(a1.notificationData) == "table"
                    and typeof(a1.notificationData.id) == "string" then
                    local success, err = pcall(HttpService.JSONDecode, HttpService, a1.visualItem.actionEventParams)
                    local v1 = if not success then nil else getDeepLink(err)

                    if v1 ~= nil then
                        a3(a1.notificationData.id)
                        a2(v1)
                    end
                end
            end
        )
    end,
}