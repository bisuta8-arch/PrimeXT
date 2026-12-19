/*
gl_platform_backend.h - platform renderer backend selection
Copyright (C) 2026 bisuta8-arch

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.
*/

#ifndef GL_PLATFORM_BACKEND_H
#define GL_PLATFORM_BACKEND_H

// Called after the engine has made the GL context current and the GL entry
// points/extensions have been loaded.
bool GL_PlatformBackend_Init(void);

#endif // GL_PLATFORM_BACKEND_H
