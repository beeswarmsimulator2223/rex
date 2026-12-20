-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.Components.CloudClientOfferSheet
-- Decompile time: 4.14 ms

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local Parent = CloudClientOffer.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local CloudClientOfferSheetText = require(CloudClientOffer.Components.CloudClientOfferSheetText)

require(CloudClientOffer.createCloudClientOffer)

local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 28
    -- upvalues: CloudClientOfferSheetText (val), useLocalization (val), React (val), Text (val), Sheet (val)
    -- upvalues: View (val), Button (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local v2 = CloudClientOfferSheetText[a1.offerKind]
    local v3 = {
        title = v2.title,
        body = v2.body,
        accept = v2.accept,
        decline = v2.decline,
    }

    for i, j in v2.features do
        v3[("feature%*"):format(i)] = j
    end

    local v4 = useLocalization(v3)
    local u27 = React.useRef(a1.onUnmount)
    u27.current = a1.onUnmount

    React.useEffect(
        function() -- Line: 43; upvalues: u27 (val)
            return function() -- Line: 44; upvalues: u27 (upval)
                local current = u27.current

                if current ~= nil then
                    current()
                end
            end
        end,
        {}
    )

    local v5 = {
        Body = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                Text = v4.body,
            }
        ),
    }

    for k in v2.features do
        v1 = ("Feature%*"):format(k)
        v5[v1] = (React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
                LayoutOrder = 1 + k,
                Text = v4[("feature%*"):format(k)],
            }
        ))
    end

    return React.createElement(
        Sheet.Root,
        {preferCenterSheet = true, testId = "cloud-client-offer-sheet", onClose = a1.onDismiss},
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-heading-medium text-align-x-left content-emphasis",
                            Text = v4.title,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    Layout = React.createElement(
                        View,
                        {tag = "col gap-medium size-full-0 auto-y"},
                        v5
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                nil,
                {
                    Layout = React.createElement(
                        View,
                        {tag = "col gap-small size-full-0 auto-y"},
                        {
                            Accept = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 1,
                                    testId = "cloud-client-offer-sheet-try-now",
                                    text = v4.accept,
                                    variant = ButtonVariant.Emphasis,
                                    width = UDim.new(1, 0),
                                    onActivated = a1.onAccept,
                                }
                            ),
                            Decline = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 2,
                                    testId = "cloud-client-offer-sheet-join-without",
                                    text = v4.decline,
                                    variant = ButtonVariant.Utility,
                                    width = UDim.new(1, 0),
                                    onActivated = a1.onDecline,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end