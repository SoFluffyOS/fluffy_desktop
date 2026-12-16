#include <flutter/runtime_effect.glsl>

uniform vec2 bounds;
uniform vec2 cursor;
uniform float palette;
uniform float light;

out vec4 fragment;

float grain(vec2 cell) {
  vec3 seed = fract(cell.xyx * vec3(0.1031, 0.1197, 0.1271));
  seed += dot(seed, seed.zxy + 31.32);
  return fract((seed.x + seed.z) * seed.y);
}

float field(vec2 point) {
  vec2 cell = floor(point);
  vec2 uv = smoothstep(vec2(0.0), vec2(1.0), fract(point));
  float a = mix(grain(cell), grain(cell + vec2(1.0, 0.0)), uv.x);
  float b = mix(grain(cell + vec2(0.0, 1.0)), grain(cell + vec2(1.0)), uv.x);
  return mix(a, b, uv.y);
}

float mist(vec2 point) {
  mat2 turn = mat2(1.5, -1.4, 1.4, 1.5);
  float value = 0.58 * field(point);
  point = turn * point + vec2(1.0, 3.0);
  value += 0.28 * field(point);
  point = turn * point - vec2(4.0, 1.0);
  return value + 0.14 * field(point);
}

void main() {
  vec2 pixel = FlutterFragCoord().xy;
  vec2 uv = pixel / bounds;
  vec2 aspect = vec2(bounds.x / bounds.y, 1.0);
  vec2 p = (uv - 0.5) * aspect + (cursor - 0.5) * 0.055;
  float wave = mist(2.2 * p + vec2(5.6, 9.1));
  float fine = mist(2.8 * p + vec2(-1.5, 2.1) * wave + vec2(11.0, 3.0));
  float ribbon = uv.y + 0.3 * p.x - 0.6 * wave + 0.32 * fine;
  float edge = smoothstep(0.22, 0.74, length(uv - 0.5));

  vec3 base = vec3(0.024, 0.028, 0.076);
  vec3 core = vec3(0.16, 0.12, 0.47);
  vec3 glow = vec3(0.015, 0.34, 0.76);
  vec3 tint = vec3(0.62, 0.35, 0.71);
  if (palette > 0.5) {
    base = vec3(0.014, 0.054, 0.087);
    core = vec3(0.006, 0.22, 0.35);
    glow = vec3(0.027, 0.58, 0.55);
    tint = vec3(0.42, 0.72, 0.8);
  }
  if (palette > 1.5) {
    base = vec3(0.064, 0.043, 0.045);
    core = vec3(0.22, 0.12, 0.23);
    glow = vec3(0.69, 0.32, 0.13);
    tint = vec3(1.0, 0.71, 0.32);
    ribbon -= 0.30;
  }

  float sheen = 1.0 - smoothstep(0.0, 0.64, abs(ribbon - 0.42));
  float band = pow(sheen, 2.0) * (0.34 + 0.66 * fine);
  vec3 ink = mix(base, core, smoothstep(0.30, 0.82, fine) * 0.85);
  ink = mix(ink, glow, band * (0.32 + 0.68 * wave));
  ink += tint * 0.25 * pow(wave * sheen, 3.0);
  vec2 offset = (uv - cursor) * aspect;
  ink += 0.05 * exp(-dot(offset, offset) * 9.0) * (glow + vec3(0.4));
  ink *= (1.0 - edge * 0.45) * (1.0 - smoothstep(0.77, 1.1, uv.y) * 0.42);
  vec3 paper = mix(vec3(0.96, 0.96, 0.98), ink, 0.065 + 0.27 * sheen * wave);
  vec3 color = mix(ink, paper, light) + (grain(pixel) - 0.5) * 0.014;
  fragment = vec4(color, 1.0);
}
