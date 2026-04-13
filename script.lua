loadstring("--// PREVENT DUPLICATE\
if game.CoreGui:FindFirstChild(\"SAFE_FEEDBACK\") then\
    game.CoreGui.SAFE_FEEDBACK:Destroy()\
end\
\
--// SERVICES\
local HttpService = game:GetService(\"HttpService\")\
local UIS = game:GetService(\"UserInputService\")\
\
--// 🔗 YOUR FORM LINK\
local FORM_URL = \"https://formspree.io/f/mjgjvbrw\"\
\
--------------------------------------------------\
-- SEND FUNCTION\
--------------------------------------------------\
local function sendFeedback(msg)\
    local data = {\
        message = msg,\
        player = game.Players.LocalPlayer.Name,\
        userid = game.Players.LocalPlayer.UserId,\
        placeid = game.PlaceId\
    }\
\
    local ok, res = pcall(function()\
        return HttpService:RequestAsync({\
            Url = FORM_URL,\
            Method = \"POST\",\
            Headers = {\
                [\"Content-Type\"] = \"application/json\"\
            },\
            Body = HttpService:JSONEncode(data)\
        })\
    end)\
\
    return ok and res and res.Success\
end\
\
--------------------------------------------------\
-- UI\
--------------------------------------------------\
local gui = Instance.new(\"ScreenGui\", game.CoreGui)\
gui.Name = \"SAFE_FEEDBACK\"\
\
local main = Instance.new(\"Frame\", gui)\
main.Size = UDim2.new(0,350,0,250)\
main.Position = UDim2.new(0.4,0,0.3,0)\
main.BackgroundColor3 = Color3.fromRGB(20,20,30)\
Instance.new(\"UICorner\", main)\
\
-- HEADER\
local header = Instance.new(\"Frame\", main)\
header.Size = UDim2.new(1,0,0,40)\
header.BackgroundColor3 = Color3.fromRGB(100,80,255)\
Instance.new(\"UICorner\", header)\
\
local title = Instance.new(\"TextLabel\", header)\
title.Text = \"💬 Feedback\"\
title.Size = UDim2.new(1,-100,1,0)\
title.BackgroundTransparency = 1\
title.TextColor3 = Color3.new(1,1,1)\
title.Font = Enum.Font.GothamBold\
\
-- BUTTONS\
local function btn(txt,pos,color)\
    local b = Instance.new(\"TextButton\", header)\
    b.Text = txt\
    b.Size = UDim2.new(0,30,1,0)\
    b.Position = pos\
    b.BackgroundColor3 = color\
    Instance.new(\"UICorner\", b)\
    return b\
end\
\
local close = btn(\"X\",UDim2.new(1,-30,0,0),Color3.fromRGB(200,60,60))\
local mini = btn(\"-\",UDim2.new(1,-60,0,0),Color3.fromRGB(80,80,120))\
\
--------------------------------------------------\
-- 🔥 PERFECT DRAG (SMOOTH)\
--------------------------------------------------\
local dragging = false\
local dragStart\
local startPos\
\
header.InputBegan:Connect(function(input)\
    if input.UserInputType == Enum.UserInputType.MouseButton1 \
    or input.UserInputType == Enum.UserInputType.Touch then\
        \
        dragging = true\
        dragStart = input.Position\
        startPos = main.Position\
\
        input.Changed:Connect(function()\
            if input.UserInputState == Enum.UserInputState.End then\
                dragging = false\
            end\
        end)\
    end\
end)\
\
UIS.InputChanged:Connect(function(input)\
    if dragging and (\
        input.UserInputType == Enum.UserInputType.MouseMovement \
        or input.UserInputType == Enum.UserInputType.Touch\
    ) then\
        local delta = input.Position - dragStart\
\
        main.Position = UDim2.new(\
            startPos.X.Scale,\
            startPos.X.Offset + delta.X,\
            startPos.Y.Scale,\
            startPos.Y.Offset + delta.Y\
        )\
    end\
end)\
\
--------------------------------------------------\
-- CONTENT\
--------------------------------------------------\
local content = Instance.new(\"Frame\", main)\
content.Size = UDim2.new(1,0,1,-40)\
content.Position = UDim2.new(0,0,0,40)\
content.BackgroundTransparency = 1\
\
local box = Instance.new(\"TextBox\", content)\
box.Size = UDim2.new(1,-20,0,110)\
box.Position = UDim2.new(0,10,0,10)\
box.BackgroundColor3 = Color3.fromRGB(30,30,45)\
box.TextColor3 = Color3.new(1,1,1)\
box.MultiLine = true\
box.PlaceholderText = \"Type your feedback...\"\
Instance.new(\"UICorner\", box)\
\
local status = Instance.new(\"TextLabel\", content)\
status.Size = UDim2.new(1,-20,0,20)\
status.Position = UDim2.new(0,10,0,125)\
status.BackgroundTransparency = 1\
status.TextColor3 = Color3.fromRGB(0,255,150)\
\
local send = Instance.new(\"TextButton\", content)\
send.Size = UDim2.new(1,-20,0,35)\
send.Position = UDim2.new(0,10,0,150)\
send.Text = \"📤 Send Feedback\"\
send.BackgroundColor3 = Color3.fromRGB(100,80,255)\
Instance.new(\"UICorner\", send)\
\
--------------------------------------------------\
-- ACTION\
--------------------------------------------------\
send.MouseButton1Click:Connect(function()\
    if box.Text == \"\" then\
        status.Text = \"Write something first\"\
        return\
    end\
\
    status.Text = \"Sending...\"\
\
    task.spawn(function()\
        local ok = sendFeedback(box.Text)\
\
        if ok then\
            status.Text = \"✅ Sent!\"\
            box.Text = \"\"\
        else\
            status.Text = \"❌ Failed\"\
        end\
    end)\
end)\
\
close.MouseButton1Click:Connect(function()\
    gui:Destroy()\
end)\
\
--------------------------------------------------\
-- MINIMIZE\
--------------------------------------------------\
local minimized=false\
mini.MouseButton1Click:Connect(function()\
    minimized = not minimized\
    content.Visible = not minimized\
    main:TweenSize(\
        minimized and UDim2.new(0,350,0,40) or UDim2.new(0,350,0,250),\
        \"Out\",\"Quad\",0.25,true\
    )\
end)")()