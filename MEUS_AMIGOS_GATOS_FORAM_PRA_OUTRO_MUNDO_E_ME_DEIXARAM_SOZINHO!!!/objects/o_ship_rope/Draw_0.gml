if (array_length(_points) <= 1) exit;

for (var i = 0; i < array_length(_points) - 1; i++)
{
    var p1 = _points[i];
    var p2 = _points[i + 1];
    
	var dir = point_direction(p1.x, p1.y, p2.x, p2.y);
	var dist = point_distance(p1.x, p1.y, p2.x, p2.y);
	
	draw_sprite_ext(s_ship_rope, 0, p1.x, p1.y, (dist + 2) / sprite_get_width(s_ship_rope), 1, dir, c_white, 1);
}