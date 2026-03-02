attribute vec3 in_Position;
attribute vec2 in_TextureCoord;

varying vec2 v_vTexcoord;
varying vec2 v_vScreenPos;   // <-- novo

void main() {
    vec4 pos    = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * vec4(in_Position, 1.0);
    gl_Position = pos;
    v_vTexcoord = in_TextureCoord;

    // Converte de clip space (-1..1) pra UV space (0..1)
    v_vScreenPos = (pos.xy / pos.w) * 0.5 + 0.5;
    v_vScreenPos.y = 1.0 - v_vScreenPos.y; // flip Y (OpenGL vs GM)
}