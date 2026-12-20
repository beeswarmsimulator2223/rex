-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Constants.PurchaseRobuxConstants
-- Decompile time: 0.69 ms

local ContentProvider = game:GetService("ContentProvider")
return {
    PURCHASE_ROBUX_WEBVIEW_TITLE = "Buy Robux",
    getPurchaseRobuxUrl = function() -- Line: 6; upvalues: ContentProvider (val)
        return string.gsub(string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www."), "http:", "https:")
            .. "upgrades/robux?ctx=navpopover"
    end,
}