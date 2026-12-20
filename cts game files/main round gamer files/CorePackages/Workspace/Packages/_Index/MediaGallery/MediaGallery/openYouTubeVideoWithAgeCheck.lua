-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.openYouTubeVideoWithAgeCheck
-- Decompile time: 1.82 ms

local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("MediaGallery").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: HttpService (val), GuiService (val), getAppFeaturePolicies (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val)
    -- types: a1: string, a2: string?, a3: function, a4: function?
    if a1 and #a1 ~= 0 then
        local function doOpen()
            -- Line: 29
            -- upvalues: a1 (val), HttpService (upval), a2 (val), GuiService (upval), a4 (val)
            local v1 = ("https://www.youtube-nocookie.com/embed/%*?autoplay=1&controls=0&modestbranding=1&rel=0&loop=0&cc_load_policy=0&playsinline=0"):format(a1)
            local v2 = HttpService:JSONEncode({animated = true, url = v1, title = a2 or ""})

            GuiService:BroadcastNotification(v2, 23)

            if a4 then
                a4()
            end
        end

        if getAppFeaturePolicies().getShowYouTubeAgeAlert() then
            a3(
                SetCentralOverlay(
                    CentralOverlayType.LeaveRobloxAlert,
                    {continueFunc = doOpen}
                )
            )
            return
        end

        doOpen()
    end
end