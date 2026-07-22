
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
if not HumanoidRootPart then return end

local function GetDistance(v)
local mychar = LocalPlayer.Character 
local myhrp = mychar and mychar:FindFirstChild("HumanoidRootPart")

local vchar = v.Character
local vhrp = vchar and vchar:FindFirstChild("HumanoidRootPart")
if myhrp and vhrp then
local distance = (myhrp.Position - vhrp.Position).Magnitude 
return distance 
end 
end
local ESPTable = {}
local function SetUpESP(v)
    if v == LocalPlayer then return end 
    local CreateESP = Drawing.new("Text")
    CreateESP.Color = Color3.fromRGB(255, 255, 255)
    CreateESP.Size = 16
    CreateESP.Visible = false
    CreateESP.Outline = true 
    ESPTable[v] = CreateESP
end
for _, v in pairs(Players:GetPlayers()) do 
    SetUpESP(v)
end
Players.PlayerAdded:Connect(function(SetUpESP) 
end)
Players.PlayerRemoving:Connect(function(v)
    if ESPTable[v] then
        ESPTable[v]:Remove()
        ESPTable[v] = nil
    end
end)
RunService.RenderStepped:Connect(function()
    for v, CreateESP in pairs(ESPTable) do 
        local char = v.Character
        local target = char and char:FindFirstChild("HumanoidRootPart")
        if target then
            local d = GetDistance(v)
            local screenPos, onScreen = Camera:WorldToViewportPoint(target.Position)
            if onScreen and d then 
                CreateESP.Text = v.Name .."["..math.floor(d).."m]"
                CreateESP.Position = Vector2.new(screenPos.X, screenPos.Y)
                CreateESP.Visible = true 
            else 
                CreateESP.Visible = false
            end
        end
    end
end)