-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.fetchBuildInspirationSduiPage
-- Decompile time: 2.31 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local BuildInspirationSession = require(script.Parent.BuildInspirationSession)

return function(a1, a2, a3)
    -- Line: 35
    -- upvalues: getSduiApiStore (val), BuildInspirationSession (val), SduiResponseType (val), AppPage (val)
    -- upvalues: SduiApiStorePostConfigContentType (val)
    -- types: a1: table, a3: boolean?
    local v1
    local configKey = a1.configKey
    local u5 = getSduiApiStore()
    _, v1 = u5.getData(configKey)

    if a1.ownsSession then
        if a3 then
            if not u5.isInFlight(configKey) then
                BuildInspirationSession:Refresh()
            end
        elseif v1 and not u5.isInFlight(configKey) then
            BuildInspirationSession:Refresh()
        end
    end

    return u5.fetchIfNeeded(
        {
            responseType = SduiResponseType.Protobuf,
            url = a1.url,
            surfaceKey = AppPage.Build,
            configKey = configKey,
            loadTimer = a2,
            apiProto = a1.responseProto,
            postConfig = {
                contentType = SduiApiStorePostConfigContentType.Proto,
                protoMessage = a1.requestProto,
                body = a1.buildBody(BuildInspirationSession:Get()),
            },
            buildRefreshUrl = if not a1.ownsSession then
                nil
            else
                function() -- Line: 71; upvalues: u5 (val), configKey (val), BuildInspirationSession (upval), a1 (val)
                    if not u5.isInFlight(configKey) then
                        BuildInspirationSession:Refresh()
                    end

                    return a1.url
                end,
            buildRefreshPostBody = function() -- Line: 50; upvalues: a1 (val), BuildInspirationSession (upval)
                return (a1.buildBody(BuildInspirationSession:Get()))
            end,
        },
        a3
    )
end