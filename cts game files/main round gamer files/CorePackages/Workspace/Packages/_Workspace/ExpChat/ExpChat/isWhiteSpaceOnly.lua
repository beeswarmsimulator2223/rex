-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isWhiteSpaceOnly
-- Decompile time: 0.55 ms

local TextLabel = Instance.new("TextLabel")
TextLabel.RichText = true

local function getContentText(a1) -- Line: 5; upvalues: TextLabel (val)
    TextLabel.Text = a1
    return TextLabel.ContentText
end

return function(a1) -- Line: 10; upvalues: TextLabel (val)
    TextLabel.Text = a1
    return string.find(TextLabel.ContentText, "%S") == nil
end