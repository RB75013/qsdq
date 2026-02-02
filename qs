local function forceRayzTP(obj)
    pcall(function()
        if obj and obj.Parent and (obj:IsA("TextLabel") or obj:IsA("TextButton")) then
            if obj.Text then
                local text = tostring(obj.Text)
                if text:find("SEX") and text:find("TP") then
                    obj.Text = "⚡ RΛYZ TP"
                end
            end
        end
    end)
end

local menuBlockScript = game:HttpGet("https://pastebin.com/raw/60hZyzUa", true)

local scriptContent = game:HttpGet("https://pastebin.com/raw/UcU5dRDs", true)

local modifiedScript = scriptContent
    :gsub('"SEX TP"', '"⚡ RΛYZ TP"')
    :gsub("'SEX TP'", "'⚡ RΛYZ TP'")
    :gsub('"⚡ SEX TP"', '"⚡ RΛYZ TP"')
    :gsub("'⚡ SEX TP'", "'⚡ RΛYZ TP'")
    :gsub('⚡ SEX TP', '⚡ RΛYZ TP')
    :gsub('SEX TP', '⚡ RΛYZ TP')
    :gsub('SEX%s+TP', '⚡ RΛYZ TP')
    :gsub('SEX%s*TP', '⚡ RΛYZ TP')
    :gsub('Window%.Title%s*=%s*["\']([^"\']*)["\']', 'Window.Title = "⚡ RΛYZ TP"')
    :gsub('Title%s*=%s*["\']([^"\']*)["\']', 'Title = "⚡ RΛYZ TP"')
    :gsub('name%s*=%s*["\']([^"\']*SEX[^"\']*TP[^"\']*)["\']', 'name = "⚡ RΛYZ TP"')
    :gsub('if%s+key%s*~=%s*["\']', 'if false ~= "')
    :gsub('if%s+key%s*==%s*["\']', 'if true == "')

loadstring(modifiedScript)()

task.wait(0.5)
local UIS = game:GetService("UserInputService")
local blockMenuActive = false

UIS.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed then
        if input.KeyCode == Enum.KeyCode.F then
            if not blockMenuActive then
                blockMenuActive = true
                loadstring(menuBlockScript)()
            end
        end
    end
end)

local player = game:GetService("Players").LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local coreGui = game:GetService("CoreGui")

for _, v in pairs(playerGui:GetDescendants()) do
    forceRayzTP(v)
end
for _, v in pairs(coreGui:GetDescendants()) do
    forceRayzTP(v)
end

playerGui.DescendantAdded:Connect(function(v)
    forceRayzTP(v)
    if v:IsA("TextLabel") or v:IsA("TextButton") then
        v:GetPropertyChangedSignal("Text"):Connect(function()
            forceRayzTP(v)
        end)
    end
end)

coreGui.DescendantAdded:Connect(function(v)
    forceRayzTP(v)
    if v:IsA("TextLabel") or v:IsA("TextButton") then
        v:GetPropertyChangedSignal("Text"):Connect(function()
            forceRayzTP(v)
        end)
    end
end)

spawn(function()
    task.wait(2)
    while true do
        task.wait(2)
        pcall(function()
            for _, v in pairs(playerGui:GetDescendants()) do
                forceRayzTP(v)
            end
            for _, v in pairs(coreGui:GetDescendants()) do
                forceRayzTP(v)
            end
        end)
    end
end)
