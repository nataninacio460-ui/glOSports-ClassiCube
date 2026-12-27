/* GA36-MB: both analog sticks report an inverted Y axis */
#include <SDL2/SDL.h>

Sint16 __real_SDL_GameControllerGetAxis(SDL_GameController *pad, SDL_GameControllerAxis axis);

Sint16 __wrap_SDL_GameControllerGetAxis(SDL_GameController *pad, SDL_GameControllerAxis axis)
{
    Sint16 v = __real_SDL_GameControllerGetAxis(pad, axis);
    if (axis != SDL_CONTROLLER_AXIS_LEFTY && axis != SDL_CONTROLLER_AXIS_RIGHTY)
        return v;
    return v == -32768 ? 32767 : -v;
}
