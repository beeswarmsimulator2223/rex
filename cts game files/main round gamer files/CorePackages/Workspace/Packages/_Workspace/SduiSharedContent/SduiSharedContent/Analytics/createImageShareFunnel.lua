-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Analytics.createImageShareFunnel
-- Decompile time: 8.70 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("SduiSharedContent")).Parent
local SduiPageAnalytics = (require(Parent.SduiSharedUtilities)).SduiPageAnalytics
local u20 = game:DefineFastInt("SduiImageShareFunnelHundredthsPercent", 10000)
local u22 = Random.new()

local function toElapsedMs(a1, a2) -- Line: 48; types: a1: number, a2: number
    return (math.max(math.floor((a2 - a1) * 1000 + 0.5), 0))
end

return function(a1)
    -- Line: 55
    -- upvalues: u22 (val), u20 (val), HttpService (val), SduiPageAnalytics (val)
    -- types: a1: table
    local v1 = if not a1.rollSample then u22:NextInteger(1, 10000) else a1.rollSample()
    local u13 = v1 <= u20
    local clock = a1.clock

    if not clock then
        clock = os.clock
    end

    local u20_2 = clock()
    local u25 = HttpService:GenerateGUID(false)
    local u26 = "Pending"
    local u27 = nil
    local u28 = false

    local function send(a1_2, a2)
        -- Line: 65
        -- upvalues: u28 (ref), u13 (val), SduiPageAnalytics (upval), u25 (val), u20_2 (val), clock (val), a1 (val)
        -- types: a2: table?
        if not u28 and u13 then
            local v1 = a2 or {}
            pcall(
                SduiPageAnalytics.sendImageShareFunnelEvent,
                {
                    shareFlowId = u25,
                    step = a1_2,
                    elapsedMs = math.max(math.floor(((clock()) - u20_2) * 1000 + 0.5), 0),
                    configKey = a1.configKey,
                    template = a1.template,
                    linkType = a1.linkType,
                    imagesLoaded = v1.imagesLoaded,
                    shareType = v1.shareType,
                    hasLink = v1.hasLink,
                    linkStatus = v1.linkStatus,
                    linkElapsedMs = v1.linkElapsedMs,
                    failureReason = v1.failureReason,
                }
            )
        end
    end

    send("ButtonClicked")

    return {
        shareFlowId = u25,
        cardLoaded = function(a1) -- Line: 91; upvalues: send (val); types: a1: boolean
            send(
                "CardLoaded",
                {imagesLoaded = a1}
            )
        end,
        screenshotCaptured = function() -- Line: 94; upvalues: send (val)
            send("ScreenshotCaptured")
        end,
        linkSettled = function(a1) -- Line: 97; upvalues: u26 (ref), u27 (ref), u20_2 (val), clock (val)
            if u26 ~= "Pending" then
                return
            end

            u26 = a1
            u27 = math.max(math.floor(((clock()) - u20_2) * 1000 + 0.5), 0)
        end,
        shareSheetRequested = function(a1, a2, a3) -- Line: 104; upvalues: send (val), u26 (ref), u27 (ref), u28 (ref); types: a2: boolean
            send(
                "ShareSheetRequested",
                {
                    shareType = a1,
                    hasLink = a2,
                    linkStatus = u26,
                    linkElapsedMs = u27,
                    failureReason = a3,
                }
            )

            u28 = true
        end,
        aborted = function(a1) -- Line: 114; upvalues: send (val), u26 (ref), u27 (ref), u28 (ref)
            send(
                "Aborted",
                {linkStatus = u26, linkElapsedMs = u27, failureReason = a1}
            )

            u28 = true
        end,
    }
end