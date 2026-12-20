-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.ImageShare.imageShareHosts
-- Decompile time: 8.20 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local FFlagSduiImageShareLinkFallback = require(Parent.SharedFlags).FFlagSduiImageShareLinkFallback
local FFlagSduiImageShareFunnelTelemetry = require(Parent.SharedFlags).FFlagSduiImageShareFunnelTelemetry
local Promise = require(Parent.Promise)
local ImageShareError = require(script.Parent.ImageShareError)
local screenshotInFlight = require(script.Parent.screenshotInFlight)
local u27 = {}
local u28 = false

return {
    isImageShareInProgress = function() -- Line: 54; upvalues: u28 (ref), screenshotInFlight (val)
        return u28 or screenshotInFlight.isInFlight()
    end,
    registerHost = function(a1, a2) -- Line: 59; upvalues: u27 (val); types: a1: string, a2: function
        local v1 = u27[a1]

        if v1 == nil then
            u27[a1] = {}
        end

        local u7 = v1
        table.insert(u7, a2)

        return function() -- Line: 68; upvalues: u7 (val), a2 (val), u27 (upval), a1 (val)
            local v1 = table.find(u7, a2)

            if v1 ~= nil then
                table.remove(u7, v1)
            end

            if #u7 == 0 and u27[a1] == u7 then
                u27[a1] = nil
            end
        end
    end,
    requestTemplateImage = function(a1, a2, a3)
        -- Line: 79
        -- upvalues: u28 (ref), screenshotInFlight (val), Promise (val), FFlagSduiImageShareLinkFallback (val)
        -- upvalues: FFlagSduiImageShareFunnelTelemetry (val), ImageShareError (val), u27 (val)
        -- types: a1: string, a2: string, a3: table?
        local u75, v1, v2

        if u28 or screenshotInFlight.isInFlight() then
            return Promise.reject(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.AlreadyInProgress, "An image share is already in progress") else if not FFlagSduiImageShareFunnelTelemetry then "An image share is already in progress" else ImageShareError.new(ImageShareError.Reason.AlreadyInProgress, "An image share is already in progress"))
        end

        local v3 = u27[a1]

        if (if v3 == nil then nil else v3[#v3]) == nil then
            v2 = ("No PageEntryImageShare is mounted for %*"):format(a1)
            return Promise.reject(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.NoHost, v2) else if not FFlagSduiImageShareFunnelTelemetry then v2 else ImageShareError.new(ImageShareError.Reason.NoHost, v2))
        end

        u28 = true

        if a3 ~= nil then
            local success_2, err_2 = pcall(v1, a2, a3)
            v2 = success_2
            u75 = err_2
        else
            local success, err = pcall(v1, a2)
            v2 = success
            u75 = err
        end

        local u76 = false

        local function release() -- Line: 107; upvalues: u76 (ref), u28 (upval)
            if u76 then
                return
            end

            u76 = true
            u28 = false
        end

        if v2 then
            local v4 = u75

            if typeof(v4) == "table" and typeof(u75.andThen) == "function" then
                return (Promise.new(function(a1, a2)
                    -- Line: 122
                    -- upvalues: u75 (ref), Promise (upval), u76 (ref), u28 (upval)
                    -- upvalues: FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval)
                    -- upvalues: ImageShareError (upval)
                    -- types: a1: function, a2: function
                    local v1 = u75

                    if typeof(v1.getStatus) == "function" then
                        local success, err = pcall(v1.getStatus, v1)

                        if success and err == Promise.Status.Cancelled then
                            if not u76 then
                                u76 = true
                                u28 = false
                            end

                            a2(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare was cancelled" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled"))

                            return
                        end
                    end

                    local success_2, err_2 = pcall(
                        v1.andThen,
                        v1,
                        function(a1_2) -- Line: 136; upvalues: u76 (upval), u28 (upval), a1 (val)
                            if not u76 then
                                u76 = true
                                u28 = false
                            end

                            a1(a1_2)
                        end,
                        function(a1) -- Line: 139; upvalues: u76 (upval), u28 (upval), a2 (val)
                            if not u76 then
                                u76 = true
                                u28 = false
                            end

                            a2(a1)
                        end
                    )

                    if not success_2 then
                        if not u76 then
                            u76 = true
                            u28 = false
                        end

                        a2(err_2)

                        return
                    end

                    if typeof(err_2) == "table" then
                        if typeof(err_2.catch) == "function" then
                            pcall(
                                err_2.catch,
                                err_2,
                                function() -- Line: 151
                                end
                            )
                        end

                        if typeof(err_2.finally) == "function" then
                            pcall(
                                err_2.finally,
                                err_2,
                                function()
                                    -- Line: 154
                                    -- upvalues: u76 (upval), u28 (upval), a2 (val)
                                    -- upvalues: FFlagSduiImageShareLinkFallback (upval)
                                    -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), ImageShareError (upval)
                                    if not u76 then
                                        if not u76 then
                                            u76 = true
                                            u28 = false
                                        end

                                        a2(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare was cancelled" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled"))
                                    end
                                end
                            )
                        end
                    end
                end))
            end
        end

        if not u76 then
            u76 = true
            u28 = false
        end

        return (Promise.reject(if not v2 then u75 else "PageEntryImageShare host did not return a promise"))
    end,
}