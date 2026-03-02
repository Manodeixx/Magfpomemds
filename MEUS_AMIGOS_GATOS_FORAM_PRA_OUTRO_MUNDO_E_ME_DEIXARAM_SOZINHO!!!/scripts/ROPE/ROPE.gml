
function _recalculate_segment_length()
{
    if (segment_count <= 0)
        segment_count = 1;

    _segment_length = max_length / segment_count;
}

function _initialize_spiral()
{
    _points = array_create(segment_count + 1);

    if (ship == noone || player == noone) return;

    var start_x = ship.x;
    var start_y = ship.y;

    var end_x = player.x;
    var end_y = player.y;

    var mid_x = (start_x + end_x) * 0.5;
    var mid_y = (start_y + end_y) * 0.5;

    var dir_x = end_x - start_x;
    var dir_y = end_y - start_y;

    var len = point_distance(start_x, start_y, end_x, end_y);
    if (len != 0)
    {
        dir_x /= len;
        dir_y /= len;
    }

    var base_angle = point_direction(0, 0, dir_x, dir_y);

    for (var i = 0; i <= segment_count; i++)
    {
        var t = i / segment_count;

        var angle = base_angle + t * spiral_turns * 360;
        var radius = spiral_radius * (1.0 - abs(t - 0.5) * 2.0);

        var off_x = lengthdir_x(radius, angle);
        var off_y = lengthdir_y(radius, angle);

        _points[i] = {
            x: mid_x + off_x,
            y: mid_y + off_y
        };
    }
}

function _solve_rope()
{
    var start_x = ship.x;
    var start_y = ship.y;

    var end_x = player.x;
    var end_y = player.y;

    var distance = point_distance(start_x, start_y, end_x, end_y);

    /// FULLY STRETCHED
    if (distance >= max_length)
    {
        var dir = point_direction(start_x, start_y, end_x, end_y);

        for (var i = 0; i <= segment_count; i++)
        {
            _points[i] = {
                x: start_x + lengthdir_x(_segment_length * i, dir),
                y: start_y + lengthdir_y(_segment_length * i, dir)
            };
        }
        return;
    }

    _points[0] = { x: start_x, y: start_y };
    _points[segment_count] = { x: end_x, y: end_y };

    for (var iter = 0; iter < solver_iterations; iter++)
    {
        /// BACKWARD
        _points[segment_count] = { x: end_x, y: end_y };

        for (var i = segment_count - 1; i >= 0; i--)
        {
            var dx = _points[i].x - _points[i + 1].x;
            var dy = _points[i].y - _points[i + 1].y;

            var len = point_distance(0, 0, dx, dy);
            if (len != 0)
            {
                dx /= len;
                dy /= len;
            }

            _points[i] = {
                x: _points[i + 1].x + dx * _segment_length,
                y: _points[i + 1].y + dy * _segment_length
            };
        }

        /// FORWARD
        _points[0] = { x: start_x, y: start_y };

        for (var i = 1; i <= segment_count; i++)
        {
            var dx = _points[i].x - _points[i - 1].x;
            var dy = _points[i].y - _points[i - 1].y;

            var len = point_distance(0, 0, dx, dy);
            if (len != 0)
            {
                dx /= len;
                dy /= len;
            }

            _points[i] = {
                x: _points[i - 1].x + dx * _segment_length,
                y: _points[i - 1].y + dy * _segment_length
            };
        }
    }
}