-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileTemplateSection.useSectionTemplate
-- Decompile time: 5.33 ms

local HttpService = game:GetService("HttpService")
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

require(Parent.SduiCoreSystem)

local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SharedFlags = require(Parent.SharedFlags)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)

require(script.Parent.Types)

local useComponentConfig = SduiSharedUtilities.useComponentConfig
local FFlagSduiReleaseSearchResultsPageState = SharedFlags.FFlagSduiReleaseSearchResultsPageState

return function(a1)
    -- Line: 30
    -- upvalues: useProfileWrapperContext (val), HttpService (val), React (val), SduiSharedUtilities (val), Cryo (val)
    -- upvalues: FFlagSduiReleaseSearchResultsPageState (val), useComponentConfig (val)
    -- types: a1: table
    local section = a1.section
    local robloxComponentType = a1.robloxComponentType
    local inputData = a1.inputData
    local v1 = useProfileWrapperContext()
    local profileId = v1.profileId
    local u13 = ("ProfileTemplateSection-%*-%*"):format(section, v1.profileSessionId or profileId)
    local u19 = if not inputData then nil else HttpService:JSONEncode(inputData)
    local v2 = {u13, section, robloxComponentType, u19, profileId}
    local u34 = React.useMemo(
        function()
            -- Line: 40
            -- upvalues: u19 (val), SduiSharedUtilities (upval), u13 (val), robloxComponentType (val), section (val)
            -- upvalues: Cryo (upval), HttpService (upval), profileId (val)
            if not u19 then
                return nil
            end

            local v1 = SduiSharedUtilities.createTemplateApiRequestConfig({
                surfaceKey = "UserProfile",
                configKey = u13,
                loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer("UserProfile"),
                pageEntries = {
                    {
                        robloxComponentType = robloxComponentType,
                        identifier = section,
                        componentInputData = Cryo.Dictionary.join(
                            HttpService:JSONDecode(u19),
                            {profile_user_id = profileId}
                        ),
                    },
                },
            })

            if v1 then
                v1.concurrencyPolicy = SduiSharedUtilities.SduiRequestConcurrencyPolicy.LatestWins
            end

            return v1
        end,
        v2
    )
    local u38 = React.useRef(false)
    local v3 = {u34}

    React.useEffect(
        function() -- Line: 67; upvalues: u34 (val), SduiSharedUtilities (upval), u38 (val)
            if not u34 then
                return
            end

            SduiSharedUtilities.getSduiApiStore().fetchIfNeeded(u34, u38.current)

            u38.current = true
        end,
        v3
    )

    v3 = {u13}
    React.useEffect(
        function()
            -- Line: 76
            -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), SduiSharedUtilities (upval), u13 (val)
            return function()
                -- Line: 77
                -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), SduiSharedUtilities (upval), u13 (upval)
                if FFlagSduiReleaseSearchResultsPageState then
                    SduiSharedUtilities.getSduiApiStore().releaseConfigKey(u13)
                end
            end
        end,
        v3
    )

    return (useComponentConfig(u13)), u13
end