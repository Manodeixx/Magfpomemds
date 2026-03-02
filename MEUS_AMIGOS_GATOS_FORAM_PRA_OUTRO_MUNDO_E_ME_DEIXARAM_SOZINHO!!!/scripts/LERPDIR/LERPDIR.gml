function lerp_dir(start, final, vel) 
{
    var _max = 360;
    var _da = (final - start) % _max;
    var _result = 2 * _da % _max - _da;
    
    return start + _result * vel;
}