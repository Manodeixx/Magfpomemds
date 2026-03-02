function raycast_precise(_x1, _y1, _x2, _y2, _obj)
{
    var _inside_list = ds_list_create();
    var _start_inside = collision_point_list(_x1, _y1, _obj, true, true, _inside_list, true);

    var _ray_list = ds_list_create();
    var _hit = collision_line_list(_x1, _y1, _x2, _y2, _obj, true, true, _ray_list, true);

    // Começou dentro
    if (_start_inside > 0)
    {
        var _inst = _inside_list[| 0];

        ds_list_destroy(_ray_list);
        ds_list_destroy(_inside_list);

        return {hit: true, x: _x1, y: _y1, inst: _inst};
    }

    if (_hit < 1)
    {
        ds_list_destroy(_ray_list);
        ds_list_destroy(_inside_list);

        return {hit: false, x: _x2, y: _y2, inst: noone};
    }

    var _best_dist = 999999999;
    var _best_x = _x2;
    var _best_y = _y2;
    var _best_inst = noone;

    var _dir = point_direction(_x1, _y1, _x2, _y2);
    var _length = point_distance(_x1, _y1, _x2, _y2);

    // 🔥 TESTA CADA INSTÂNCIA SEPARADAMENTE
    for (var i = 0; i < ds_list_size(_ray_list); i++)
    {
        var _inst = _ray_list[| i];

        var _low = 0;
        var _high = _length;

        // GARANTE que high está dentro
        if (!collision_point(_x2, _y2, _inst, true, true))
        {
            // encontra ponto dentro via stepping
            var _step = 4;
            var _d = 0;
            var _found = false;

            while (_d <= _length)
            {
                var _mx = _x1 + lengthdir_x(_d, _dir);
                var _my = _y1 + lengthdir_y(_d, _dir);

                if (collision_point(_mx, _my, _inst, true, true))
                {
                    _high = _d;
                    _low = _d - _step;
                    _found = true;
                    break;
                }

                _d += _step;
            }

            if (!_found) continue;
        }

        // BINÁRIA SEGURA
        repeat (32)
        {
            var _mid = (_low + _high) * 0.5;

            var _mx = _x1 + lengthdir_x(_mid, _dir);
            var _my = _y1 + lengthdir_y(_mid, _dir);

            if (collision_point(round(_mx), round(_my), _inst, true, true))
                _high = _mid;
            else
                _low = _mid;
        }

        var _final_x = _x1 + lengthdir_x(_high, _dir);
        var _final_y = _y1 + lengthdir_y(_high, _dir);

        var _dist = point_distance(_x1, _y1, _final_x, _final_y);

        if (_dist < _best_dist)
        {
            _best_dist = _dist;
            _best_x = _final_x;
            _best_y = _final_y;
            _best_inst = _inst;
        }
    }

    ds_list_destroy(_ray_list);
    ds_list_destroy(_inside_list);

    return {hit: true, x: _best_x, y: _best_y, inst: _best_inst};
}