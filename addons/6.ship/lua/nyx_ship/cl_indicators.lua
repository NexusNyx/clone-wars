local offset = Vector(0,0,80)
local names = {
    [5019] = "navigation",
    [5018] = "power",
    [5024] = "comms",
    [5014] = "hyperdrive",
    [5023] = "radar",
    [5034] = "Missiles",
    [5025] = "fighters",
}

hook.Add( "PostDrawOpaqueRenderables", "NYX.Ship.DrawSeatText", function()
    for k, v in pairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
        if names[v:MapCreationID()] then
            cam.Start3D2D(v:GetPos()+offset, Angle(0,RenderAngles().y - 90,90), 0.1)
                draw.SimpleText(names[v:MapCreationID()], "StarJediHeader", 0,0, Color( 255, 255, 255, 255 ), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
            cam.End3D2D()
        end
    end
end)