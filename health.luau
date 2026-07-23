local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
Local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

local ESP = {}
local function SetUpESP(player)
    if player == LocalPlayer then return end
    local CreateESP = Drawing.new("Text")
    CreateESP.Size = 14
    CreateESP.Color = Color3.fromRGB(128, 226, 130)
    CreateESP.Outline = true 
    CreateESP.Visible = false

    ESP[player] = CreateESP
end
local function RemoveESP(player)
    if ESP[player] then
    ESP[player]:Remove()
    ESP[player] = nil
end
for _,player in pairs(Players:GetPlayers()) do
    SetUpESP(player)
end
Players.PlayerAdded:Connect(SetUpESP)
Players.PlayerRemoving:Connect(RemoveESP)

RunService.RenderStepped:Connect(function()
    local mychar = LocalPlayer.Character 
    local myhrp = mychar and mychar:FindFirstChild("Humanoid")
    for player, CreateESP in pairs(ESP) do 
        local char = player.Character 
        local target = char and char:FindFirstChild("HumanoidRootPart")
        local Humanoid = char and char:FindFirstChild("Humanoid")
        if myhrp and target and Humanoid.Health > 0 then 
            local Health = math.floor(Humanoid.Health)
            local maxHealth = math.floor(Humanoid.MaxHealth)
            local screenPos, onScreen = Camera:WorldToViewportPoint(target.Position)
           CreateESP.Position = Vector2.new(screenPos.X, screenPos.Y)
           CreateESP.Text = "["..Health.."/"..maxHealth.."]"
           CreateESP.Visible = true 
        else 
            CreateESP.Visible = false
        end
    end
end)
