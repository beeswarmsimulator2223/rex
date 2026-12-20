-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.api.formatBugReportContent
-- Decompile time: 7.59 ms

require(script.Parent.Parent.BugReporterTypes)

local FFlagBugReportOmitMetadataFields = require(script.Parent.Parent.Flags.FFlagBugReportOmitMetadataFields)
local FFlagBugReportOmitUserId = require(script.Parent.Parent.Flags.FFlagBugReportOmitUserId)
local FFlagBugReportOmitUserName = require(script.Parent.Parent.Flags.FFlagBugReportOmitUserName)
local FFlagBugReportOmitLocale = require(script.Parent.Parent.Flags.FFlagBugReportOmitLocale)

return function(a1, a2)
    -- Line: 10
    -- upvalues: FFlagBugReportOmitMetadataFields (val), FFlagBugReportOmitUserId (val)
    -- upvalues: FFlagBugReportOmitUserName (val), FFlagBugReportOmitLocale (val)
    -- types: a2: number
    local v1 = a1.description or ""
    local v2 = if not (a2 < #v1) then "" else "..."
    local v3 = (string.sub(v1, 1, a2)) .. v2

    if FFlagBugReportOmitMetadataFields then
        local v4 = {v1, "\n", "*Metadata:*"}

        if not FFlagBugReportOmitUserId then
            table.insert(v4, (("- User ID: %*"):format(a1.userId)))
        end

        if not FFlagBugReportOmitUserName then
            table.insert(v4, (("- User Name: %*"):format(a1.userDisplayName)))
        end

        table.insert(v4, (("- Screen: %*"):format(a1.additionalInfo.screen)))

        if not FFlagBugReportOmitLocale then
            table.insert(v4, (("- Locale: %*"):format(a1.additionalInfo.locale)))
        end

        for i, j in {
            ("- Client Channel: %*"):format(a1.additionalInfo.clientChannel),
            ("- CoreScript Version: %*"):format(a1.additionalInfo.coreScriptVersion),
            ("- Manufacturer: %*"):format(a1.systemInfo.manufacturer),
            ("- Device Name: %*"):format(a1.systemInfo.deviceName),
            ("- OS: %*"):format(a1.systemInfo.baseOs),
            ("- System Version: %*"):format(a1.systemInfo.systemVersion),
            ("- App Version: %*"):format(a1.systemInfo.appVersion),
            ("- Network Type: %*"):format(a1.systemInfo.networkType),
            "\n\n",
            a1.logUrl and ("[Backtrace Device Log|%*]"):format(a1.logUrl) or "",
        } do
            table.insert(v4, j)
        end

        return {title = v3, description = table.concat(v4, "\n")}
    end

    local concat = table.concat
    local v5 = {}
    local v6 = ("- User ID: %*"):format(a1.userId)
    local v7 = ("- User Name: %*"):format(a1.userDisplayName)
    local v8 = ("- Screen: %*"):format(a1.additionalInfo.screen)
    local v9 = ("- Locale: %*"):format(a1.additionalInfo.locale)
    local v10 = ("- Client Channel: %*"):format(a1.additionalInfo.clientChannel)
    local v11 = ("- CoreScript Version: %*"):format(a1.additionalInfo.coreScriptVersion)
    local v12 = ("- Manufacturer: %*"):format(a1.systemInfo.manufacturer)
    local v13 = ("- Device Name: %*"):format(a1.systemInfo.deviceName)
    local v14 = ("- OS: %*"):format(a1.systemInfo.baseOs)
    local v15 = ("- System Version: %*"):format(a1.systemInfo.systemVersion)
    local v16 = ("- App Version: %*"):format(a1.systemInfo.appVersion)
    local v17 = ("- Network Type: %*"):format(a1.systemInfo.networkType)
    v5[1] = v1
    v5[2] = "\n"
    v5[3] = "*Metadata:*"
    v5[4] = v6
    v5[5] = v7
    v5[6] = v8
    v5[7] = v9
    v5[8] = v10
    v5[9] = v11
    v5[10] = v12
    v5[11] = v13
    v5[12] = v14
    v5[13] = v15
    v5[14] = v16
    v5[15] = v17
    v5[16] = "\n\n"
    v5[17] = a1.logUrl and ("[Backtrace Device Log|%*]"):format(a1.logUrl) or ""

    return {title = v3, description = concat(v5, "\n")}
end